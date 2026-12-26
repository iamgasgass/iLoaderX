//! The developer portal's own lists (Tools › Developer Portal): the devices
//! registered with the team, its App IDs and its app groups, what adds one or
//! takes one away, and an App ID's provisioning profile as a file.
//!
//! One FFI call carries a request as JSON and answers with JSON, on the
//! certificate session (`certs::CertSession`): developer portal only, no
//! device. Everything asked for is checked here before Apple sees it, so a typo
//! says what's wrong instead of coming back as "resultCode 35".

use std::ffi::c_char;
use std::panic::{catch_unwind, AssertUnwindSafe};
use std::time::UNIX_EPOCH;

use base64::{prelude::BASE64_STANDARD, Engine as _};
use isideload::dev::{
    app_groups::AppGroupsApi,
    app_ids::{AppId, AppIdsApi},
    developer_session::DeveloperSession,
    device_type::{dev_url, DeveloperDeviceType},
    devices::DevicesApi,
    teams::DeveloperTeam,
};
use serde::{Deserialize, Serialize};

use crate::certs::CertSession;
use crate::error_text::report_text;
use crate::ffi_util::{cstr, opt_str};

/// What Swift asks for: `{"do": "add_device", "name": …, "udid": …}`.
#[derive(Deserialize, Debug, PartialEq)]
#[serde(tag = "do", rename_all = "snake_case")]
enum Request {
    /// Devices, App IDs and app groups at once.
    Overview,
    AddDevice { name: String, udid: String },
    AddAppId { name: String, identifier: String },
    /// `id`: Apple's opaque id (`appIdId`).
    DeleteAppId { id: String },
    AddGroup { name: String, identifier: String },
    /// `id`: Apple's opaque id (`applicationGroup`).
    DeleteGroup { id: String },
    /// The team's profile for one App ID, which Apple makes when it has none.
    Profile { id: String },
}

#[derive(Serialize)]
struct Overview {
    team_id: String,
    team_name: String,
    devices: Vec<Device>,
    app_ids: Vec<Id>,
    groups: Vec<Group>,
    /// How many App IDs Apple says are left, and the most it allows; null
    /// when it doesn't say (paid teams).
    app_ids_left: Option<u64>,
    app_ids_max: Option<u64>,
    /// Why the app groups couldn't be read, "" when they were: a team Apple
    /// refuses them to still has devices and App IDs to show.
    groups_error: String,
}

#[derive(Serialize)]
struct Device {
    name: String,
    udid: String,
    /// Apple's letter: `c` for one in use. "" when it gives none.
    status: String,
}

#[derive(Serialize)]
struct Id {
    app_id_id: String,
    identifier: String,
    name: String,
    /// Unix seconds; 0 when Apple gives no date (a paid team's).
    expires: i64,
}

#[derive(Serialize)]
struct Group {
    id: String,
    identifier: String,
    name: String,
}

#[derive(Serialize)]
struct Profile {
    name: String,
    uuid: String,
    expires: i64,
    /// The `.mobileprovision`, base64-encoded.
    data: String,
}

fn seconds(date: &plist::Date) -> i64 {
    std::time::SystemTime::from(*date)
        .duration_since(UNIX_EPOCH)
        .map_or(0, |d| d.as_secs() as i64)
}

/// A UDID as Apple registers it: 40 hexadecimal digits (up to the iPhone X),
/// or 8, a dash and 16 (since the XS), however it was typed or pasted.
fn clean_udid(raw: &str) -> Result<String, String> {
    let digits: String = raw.chars().filter(|c| !c.is_whitespace() && *c != '-').collect();
    if !digits.chars().all(|c| c.is_ascii_hexdigit()) {
        return Err("A UDID has only the digits 0-9 and the letters A-F.".into());
    }
    match digits.len() {
        40 => Ok(digits.to_ascii_lowercase()),
        24 => {
            let d = digits.to_ascii_uppercase();
            Ok(format!("{}-{}", &d[..8], &d[8..]))
        }
        n => Err(format!("A UDID has 24 or 40 digits; this one has {n}.")),
    }
}

/// A reverse-DNS identifier as Apple takes it: letters, digits, dashes and
/// dots, two parts at least, none of them empty.
fn clean_identifier(raw: &str) -> Result<String, String> {
    let id = raw.trim();
    let parts: Vec<&str> = id.split('.').collect();
    let fine = |p: &&str| !p.is_empty() && p.chars().all(|c| c.is_ascii_alphanumeric() || c == '-');
    if id.len() > 155 || parts.len() < 2 || !parts.iter().all(fine) {
        return Err(format!("“{id}” isn't an identifier. Write it like com.example.app."));
    }
    Ok(id.to_string())
}

/// An app group's identifier, with the `group.` Apple wants in front.
fn clean_group(raw: &str) -> Result<String, String> {
    let id = raw.trim();
    let rest = id.strip_prefix("group.").unwrap_or(id);
    Ok(format!("group.{}", clean_identifier(rest)?))
}

/// A device's name, which Apple refuses when it's empty.
fn clean_device_name(raw: &str) -> String {
    let name: String = raw.trim().chars().filter(|c| !c.is_control()).take(50).collect();
    if name.is_empty() { "iPhone".into() } else { name }
}

fn opaque(id: &str) -> Result<&str, String> {
    if !id.is_empty() && id.len() <= 64 && id.chars().all(|c| c.is_ascii_alphanumeric()) {
        Ok(id)
    } else {
        Err("That isn't one of the portal's ids.".into())
    }
}

const IOS: DeveloperDeviceType = DeveloperDeviceType::Ios;

async fn app_ids(dev: &mut DeveloperSession, team: &DeveloperTeam) -> Result<Vec<AppId>, String> {
    let listing = dev.list_app_ids(team, IOS).await.map_err(|e| report_text(&e))?;
    Ok(listing.app_ids)
}

async fn answer(dev: &mut DeveloperSession, team: &DeveloperTeam, request: Request) -> Result<String, String> {
    match request {
        Request::Overview => {
            let devices = dev.list_devices(team, IOS).await.map_err(|e| report_text(&e))?;
            let ids = dev.list_app_ids(team, IOS).await.map_err(|e| report_text(&e))?;
            let (groups, groups_error) = match dev.list_app_groups(team, IOS).await {
                Ok(groups) => (groups, String::new()),
                Err(e) => (Vec::new(), report_text(&e)),
            };
            tracing::info!(
                "Portal: {} device(s), {} App ID(s), {} app group(s)",
                devices.len(), ids.app_ids.len(), groups.len()
            );
            json(&Overview {
                team_id: team.team_id.clone(),
                team_name: team.name.clone().unwrap_or_default(),
                devices: devices
                    .into_iter()
                    .map(|d| Device {
                        name: d.name.unwrap_or_default(),
                        udid: d.device_number,
                        status: d.status.unwrap_or_default(),
                    })
                    .collect(),
                app_ids_left: ids.available_quantity.and_then(|n| u64::try_from(n).ok()),
                app_ids_max: ids.max_quantity,
                app_ids: ids
                    .app_ids
                    .into_iter()
                    .map(|a| Id {
                        expires: a.expiration_date.as_ref().map_or(0, seconds),
                        app_id_id: a.app_id_id,
                        identifier: a.identifier,
                        name: a.name,
                    })
                    .collect(),
                groups: groups
                    .into_iter()
                    .map(|g| Group {
                        id: g.application_group,
                        identifier: g.identifier,
                        name: g.name.unwrap_or_default(),
                    })
                    .collect(),
                groups_error,
            })
        }
        Request::AddDevice { name, udid } => {
            let udid = clean_udid(&udid)?;
            // Asking twice for the same one is an error to Apple.
            let known = dev.list_devices(team, IOS).await.map_err(|e| report_text(&e))?;
            if known.iter().any(|d| clean_udid(&d.device_number).as_deref() == Ok(&udid)) {
                return Err("This device is registered with the team already.".into());
            }
            dev.add_device(team, &clean_device_name(&name), &udid, IOS)
                .await
                .map_err(|e| report_text(&e))?;
            tracing::info!("Portal: registered a device");
            Ok("{}".into())
        }
        Request::AddAppId { name, identifier } => {
            let identifier = clean_identifier(&identifier)?;
            let name = if name.trim().is_empty() { identifier.clone() } else { name };
            dev.add_app_id(team, name.trim(), &identifier, IOS).await.map_err(|e| report_text(&e))?;
            tracing::info!("Portal: added the App ID {identifier}");
            Ok("{}".into())
        }
        Request::DeleteAppId { id } => {
            dev.delete_app_id(team, opaque(&id)?, IOS).await.map_err(|e| report_text(&e))?;
            tracing::info!("Portal: deleted the App ID {id}");
            Ok("{}".into())
        }
        Request::AddGroup { name, identifier } => {
            let identifier = clean_group(&identifier)?;
            let name = if name.trim().is_empty() { identifier.clone() } else { name };
            dev.add_app_group(team, name.trim(), &identifier, IOS).await.map_err(|e| report_text(&e))?;
            tracing::info!("Portal: added the app group {identifier}");
            Ok("{}".into())
        }
        Request::DeleteGroup { id } => {
            // isideload has no call for this one; Xcode's own action does it.
            let mut body = plist::Dictionary::new();
            body.insert("teamId".into(), team.team_id.clone().into());
            body.insert("applicationGroup".into(), opaque(&id)?.into());
            dev.send_dev_request_no_response(&dev_url("deleteApplicationGroup", IOS), body)
                .await
                .map_err(|e| report_text(&e))?;
            tracing::info!("Portal: deleted the app group {id}");
            Ok("{}".into())
        }
        Request::Profile { id } => {
            let app = app_ids(dev, team)
                .await?
                .into_iter()
                .find(|a| a.app_id_id == id)
                .ok_or("That App ID is no longer on the team.")?;
            let profile = dev
                .download_team_provisioning_profile(team, &app, IOS)
                .await
                .map_err(|e| report_text(&e))?;
            tracing::info!("Portal: got the profile of {}", app.identifier);
            json(&Profile {
                name: profile.name,
                uuid: profile.uuid,
                expires: seconds(&profile.date_expire),
                data: BASE64_STANDARD.encode(Vec::<u8>::from(profile.encoded_profile)),
            })
        }
    }
}

fn json(value: &impl Serialize) -> Result<String, String> {
    serde_json::to_string(value).map_err(|e| format!("serialize the portal's answer: {e}"))
}

/// Does what `request_json` (`Request`) asks; the answer as JSON in
/// `*out_json`: `Overview`, `Profile`, or `{}` for what only changes something.
///
/// # Safety
/// `session` must be a valid pointer from `cert_signin`; `request_json` a valid
/// C string; out pointers valid and writable.
pub unsafe fn portal(
    session: *mut CertSession,
    request_json: *const c_char,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    if session.is_null() {
        *out_error = cstr("null session");
        return 2;
    }
    let session = &mut *session;
    let request: Request = match serde_json::from_str(&opt_str(request_json, "")) {
        Ok(r) => r,
        Err(e) => {
            *out_error = cstr(format!("what to ask the portal: {e}"));
            return 2;
        }
    };
    let result = catch_unwind(AssertUnwindSafe(|| {
        let (rt, dev, team) = (&session.rt, &mut session.dev, &session.team);
        rt.block_on(answer(dev, team, request))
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
            *out_error = cstr("panic while asking the developer portal");
            2
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn udids_as_apple_registers_them() {
        assert_eq!(clean_udid(" 00008110-001a2b3c4d5e6f70 ").unwrap(), "00008110-001A2B3C4D5E6F70");
        assert_eq!(clean_udid("00008110001A2B3C4D5E6F70").unwrap(), "00008110-001A2B3C4D5E6F70");
        let old = "A".repeat(40);
        assert_eq!(clean_udid(&old).unwrap(), "a".repeat(40));
        assert!(clean_udid("00008110-001A2B3C4D5E6F7").unwrap_err().contains("23"));
        assert!(clean_udid("00008110-001A2B3C4D5E6F7Z").is_err());
        assert!(clean_udid("").is_err());
        // Not one a slice could cut in the middle of a character.
        assert!(clean_udid(&"é".repeat(12)).is_err());
    }

    #[test]
    fn identifiers() {
        assert_eq!(clean_identifier(" com.example.My-App ").unwrap(), "com.example.My-App");
        for bad in ["", "app", "com..app", ".com.app", "com.app.", "com.my app", "com.app/x", "com.*", "com.àpp"] {
            assert!(clean_identifier(bad).is_err(), "{bad}");
        }
        assert!(clean_identifier(&format!("com.{}", "a".repeat(160))).is_err());
        assert_eq!(clean_group("com.example.app").unwrap(), "group.com.example.app");
        assert_eq!(clean_group("group.com.example.app").unwrap(), "group.com.example.app");
        assert!(clean_group("group.").is_err());
    }

    #[test]
    fn device_names() {
        assert_eq!(clean_device_name("  "), "iPhone");
        assert_eq!(clean_device_name(" Il mio iPhone\n"), "Il mio iPhone");
    }

    #[test]
    fn portal_ids_are_opaque_words() {
        assert!(opaque("ABC123").is_ok());
        assert!(opaque("").is_err());
        assert!(opaque("a/../b").is_err());
    }

    #[test]
    fn requests_as_swift_writes_them() {
        let read = |s: &str| serde_json::from_str::<Request>(s).unwrap();
        assert_eq!(read(r#"{"do":"overview"}"#), Request::Overview);
        assert_eq!(
            read(r#"{"do":"add_device","name":"a","udid":"b"}"#),
            Request::AddDevice { name: "a".into(), udid: "b".into() }
        );
        assert_eq!(read(r#"{"do":"delete_group","id":"X"}"#), Request::DeleteGroup { id: "X".into() });
        assert!(serde_json::from_str::<Request>(r#"{"do":"delete_everything"}"#).is_err());
    }
}
