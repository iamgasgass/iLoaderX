//! What the on-device engine (`macos_adi`) tells Apple it is, when the user
//! sets it: iLoader X's Developer portal › Client configuration, with the
//! fields of SideStore's page of that name. The app checks the values and
//! writes them to `CONFIG_KEY`; a value left out is iLoader X's own. Servers
//! say themselves what they are, so none of this reaches theirs.

use std::collections::HashMap;

use sha2::{Digest, Sha256};
use tracing::warn;

use crate::anisette::AnisetteClientInfo;
use crate::anisette::remote_v3::{CURRENT_MAC_CLIENT_INFO, CURRENT_MAC_USER_AGENT};
use crate::util::storage::SideloadingStorage;

pub const CONFIG_KEY: &str = "anisette_client.json";

/// Each value that is a header of its own, sent only when it's set.
const HEADERS: [(&str, &str); 5] = [
    ("customLocalUserID", "X-Apple-I-MD-LU"),
    ("customSerialNumber", "X-Apple-I-SRL-NO"),
    ("customRoutingInfo", "X-Apple-I-MD-RINFO"),
    ("customLocale", "X-Apple-Locale"),
    ("customTimeZone", "X-Apple-I-TimeZone"),
];
/// What Apple is told when an identity is made: with another of these it's
/// another Mac, with an identity (and a sign-in) of its own.
const IDENTITY: [&str; 3] = ["clientInfo", "customDeviceID", "customLocalUserID"];

/// The values set, by their key in SideStore's file.
#[derive(Clone, Debug, Default, PartialEq)]
pub struct ClientConfig(HashMap<String, String>);

impl ClientConfig {
    /// A value that couldn't go in a header counts as left out.
    pub fn load(storage: &dyn SideloadingStorage) -> Self {
        match storage.retrieve_data(CONFIG_KEY) {
            Ok(Some(raw)) => Self::parse(&raw),
            _ => Self::default(),
        }
    }

    fn parse(raw: &[u8]) -> Self {
        let Ok(values) = serde_json::from_slice::<HashMap<String, serde_json::Value>>(raw) else {
            warn!("The anisette client configuration can't be read; using iLoader X's own values");
            return Self::default();
        };
        let safe = |key: &str, v: &str| {
            !v.trim().is_empty()
                && v.len() <= 512
                && v.bytes().all(|b| (b' '..=b'~').contains(&b))
                && (key != "customDeviceID" || uuid::Uuid::parse_str(v).is_ok())
                && (key != "customRoutingInfo" || v.parse::<u64>().is_ok())
        };
        Self(
            values
                .into_iter()
                .filter_map(|(key, value)| Some((key, value.as_str()?.to_string())))
                .filter(|(key, value)| safe(key, value))
                .collect(),
        )
    }

    pub fn get(&self, key: &str) -> Option<&str> {
        self.0.get(key).map(String::as_str)
    }

    pub fn client_info(&self) -> AnisetteClientInfo {
        AnisetteClientInfo {
            client_info: self.get("clientInfo").unwrap_or(CURRENT_MAC_CLIENT_INFO).to_string(),
            user_agent: self.get("userAgent").unwrap_or(CURRENT_MAC_USER_AGENT).to_string(),
            xcode_version: self.get("customXcodeVersion").map(str::to_string),
            locale: self.get("customLocale").map(str::to_string),
        }
    }

    pub fn headers(&self) -> Vec<(&'static str, String)> {
        HEADERS.iter().filter_map(|(key, header)| Some((*header, self.get(key)?.to_string()))).collect()
    }

    /// Added to the names of the identity's and the session's files: "" for
    /// iLoader X's own Mac. siboot X names them the same way.
    pub fn identity(&self) -> String {
        if !IDENTITY.iter().any(|key| self.0.contains_key(*key)) {
            return String::new();
        }
        let told: Vec<&str> = IDENTITY.iter().map(|key| self.get(key).unwrap_or_default()).collect();
        format!("-{}", hex::encode(&Sha256::digest(told.join("\n").as_bytes())[..4]))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn left_out_its_iloader_xs_own() {
        for raw in [&b"{}"[..], b"nonsense", b"[]", br#"{"clientInfo": 3, "userAgent": "a\nb", "customLocale": " ",
                    "customDeviceID": "12", "customRoutingInfo": "x"}"#] {
            let config = ClientConfig::parse(raw);
            assert_eq!(config, ClientConfig::default());
            let info = config.client_info();
            assert_eq!((info.client_info.as_str(), info.user_agent.as_str()), (CURRENT_MAC_CLIENT_INFO, CURRENT_MAC_USER_AGENT));
            assert!(info.xcode_version.is_none() && info.locale.is_none());
            assert!(config.headers().is_empty() && config.identity().is_empty());
        }
    }

    #[test]
    fn only_what_apple_is_told_at_provisioning_makes_another_mac() {
        let config = ClientConfig::parse(br#"{"customTimeZone": "UTC", "customXcodeVersion": "26.0 (26A242)", "userAgent": "akd/9"}"#);
        assert_eq!(config.identity(), "");
        assert_eq!(config.headers(), [("X-Apple-I-TimeZone", "UTC".to_string())]);
        assert_eq!(config.client_info().xcode_version.as_deref(), Some("26.0 (26A242)"));
        // sha256("\n\n7"), as siboot X's three builds have it.
        assert_eq!(ClientConfig::parse(br#"{"customLocalUserID": "7"}"#).identity(), "-5c7923d1");
    }
}
