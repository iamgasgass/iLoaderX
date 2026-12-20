//! Quick refresh (Settings › Refresh), as AltStore, SideStore and BariStore
//! 1.5.3 renew, and as siboot X does: an app whose App ID is still there only
//! needs a new provisioning profile, which Swift installs through misagent,
//! without signing and sending the app again.
//!
//! For each app asked about, Apple is asked for its App ID's profile. The new
//! profile has to grant everything the installed app was signed with (each
//! app group, each `com.apple.developer.*` entitlement it has on), and keep
//! every certificate the app's current profile allows: the app was signed with
//! one of those, so with all of them still there it opens as before. An app
//! group or Increased Memory Limit missing is given back to the App ID, and the
//! profile asked for again (as siboot X does). Anything else is answered with
//! why, in a few words, and Swift signs that app again, as before.

use std::collections::HashSet;
use std::ffi::c_char;
use std::panic::{catch_unwind, AssertUnwindSafe};

use base64::Engine as _;
use isideload::dev::{
    app_groups::AppGroupsApi,
    app_ids::{AppId, AppIdsApi},
    developer_session::DeveloperSession,
    teams::DeveloperTeam,
};
use serde::{Deserialize, Serialize};

use crate::account::SignSession;
use crate::error_text::report_text;
use crate::ffi_util::{cstr, opt_str};

pub const APP_GROUPS: &str = "com.apple.security.application-groups";
pub const INCREASED_MEMORY: &str = "com.apple.developer.kernel.increased-memory-limit";
/// Why an app is signed again, in short, for the refresh's answer (BariStore's
/// issue 56); the same words as siboot X's.
pub const ANOTHER_CERTIFICATE: &str = "it was signed with another certificate";
pub const APP_ID_EXPIRED: &str = "its App ID had expired";
pub const NO_NEW_PROFILE: &str = "its new profile could not be installed";

/// One app to renew: its bundle ID as installed (its App ID's identifier),
/// what it was signed with, and its current profile (base64), whose
/// certificates the new one has to keep.
#[derive(Deserialize, Debug, Clone, Default)]
pub struct Ask {
    pub bundle_id: String,
    #[serde(default)]
    pub groups: Vec<String>,
    #[serde(default)]
    pub caps: Vec<String>,
    #[serde(default)]
    pub old_profile: String,
}

/// The answer for one app: its new profile (base64) and when it expires, or
/// why it has to be signed again (`short`, the answer's words; `why`, the log's).
#[derive(Serialize, Debug, Clone, Default, PartialEq)]
pub struct Got {
    pub bundle_id: String,
    pub profile: String,
    pub expires: i64,
    pub why: String,
    pub short: String,
}

/// What a profile says, as far as a quick refresh reads it.
#[derive(Debug, Default, Clone)]
pub struct Read {
    pub application_identifier: String,
    pub expires: i64,
    pub groups: Vec<String>,
    pub entitlements: plist::Dictionary,
    pub certificates: Vec<Vec<u8>>,
}

/// A profile's plist, found inside its CMS wrapper as StikDebug and the Swift
/// side do (`ProvisioningProfile.plistPayload`), without verifying it.
pub fn read_profile(blob: &[u8]) -> Option<Read> {
    let start = find(blob, b"<?xml")?;
    let end = find(&blob[start..], b"</plist>")? + start + b"</plist>".len();
    let value = plist::Value::from_reader_xml(&blob[start..end]).ok()?;
    let dict = value.into_dictionary()?;
    let entitlements = dict.get("Entitlements").and_then(|v| v.as_dictionary()).cloned().unwrap_or_default();
    let expires = dict
        .get("ExpirationDate")
        .and_then(|v| v.as_date())
        .and_then(|d| std::time::SystemTime::from(d).duration_since(std::time::UNIX_EPOCH).ok())
        .map_or(0, |d| d.as_secs() as i64);
    let certificates = dict
        .get("DeveloperCertificates")
        .and_then(|v| v.as_array())
        .map(|a| a.iter().filter_map(|c| c.as_data().map(<[u8]>::to_vec)).collect())
        .unwrap_or_default();
    Some(Read {
        application_identifier: entitlements
            .get("application-identifier")
            .and_then(|v| v.as_string())
            .unwrap_or_default()
            .to_string(),
        expires,
        groups: strings(entitlements.get(APP_GROUPS)),
        entitlements,
        certificates,
    })
}

fn find(hay: &[u8], needle: &[u8]) -> Option<usize> {
    hay.windows(needle.len()).position(|w| w == needle)
}

fn strings(v: Option<&plist::Value>) -> Vec<String> {
    v.and_then(|v| v.as_array())
        .map(|a| a.iter().filter_map(|s| s.as_string().map(str::to_string)).collect())
        .unwrap_or_default()
}

/// Whether an entitlement's value is on: true, a string, a non-empty list.
fn on(v: Option<&plist::Value>) -> bool {
    match v {
        None => false,
        Some(plist::Value::Boolean(b)) => *b,
        Some(plist::Value::String(s)) => !s.is_empty(),
        Some(plist::Value::Array(a)) => !a.is_empty(),
        Some(_) => true,
    }
}

/// What the new profile lacks of what the app was signed with: its app
/// groups, its capabilities, and the certificates its current profile allows
/// (`old`: that profile's). Empty when it grants all of it.
#[derive(Debug, Default, PartialEq)]
pub struct Lacks {
    pub groups: Vec<String>,
    pub caps: Vec<String>,
    pub certificates: bool,
    pub other: String,
}

impl Lacks {
    pub fn none(&self) -> bool {
        self.groups.is_empty() && self.caps.is_empty() && !self.certificates && self.other.is_empty()
    }
}

pub fn lacks(ask: &Ask, new: &Read, old: Option<&Read>, now: i64) -> Lacks {
    let mut l = Lacks::default();
    if !new.application_identifier.ends_with(&format!(".{}", ask.bundle_id)) {
        l.other = format!("it's for {}", new.application_identifier);
    } else if new.expires <= now {
        l.other = "it has expired".into();
    }
    l.groups = ask.groups.iter().filter(|g| !new.groups.contains(g)).cloned().collect();
    l.caps = ask.caps.iter().filter(|c| !on(new.entitlements.get(c.as_str()))).cloned().collect();
    // Every certificate the app may have been signed with (its current
    // profile's) has to be in the new one too; without the current profile,
    // nothing says which it was.
    l.certificates = match old {
        Some(old) if !old.certificates.is_empty() => {
            let kept: HashSet<&[u8]> = new.certificates.iter().map(Vec::as_slice).collect();
            !old.certificates.iter().all(|c| kept.contains(c.as_slice()))
        }
        _ => true,
    };
    l
}

/// Gives an App ID back what a profile lacked that it can be given: its app
/// groups (the App Groups feature on, each group made when the team doesn't
/// have it, and assigned) and Increased Memory Limit. True when something was
/// given, so the profile is worth asking for again.
async fn give_back(dev: &mut DeveloperSession, team: &DeveloperTeam, app_id: &mut AppId, l: &Lacks) -> Result<bool, String> {
    let mut gave = false;
    if !l.groups.is_empty() {
        app_id
            .ensure_group_feature(dev, team)
            .await
            .map_err(|e| format!("App Groups on {}: {}", app_id.identifier, report_text(&e)))?;
        for g in &l.groups {
            let group = dev
                .ensure_app_group(team, g, g, None)
                .await
                .map_err(|e| format!("app group {g}: {}", report_text(&e)))?;
            dev.assign_app_group(team, &group, app_id, None)
                .await
                .map_err(|e| format!("assign {g}: {}", report_text(&e)))?;
            tracing::info!("Quick refresh: {g} given back to {}", app_id.identifier);
        }
        gave = true;
    }
    if l.caps.iter().any(|c| c == INCREASED_MEMORY) {
        let body = crate::entitlements::capabilities_body(
            &app_id.app_id_id,
            &team.team_id,
            &app_id.identifier,
            &app_id.name,
            &["INCREASED_MEMORY_LIMIT".to_string()],
        );
        crate::entitlements::patch_app_id(dev, &app_id.app_id_id, body).await?;
        tracing::info!("Quick refresh: Increased Memory Limit given back to {}", app_id.identifier);
        gave = true;
    }
    Ok(gave)
}

async fn fetch(dev: &mut DeveloperSession, team: &DeveloperTeam, app_id: &AppId) -> Result<Vec<u8>, String> {
    dev.download_team_provisioning_profile(team, app_id, None)
        .await
        .map(|p| p.encoded_profile.into())
        .map_err(|e| format!("its profile: {}", report_text(&e)))
}

fn signed_again(bundle_id: &str, why: String, short: &str) -> Got {
    tracing::info!("Quick refresh: {bundle_id} is signed again: {why}");
    Got { bundle_id: bundle_id.into(), why, short: short.into(), ..Got::default() }
}

/// Each app's new profile, or why it's signed again.
pub async fn quick_profiles(dev: &mut DeveloperSession, team: &DeveloperTeam, asks: &[Ask]) -> Result<Vec<Got>, String> {
    let listing = dev
        .list_app_ids(team, None)
        .await
        .map_err(|e| format!("list app IDs failed: {}", report_text(&e)))?;
    let now = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map_or(0, |d| d.as_secs() as i64);
    let b64 = base64::engine::general_purpose::STANDARD;
    let mut out = Vec::new();
    for ask in asks {
        let Some(mut app_id) = listing.app_ids.iter().find(|a| a.identifier == ask.bundle_id).cloned() else {
            out.push(signed_again(&ask.bundle_id, "its App ID isn't there any more".into(), APP_ID_EXPIRED));
            continue;
        };
        let old = b64.decode(ask.old_profile.as_bytes()).ok().and_then(|b| read_profile(&b));
        let mut blob = match fetch(dev, team, &app_id).await {
            Ok(b) => b,
            Err(e) => {
                out.push(signed_again(&ask.bundle_id, e, NO_NEW_PROFILE));
                continue;
            }
        };
        let mut l = read_profile(&blob).map_or_else(
            || Lacks { other: "Apple's profile couldn't be read".into(), ..Lacks::default() },
            |new| lacks(ask, &new, old.as_ref(), now),
        );
        if l.other.is_empty() && (!l.groups.is_empty() || !l.caps.is_empty()) {
            match give_back(dev, team, &mut app_id, &l).await {
                Ok(true) => match fetch(dev, team, &app_id).await {
                    Ok(b) => {
                        blob = b;
                        l = read_profile(&blob).map_or_else(
                            || Lacks { other: "Apple's profile couldn't be read".into(), ..Lacks::default() },
                            |new| lacks(ask, &new, old.as_ref(), now),
                        );
                    }
                    Err(e) => l.other = e,
                },
                Ok(false) => {}
                Err(e) => l.other = e,
            }
        }
        if l.none() {
            let expires = read_profile(&blob).map_or(0, |r| r.expires);
            out.push(Got { bundle_id: ask.bundle_id.clone(), profile: b64.encode(&blob), expires, ..Got::default() });
        } else if l.certificates && l.other.is_empty() && l.groups.is_empty() && l.caps.is_empty() {
            out.push(signed_again(&ask.bundle_id, "its new profile doesn't list the certificate it was signed with".into(),
                                  ANOTHER_CERTIFICATE));
        } else {
            let mut what: Vec<String> = Vec::new();
            if !l.other.is_empty() {
                what.push(l.other.clone());
            }
            what.extend(l.groups.iter().map(|g| format!("no {g}")));
            what.extend(l.caps.iter().map(|c| format!("no {c}")));
            if l.certificates {
                what.push("not its certificate".into());
            }
            out.push(signed_again(&ask.bundle_id, format!("its new profile: {}", what.join(", ")), NO_NEW_PROFILE));
        }
    }
    Ok(out)
}

/// FFI: `asks_json` a JSON array of `Ask`; `*out_json` a JSON array of `Got`,
/// in the same order. Blocks.
///
/// # Safety
/// `session` must be a valid pointer from `apple_signin`; the C string valid;
/// out pointers valid and writable.
pub unsafe fn quick_profiles_ffi(
    session: *mut SignSession,
    asks_json: *const c_char,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    if session.is_null() {
        *out_error = cstr("null session");
        return 2;
    }
    let session = &mut *session;
    let asks: Vec<Ask> = match serde_json::from_str(&opt_str(asks_json, "[]")) {
        Ok(a) => a,
        Err(e) => {
            *out_error = cstr(format!("the apps asked about: {e}"));
            return 2;
        }
    };
    let result = catch_unwind(AssertUnwindSafe(|| {
        session.rt.block_on(async {
            let team = session.sideloader.get_team().await.map_err(|e| format!("get_team: {}", report_text(&e)))?;
            let got = quick_profiles(session.sideloader.get_dev_session(), &team, &asks).await?;
            serde_json::to_string(&got).map_err(|e| format!("serialize the profiles: {e}"))
        })
    }));
    match result {
        Ok(Ok(json)) => {
            *out_json = cstr(json);
            0
        }
        Ok(Err(e)) => {
            *out_error = cstr(e);
            1
        }
        Err(_) => {
            *out_error = cstr("panic while renewing profiles");
            2
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn profile(app_id: &str, expires: i64, groups: &[&str], caps: &[(&str, plist::Value)], certs: &[&[u8]]) -> Vec<u8> {
        let mut ent = plist::Dictionary::new();
        ent.insert("application-identifier".into(), app_id.into());
        if !groups.is_empty() {
            ent.insert(APP_GROUPS.into(), plist::Value::Array(groups.iter().map(|g| (*g).into()).collect()));
        }
        for (k, v) in caps {
            ent.insert((*k).into(), v.clone());
        }
        let mut d = plist::Dictionary::new();
        d.insert("Entitlements".into(), ent.into());
        let at = std::time::UNIX_EPOCH + std::time::Duration::from_secs(expires as u64);
        d.insert("ExpirationDate".into(), plist::Value::Date(at.into()));
        d.insert("DeveloperCertificates".into(),
                 plist::Value::Array(certs.iter().map(|c| plist::Value::Data(c.to_vec())).collect()));
        let mut xml = Vec::new();
        plist::Value::Dictionary(d).to_writer_xml(&mut xml).unwrap();
        // As a CMS blob carries it: bytes around the plist.
        [b"\x30\x82junk".to_vec(), xml, b"\x00\x01sig".to_vec()].concat()
    }

    #[test]
    fn a_profile_is_read_out_of_its_wrapper() {
        let r = read_profile(&profile("T1.com.a.T1", 2_000_000_000, &["group.a"], &[], &[b"c1"])).unwrap();
        assert_eq!(r.application_identifier, "T1.com.a.T1");
        assert_eq!(r.expires, 2_000_000_000);
        assert_eq!(r.groups, vec!["group.a"]);
        assert_eq!(r.certificates, vec![b"c1".to_vec()]);
        assert!(read_profile(b"no plist here").is_none());
    }

    #[test]
    fn what_a_new_profile_lacks() {
        let ask = Ask {
            bundle_id: "com.a.T1".into(),
            groups: vec!["group.a".into()],
            caps: vec![INCREASED_MEMORY.into()],
            old_profile: String::new(),
        };
        let old = read_profile(&profile("T1.com.a.T1", 100, &["group.a"], &[], &[b"c1"])).unwrap();
        let mem = (INCREASED_MEMORY, plist::Value::Boolean(true));
        let full = read_profile(&profile("T1.com.a.T1", 500, &["group.a"], std::slice::from_ref(&mem), &[b"c1", b"c2"])).unwrap();
        assert!(lacks(&ask, &full, Some(&old), 200).none());
        // Expired, or another App ID's.
        assert_eq!(lacks(&ask, &full, Some(&old), 600).other, "it has expired");
        let other = read_profile(&profile("T1.com.b.T1", 500, &["group.a"], std::slice::from_ref(&mem), &[b"c1"])).unwrap();
        assert!(!lacks(&ask, &other, Some(&old), 200).other.is_empty());
        // No group, no memory.
        let bare = read_profile(&profile("T1.com.a.T1", 500, &[], &[(INCREASED_MEMORY, false.into())], &[b"c1"])).unwrap();
        let l = lacks(&ask, &bare, Some(&old), 200);
        assert_eq!((l.groups, l.caps, l.certificates), (vec!["group.a".to_string()], vec![INCREASED_MEMORY.to_string()], false));
        // A certificate the app may have been signed with is gone; and without
        // its current profile nothing says which it was.
        let moved = read_profile(&profile("T1.com.a.T1", 500, &["group.a"], std::slice::from_ref(&mem), &[b"c2"])).unwrap();
        assert!(lacks(&ask, &moved, Some(&old), 200).certificates);
        assert!(lacks(&ask, &full, None, 200).certificates);
    }
}
