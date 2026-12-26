pub mod client_config;
pub mod macos_adi;
pub mod remote_v3;

use crate::auth::grandslam::GrandSlam;
use plist::Dictionary;
use plist_macro::plist;
use reqwest::header::HeaderMap;
use rootcause::prelude::*;
use serde::Deserialize;
use std::{collections::HashMap, sync::Arc, time::SystemTime};
use tokio::sync::RwLock;
use tracing::warn;

#[derive(Deserialize, Debug, Clone, Default)]
pub struct AnisetteClientInfo {
    pub client_info: String,
    pub user_agent: String,
    /// Set by `client_config` alone, never read from a server's answer.
    #[serde(skip)]
    pub xcode_version: Option<String>,
    #[serde(skip)]
    pub locale: Option<String>,
}

/// The language Apple is told, unless `client_config` sets another.
pub const LOCALE: &str = "en_US";

#[derive(Debug, Clone)]
pub struct AnisetteData {
    machine_id: String,
    one_time_password: String,
    pub routing_info: String,
    _device_description: String,
    device_unique_identifier: String,
    _local_user_id: String,
    generated_at: SystemTime,
    /// `client_config`'s: headers sent besides these, and the cpd's language.
    extra: Vec<(&'static str, String)>,
    locale: Option<String>,
}

// Some headers don't seem to be required. I guess not including them is technically more efficient soooo
impl AnisetteData {
    pub fn get_headers(&self) -> HashMap<String, String> {
        //let dt: DateTime<Utc> = Utc::now().round_subsecs(0);

        let mut headers = HashMap::from_iter([
            // (
            //     "X-Apple-I-Client-Time".to_string(),
            //     dt.format("%+").to_string().replace("+00:00", "Z"),
            // ),
            // ("X-Apple-I-SRL-NO".to_string(), serial),
            // ("X-Apple-I-TimeZone".to_string(), "UTC".to_string()),
            // ("X-Apple-Locale".to_string(), "en_US".to_string()),
            // ("X-Apple-I-MD-RINFO".to_string(), self.routing_info.clone()),
            // ("X-Apple-I-MD-LU".to_string(), self.local_user_id.clone()),
            (
                "X-Mme-Device-Id".to_string(),
                self.device_unique_identifier.clone(),
            ),
            ("X-Apple-I-MD".to_string(), self.one_time_password.clone()),
            ("X-Apple-I-MD-M".to_string(), self.machine_id.clone()),
            // (
            //     "X-Mme-Client-Info".to_string(),
            //     self.device_description.clone(),
            // ),
        ]);
        headers.extend(self.extra.iter().map(|(name, value)| (name.to_string(), value.clone())));
        // A time zone goes with the time it's said in.
        if headers.contains_key("X-Apple-I-TimeZone") {
            let now = SystemTime::now().duration_since(SystemTime::UNIX_EPOCH).unwrap_or_default().as_secs();
            let now = SystemTime::UNIX_EPOCH + std::time::Duration::from_secs(now);
            headers.insert("X-Apple-I-Client-Time".to_string(), plist::Date::from(now).to_xml_format());
        }
        headers
    }

    pub fn get_header_map(&self) -> Result<HeaderMap, Report> {
        let headers_map = self.get_headers();
        let mut header_map = HeaderMap::new();

        for (key, value) in headers_map {
            header_map.insert(
                reqwest::header::HeaderName::from_bytes(key.as_bytes())?,
                reqwest::header::HeaderValue::from_str(&value)?,
            );
        }

        Ok(header_map)
    }

    pub fn get_client_provided_data(&self) -> Dictionary {
        let headers = self.get_headers();

        let mut cpd = plist!(dict {
            "bootstrap": "true",
            "icscrec": "true",
            "loc": self.locale.as_deref().unwrap_or(LOCALE),
            "pbe": "false",
            "prkgen": "true",
            "svct": "iCloud"
        });

        for (key, value) in headers {
            cpd.insert(key.to_string(), plist::Value::String(value));
        }

        cpd
    }

    /// Placeholder values, for tests that send requests to a local server.
    #[cfg(test)]
    pub(crate) fn for_tests() -> Self {
        Self::for_device("device-id")
    }

    /// `for_tests`, from the identity with this device ID.
    #[cfg(test)]
    pub(crate) fn for_device(device_id: &str) -> Self {
        AnisetteData {
            machine_id: "machine-id".into(),
            one_time_password: "otp".into(),
            routing_info: "17106176".into(),
            _device_description: "<test>".into(),
            device_unique_identifier: device_id.into(),
            _local_user_id: "local-user".into(),
            generated_at: SystemTime::now(),
            extra: Vec::new(),
            locale: None,
        }
    }

    pub fn needs_refresh(&self) -> bool {
        let elapsed = self.generated_at.elapsed();
        match elapsed {
            Ok(elapsed) => elapsed.as_secs() > 60,
            Err(_) => {
                warn!("Unable to determine anisette data age, treating as expired");
                true
            }
        }
    }
}

/// How many anisette identities a sign-in offers Apple through one server
/// before it gives up on -29004. Apple took 27 of 326 new ones on 2026-12-25
/// (every second one the day before), so twenty on each of the two servers the
/// app tries all fail about once in 30 sign-ins. Each takes 3 to 4 seconds.
pub const MAX_IDENTITIES: usize = 20;

#[async_trait::async_trait]
pub trait AnisetteProvider {
    /// Fails with `SideloadError::AnisetteNotProvisioned` when the server says
    /// the identity in use isn't provisioned with it (ADI error -45061).
    async fn get_anisette_data(&self) -> Result<AnisetteData, Report>;

    /// Anisette data made after applying the resync data (`sim`, base64)
    /// GrandSlam sent with an hsc 434.
    async fn resync(&self, _sim: &str) -> Result<AnisetteData, Report> {
        Err(report!("This anisette provider can't resync"))
    }

    async fn get_client_info(&self) -> Result<AnisetteClientInfo, Report>;

    /// Whether the server makes its anisette data with Apple's Android ADI
    /// library (`remote_v3::android_adi`), once its client info has been
    /// asked for.
    fn runs_android_adi(&self) -> bool {
        false
    }

    /// From now on, only picks an identity provisioned as the client it
    /// reports when that is a current Mac (`remote_v3`'s `Slots::fits`). For a
    /// full sign-in; a saved token stays with the identity it was issued to.
    fn require_current_mac_identity(&mut self) {}

    /// Apple has refused the identity in use itself (GrandSlam -29004): stop
    /// using it for full sign-ins, so that the next `provision` picks or makes
    /// another. Returns whether there will be another to try.
    fn refuse_identity(&mut self) -> bool {
        false
    }

    /// How many identities one sign-in offers Apple before it gives up on
    /// -29004.
    fn max_identities(&self) -> usize {
        MAX_IDENTITIES
    }

    /// Picks the identity to use, provisioning one if needed. `rejected` says
    /// the server has just refused the identity in use as not provisioned.
    async fn provision(&mut self, gs: Arc<GrandSlam>, rejected: bool) -> Result<(), Report>;

    fn needs_provisioning(&self) -> Result<bool, Report>;
}

/// The provider for `url`: a server's, or this device's own ADI for
/// `macos_adi::ADDRESS`. `storage` keeps the identities.
pub fn provider_for(
    url: &str,
    storage: Box<dyn crate::util::storage::SideloadingStorage>,
) -> Result<AnisetteDataGenerator, Report> {
    let provider: Arc<RwLock<dyn AnisetteProvider + Send + Sync>> = if macos_adi::is_this_device(url) {
        Arc::new(RwLock::new(macos_adi::MacosAdiProvider::new(storage)))
    } else {
        Arc::new(RwLock::new(remote_v3::RemoteV3AnisetteProvider::new(url, storage, "0".to_string())?))
    };
    Ok(AnisetteDataGenerator::new(provider))
}

/// True if `report` is, or was caused by, `SideloadError::AnisetteNotProvisioned`.
pub fn is_not_provisioned(report: &Report) -> bool {
    report.iter_reports().any(|cause| {
        matches!(
            cause.downcast_current_context::<crate::SideloadError>(),
            Some(crate::SideloadError::AnisetteNotProvisioned)
        )
    })
}

#[derive(Clone)]
pub struct AnisetteDataGenerator {
    provider: Arc<RwLock<dyn AnisetteProvider + Send + Sync>>,
    data: Option<Arc<AnisetteData>>,
}

impl AnisetteDataGenerator {
    pub fn new(provider: Arc<RwLock<dyn AnisetteProvider + Send + Sync>>) -> Self {
        AnisetteDataGenerator {
            provider,
            data: None,
        }
    }

    pub async fn get_anisette_data(
        &mut self,
        gs: Arc<GrandSlam>,
    ) -> Result<Arc<AnisetteData>, Report> {
        if let Some(data) = &self.data
            && !data.needs_refresh()
        {
            return Ok(data.clone());
        }

        // An identity the server refuses as not provisioned (one made on
        // another ADI library, or one the server lost) gets one more pick.
        let mut rejected = false;
        for _ in 0..2 {
            // trying to avoid locking as write unless necessary to promote concurrency
            let provider = self.provider.read().await;
            if rejected || provider.needs_provisioning()? {
                drop(provider);
                let mut provider_write = self.provider.write().await;
                provider_write.provision(gs.clone(), rejected).await?;
            }

            let provider = self.provider.read().await;
            match provider.get_anisette_data().await {
                Ok(data) => {
                    let arc_data = Arc::new(data);
                    self.data = Some(arc_data.clone());
                    return Ok(arc_data);
                }
                Err(e) if !rejected && is_not_provisioned(&e) => {
                    warn!("The anisette server says this identity isn't provisioned with it");
                    rejected = true;
                }
                Err(e) => return Err(e),
            }
        }
        unreachable!("the second pass returns")
    }

    /// Resyncs with `sim` (see `AnisetteProvider::resync`) and replaces the
    /// cached data with what comes back.
    pub async fn resync(&mut self, sim: &str) -> Result<Arc<AnisetteData>, Report> {
        let provider = self.provider.read().await;
        let data = Arc::new(provider.resync(sim).await?);
        self.data = Some(data.clone());
        Ok(data)
    }

    pub async fn get_client_info(&self) -> Result<AnisetteClientInfo, Report> {
        let provider = self.provider.read().await;
        provider.get_client_info().await
    }

    /// See `AnisetteProvider::runs_android_adi`.
    pub async fn runs_android_adi(&self) -> bool {
        self.provider.read().await.runs_android_adi()
    }

    /// See `AnisetteProvider::require_current_mac_identity`. Drops this
    /// generator's cached data, which may come from an identity that no longer
    /// fits.
    pub async fn require_current_mac_identity(&mut self) {
        self.provider.write().await.require_current_mac_identity();
        self.data = None;
    }

    /// See `AnisetteProvider::refuse_identity`. Drops this generator's cached
    /// data with the identity it came from.
    pub async fn refuse_identity(&mut self) -> bool {
        self.data = None;
        self.provider.write().await.refuse_identity()
    }

    /// See `AnisetteProvider::max_identities`.
    pub async fn max_identities(&self) -> usize {
        self.provider.read().await.max_identities()
    }
}
