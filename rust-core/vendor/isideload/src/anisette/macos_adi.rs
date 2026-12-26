//! Anisette data made on the device, with Apple's macOS ADI (iLoader X's
//! addition, used only when chosen instead of a server).
//!
//! The daemon a Mac makes it with is downloaded from Apple's own servers,
//! checked against a fixed SHA-256 and run by the `mac-adi` interpreter. Only
//! Apple is talked to: no anisette server ever sees the identity.

use std::sync::{Arc, Mutex};
use std::time::{SystemTime, UNIX_EPOCH};

use base64::prelude::*;
use flate2::read::ZlibDecoder;
use mac_adi::{
    Adi,
    protocol::{Error as AdiError, NOT_PROVISIONED, Passwords},
    source::{BLOCK, SOURCES, Source},
};
use plist_macro::plist;
use reqwest::header::{HeaderMap, HeaderValue, RANGE};
use rootcause::prelude::*;
use serde::{Deserialize, Serialize};
use sha2::{Digest, Sha256};
use tokio::time::Duration;
use tracing::{info, warn};
use uuid::Uuid;

use crate::SideloadError;
use crate::anisette::client_config::ClientConfig;
use crate::anisette::{AnisetteClientInfo, AnisetteData, AnisetteProvider};
use crate::auth::grandslam::GrandSlam;
use crate::util::plist::PlistDataExtract;
use crate::util::storage::SideloadingStorage;

/// What stands for this engine where an anisette server's address goes.
pub const ADDRESS: &str = "adi://macos";

/// How many identities a sign-in offers Apple (`AnisetteProvider::max_identities`).
/// This engine has no second server to go on with, and asks nobody but Apple,
/// which took 3 of 93 new ones on 2026-12-26: twenty failed about every second
/// time, a hundred about once in 25.
const MAX_IDENTITIES: usize = 100;

/// Whether `url` is this engine rather than a server.
pub fn is_this_device(url: &str) -> bool {
    url.trim().trim_end_matches('/').eq_ignore_ascii_case(ADDRESS)
}

/// The identity's name in storage: another Mac the user set has its own, so
/// setting the values back finds the one of before.
fn identity_key(config: &ClientConfig) -> String {
    format!("anisette_on_this_device{}.json", config.identity())
}

/// One identity: what a Mac would be to Apple.
#[derive(Serialize, Deserialize, Clone, Default)]
struct Identity {
    /// 16 bytes, base64: the device ID and the local user ID come from them.
    identifier: String,
    /// The Mac's hardware UUID, 16 bytes in base64. ADI's file only opens with it.
    host: String,
    /// ADI's file (`adi.pb`) in base64; empty until provisioned.
    adi_pb: String,
    routing: String,
    /// The client info it was provisioned as.
    provisioned_as: String,
}

fn sixteen(text: &str) -> Option<[u8; 16]> {
    BASE64_STANDARD.decode(text).ok()?.try_into().ok()
}

impl Identity {
    fn new() -> Self {
        Identity {
            identifier: BASE64_STANDARD.encode(rand::random::<[u8; 16]>()),
            host: BASE64_STANDARD.encode(rand::random::<[u8; 16]>()),
            ..Default::default()
        }
    }

    fn is_whole(&self) -> bool {
        sixteen(&self.identifier).is_some() && sixteen(&self.host).is_some() && !self.adi_pb.is_empty()
    }

    fn device_id(&self, config: &ClientConfig) -> String {
        if let Some(set) = config.get("customDeviceID") {
            return set.to_string();
        }
        Uuid::from_bytes(sixteen(&self.identifier).unwrap_or_default()).to_string()
    }

    fn local_user(&self, config: &ClientConfig) -> String {
        if let Some(set) = config.get("customLocalUserID") {
            return set.to_string();
        }
        hex::encode(Sha256::digest(sixteen(&self.identifier).unwrap_or_default()))
    }

    fn headers(&self, config: &ClientConfig) -> Result<HeaderMap, Report> {
        let mut headers = HeaderMap::new();
        headers.insert("X-Apple-I-MD-LU", HeaderValue::from_str(&self.local_user(config))?);
        headers.insert("X-Mme-Device-Id", HeaderValue::from_str(&self.device_id(config))?);
        Ok(headers)
    }

    fn open(&self, daemon: &[u8]) -> Result<Adi, Report> {
        let state = BASE64_STANDARD.decode(&self.adi_pb)?;
        Adi::open(
            daemon,
            sixteen(&self.host).ok_or_else(|| report!("The on-device anisette identity is damaged"))?,
            Some(&state[..]).filter(|s| !s.is_empty()),
            &rand::random::<[u8; 32]>(),
            now(),
        )
        .map_err(|e| report!("On-device anisette failed").attach(e).into())
    }
}

fn now() -> (u64, u32) {
    let t = SystemTime::now().duration_since(UNIX_EPOCH).unwrap_or_default();
    (t.as_secs(), t.subsec_micros())
}

fn failed(e: AdiError) -> Report {
    match e {
        AdiError::Status(NOT_PROVISIONED) => report!(SideloadError::AnisetteNotProvisioned).into(),
        e => report!("On-device anisette failed").attach(e.to_string()).into(),
    }
}

pub struct MacosAdiProvider {
    storage: Box<dyn SideloadingStorage>,
    /// What the user set of what Apple is told.
    config: ClientConfig,
    /// Behind a lock because a resync, which only borrows the provider, changes it.
    identity: Mutex<Option<Identity>>,
    daemon: Option<Arc<Vec<u8>>>,
    /// The passwords made while provisioning the identity in use, until they're
    /// used: one run of the daemon less for each identity offered.
    first: Mutex<Option<(Passwords, SystemTime)>>,
    /// This is a full sign-in, not a saved token's use.
    full_sign_in: bool,
}

impl MacosAdiProvider {
    pub fn new(storage: Box<dyn SideloadingStorage>) -> Self {
        let config = ClientConfig::load(storage.as_ref());
        let identity = Self::load(storage.as_ref(), &config);
        Self { storage, config, identity: Mutex::new(identity), daemon: None, first: Mutex::new(None), full_sign_in: false }
    }

    fn identity(&self) -> std::sync::MutexGuard<'_, Option<Identity>> {
        self.identity.lock().unwrap_or_else(|poisoned| poisoned.into_inner())
    }

    fn first(&self) -> std::sync::MutexGuard<'_, Option<(Passwords, SystemTime)>> {
        self.first.lock().unwrap_or_else(|poisoned| poisoned.into_inner())
    }

    fn load(storage: &dyn SideloadingStorage, config: &ClientConfig) -> Option<Identity> {
        let raw = storage.retrieve_data(&identity_key(config)).ok().flatten()?;
        serde_json::from_slice::<Identity>(&raw).ok().filter(Identity::is_whole)
    }

    fn save(&self, identity: &Identity) -> Result<(), Report> {
        self.storage.store_data(&identity_key(&self.config), &serde_json::to_vec(identity)?)
    }

    fn daemon_key(source: &Source) -> String {
        format!("macos_adid_{}", &source.sha256[..16])
    }

    fn checked(source: &Source, daemon: &[u8]) -> bool {
        hex::encode(Sha256::digest(daemon)) == source.sha256
    }

    fn stored_daemon(&self) -> Option<Vec<u8>> {
        SOURCES.iter().find_map(|source| {
            let daemon = self.storage.retrieve_data(&Self::daemon_key(source)).ok().flatten()?;
            Self::checked(source, &daemon).then_some(daemon)
        })
    }

    /// Apple's daemon: the one kept from before, else downloaded.
    async fn daemon(&self) -> Result<Vec<u8>, Report> {
        if let Some(daemon) = self.stored_daemon() {
            return Ok(daemon);
        }
        let client = reqwest::ClientBuilder::new().build().context("Failed to build HTTP client")?;
        let mut last = None;
        for source in &SOURCES {
            info!("On-device anisette: downloading {}'s ADI from Apple ({} KB)", source.system, source.length / 1024);
            match Self::download(&client, source).await {
                Ok(daemon) => {
                    if let Err(e) = self.storage.store_data(&Self::daemon_key(source), &daemon) {
                        warn!("Couldn't keep Apple's ADI for next time: {e}");
                    }
                    return Ok(daemon);
                }
                Err(e) => {
                    warn!("Couldn't get {}'s ADI from Apple: {e}", source.system);
                    last = Some(e);
                }
            }
        }
        Err(last
            .unwrap_or_else(|| report!("No source").into())
            .context("On-device anisette couldn't download macOS's ADI from Apple")
            .into())
    }

    async fn download(client: &reqwest::Client, source: &Source) -> Result<Vec<u8>, Report> {
        let mut response = client
            .get(source.url)
            .header(RANGE, source.range())
            .timeout(Duration::from_secs(120))
            .send()
            .await?
            .error_for_status()?;
        // A server that ignored the range would send the whole image.
        if response.status() != reqwest::StatusCode::PARTIAL_CONTENT {
            bail!("Apple's server didn't send the part asked for");
        }
        let mut block = Vec::with_capacity(source.length as usize);
        while let Some(chunk) = response.chunk().await? {
            if block.len() + chunk.len() > source.length as usize {
                bail!("Apple's server sent more than the part asked for");
            }
            block.extend_from_slice(&chunk);
        }
        let mut inflated = Vec::new();
        std::io::Read::read_to_end(
            &mut std::io::Read::take(ZlibDecoder::new(&block[..]), BLOCK as u64),
            &mut inflated,
        )?;
        let daemon = source.cut(&inflated).ok_or_else(|| report!("The download is incomplete"))?;
        if !Self::checked(source, daemon) {
            bail!("The download isn't the file expected (its SHA-256 differs)");
        }
        Ok(daemon.to_vec())
    }

    fn data(&self, sim: Option<&str>) -> Result<AnisetteData, Report> {
        // Held throughout: ADI answers one request at a time.
        let mut current = self.identity();
        let identity = current.as_mut().ok_or(SideloadError::AnisetteNotProvisioned)?;
        let first = self.first().take().filter(|(_, made)| {
            sim.is_none() && made.elapsed().is_ok_and(|age| age < Duration::from_secs(30))
        });
        if let Some((passwords, made)) = first {
            return Ok(self.headers(identity, passwords, made));
        }
        let daemon = self.daemon.as_ref().ok_or(SideloadError::AnisetteNotProvisioned)?;
        let mut adi = identity.open(daemon)?;
        if let Some(sim) = sim {
            adi.synchronize(&BASE64_STANDARD.decode(sim)?).map_err(failed)?;
        }
        let passwords = adi.passwords().map_err(failed)?;
        if let Some(state) = adi.state() {
            let adi_pb = BASE64_STANDARD.encode(state);
            if adi_pb != identity.adi_pb {
                identity.adi_pb = adi_pb;
                self.save(identity)?;
            }
        }
        Ok(self.headers(identity, passwords, SystemTime::now()))
    }

    fn headers(&self, identity: &Identity, passwords: Passwords, generated_at: SystemTime) -> AnisetteData {
        AnisetteData {
            machine_id: BASE64_STANDARD.encode(passwords.machine),
            one_time_password: BASE64_STANDARD.encode(passwords.one_time),
            routing_info: self.config.get("customRoutingInfo").unwrap_or(&identity.routing).to_string(),
            _device_description: self.config.client_info().client_info,
            device_unique_identifier: identity.device_id(&self.config),
            _local_user_id: identity.local_user(&self.config),
            generated_at,
            extra: self.config.headers(),
            locale: self.config.get("customLocale").map(str::to_string),
        }
    }

    /// Has Apple provision a new identity: the same two requests a new Mac
    /// makes, with no Apple Account in them. Its first passwords come with it.
    async fn make_identity(
        daemon: &[u8],
        config: &ClientConfig,
        gs: Arc<GrandSlam>,
    ) -> Result<(Identity, Passwords), Report> {
        let (start, finish) = (gs.get_url("midStartProvisioning")?, gs.get_url("midFinishProvisioning")?);
        let mut identity = Identity::new();
        let mut adi = identity.open(daemon)?;

        let body = plist!(dict { "Header": {}, "Request": {} });
        let reply = gs
            .plist_request(&start, &body, Some(identity.headers(config)?), false)
            .await
            .context("Failed to send start provisioning request")?;
        let spim = BASE64_STANDARD.decode(reply.get_str("spim")?)?;
        let (cpim, session) = adi.start_provisioning(&spim).map_err(failed)?;

        let body = plist!(dict {
            "Header": {},
            "Request": { "cpim": BASE64_STANDARD.encode(cpim) }
        });
        let reply = gs
            .plist_request(&finish, &body, Some(identity.headers(config)?), false)
            .await
            .context("Failed to send end provisioning request")?;
        let ptm = BASE64_STANDARD.decode(reply.get_str("ptm")?)?;
        let tk = BASE64_STANDARD.decode(reply.get_str("tk")?)?;
        adi.set_now(now());
        adi.finish_provisioning(session, &ptm, &tk).map_err(failed)?;
        if let Ok(routing) = reply.get_str("X-Apple-I-MD-RINFO")
            && let Ok(number) = routing.parse()
        {
            adi.set_routing(number).map_err(failed)?;
            identity.routing = routing.to_string();
        }
        // Checked before it's kept.
        let passwords = adi.passwords().map_err(failed)?;
        identity.adi_pb = BASE64_STANDARD
            .encode(adi.state().ok_or_else(|| report!("On-device anisette kept no identity"))?);
        identity.provisioned_as = config.client_info().client_info;
        Ok((identity, passwords))
    }

    /// Whether there is an identity this sign-in can use.
    fn has_identity(&self) -> bool {
        self.identity()
            .as_ref()
            .is_some_and(|i| !self.full_sign_in || i.provisioned_as == self.config.client_info().client_info)
    }
}

#[async_trait::async_trait]
impl AnisetteProvider for MacosAdiProvider {
    async fn get_anisette_data(&self) -> Result<AnisetteData, Report> {
        self.data(None)
    }

    async fn resync(&self, sim: &str) -> Result<AnisetteData, Report> {
        self.data(Some(sim))
    }

    async fn get_client_info(&self) -> Result<AnisetteClientInfo, Report> {
        Ok(self.config.client_info())
    }

    fn require_current_mac_identity(&mut self) {
        self.full_sign_in = true;
    }

    /// Apple refuses some new identities for good (-29004, see
    /// `RemoteV3AnisetteProvider::refuse_identity`). A full sign-in only starts
    /// once the saved token is of no use, so nothing is lost with this one.
    fn refuse_identity(&mut self) -> bool {
        *self.identity() = None;
        *self.first() = None;
        if let Err(e) = self.storage.delete(&identity_key(&self.config)) {
            warn!("Couldn't delete the anisette identity Apple refused: {e}");
            return false;
        }
        true
    }

    fn max_identities(&self) -> usize {
        MAX_IDENTITIES
    }

    fn needs_provisioning(&self) -> Result<bool, Report> {
        Ok(self.daemon.is_none() || !self.has_identity())
    }

    async fn provision(&mut self, gs: Arc<GrandSlam>, rejected: bool) -> Result<(), Report> {
        let daemon = match &self.daemon {
            Some(daemon) => daemon.clone(),
            None => Arc::new(self.daemon().await?),
        };
        if rejected || !self.has_identity() {
            info!("On-device anisette: provisioning a new identity with Apple");
            let (identity, passwords) = Self::make_identity(&daemon, &self.config, gs)
                .await
                .context("On-device anisette couldn't be provisioned")?;
            self.save(&identity)?;
            *self.identity() = Some(identity);
            *self.first() = Some((passwords, SystemTime::now()));
            info!("On-device anisette: provisioned");
        }
        self.daemon = Some(daemon);
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::anisette::client_config::CONFIG_KEY;
    use crate::anisette::remote_v3::CURRENT_MAC_CLIENT_INFO;
    use crate::util::storage::InMemoryStorage;

    fn wait<T>(work: impl std::future::Future<Output = T>) -> T {
        tokio::runtime::Builder::new_current_thread().enable_all().build().unwrap().block_on(work)
    }

    fn whole() -> Identity {
        Identity {
            adi_pb: BASE64_STANDARD.encode(b"state"),
            provisioned_as: CURRENT_MAC_CLIENT_INFO.into(),
            ..Identity::new()
        }
    }

    #[test]
    fn the_address_is_told_from_a_server() {
        assert!(is_this_device("adi://macos"));
        assert!(is_this_device(" ADI://macOS/ "));
        assert!(!is_this_device("https://ani.iloader.app"));
        assert!(!is_this_device(""));
    }

    #[test]
    fn an_identity_is_kept_and_a_refused_one_is_dropped() {
        let storage = Box::new(InMemoryStorage::new());
        let made = whole();
        storage.store_data(&identity_key(&ClientConfig::default()), &serde_json::to_vec(&made).unwrap()).unwrap();
        let mut provider = MacosAdiProvider::new(storage);
        assert_eq!(provider.identity().as_ref().unwrap().device_id(&ClientConfig::default()), made.device_id(&ClientConfig::default()));
        // The daemon still has to be there.
        assert!(provider.needs_provisioning().unwrap());
        provider.daemon = Some(Arc::new(Vec::new()));
        assert!(!provider.needs_provisioning().unwrap());
        assert!(provider.refuse_identity());
        assert!(provider.needs_provisioning().unwrap());
        assert!(MacosAdiProvider::load(provider.storage.as_ref(), &provider.config).is_none());
        // And without one, the generator is told to provision.
        let error = wait(provider.get_anisette_data()).unwrap_err();
        assert!(crate::anisette::is_not_provisioned(&error));
    }

    #[test]
    fn the_first_passwords_are_used_once_and_while_fresh() {
        let mut provider = MacosAdiProvider::new(Box::new(InMemoryStorage::new()));
        assert_eq!(provider.max_identities(), 100);
        // No daemon here: only the passwords kept can answer.
        provider.daemon = Some(Arc::new(Vec::new()));
        let made = Passwords { machine: vec![1; 60], one_time: vec![2; 28] };
        let set = |provider: &MacosAdiProvider, at| {
            *provider.identity() = Some(whole());
            *provider.first() = Some((made.clone(), at));
        };
        set(&provider, SystemTime::now());
        let data = wait(provider.get_anisette_data()).unwrap();
        assert_eq!(data.machine_id, BASE64_STANDARD.encode([1; 60]));
        assert_eq!(data.one_time_password, BASE64_STANDARD.encode([2; 28]));
        assert!(!data.needs_refresh());
        assert!(wait(provider.get_anisette_data()).is_err(), "used once");
        set(&provider, SystemTime::now() - Duration::from_secs(31));
        assert!(wait(provider.get_anisette_data()).is_err(), "too old");
        set(&provider, SystemTime::now());
        assert!(wait(provider.resync("AA==")).is_err(), "a resync makes new ones");
        set(&provider, SystemTime::now());
        assert!(provider.refuse_identity());
        assert!(provider.first().is_none(), "gone with the identity");
    }

    #[test]
    fn an_identity_made_as_another_mac_isnt_used_to_sign_in() {
        let storage = Box::new(InMemoryStorage::new());
        let old = Identity { provisioned_as: "<Mac14,2> <macOS;13.1;22C65>".into(), ..whole() };
        storage.store_data(&identity_key(&ClientConfig::default()), &serde_json::to_vec(&old).unwrap()).unwrap();
        let mut provider = MacosAdiProvider::new(storage);
        provider.daemon = Some(Arc::new(Vec::new()));
        assert!(!provider.needs_provisioning().unwrap());
        provider.require_current_mac_identity();
        assert!(provider.needs_provisioning().unwrap());
    }

    #[test]
    fn another_mac_the_user_set_has_an_identity_of_its_own() {
        let storage = Box::new(InMemoryStorage::new());
        let own = whole();
        storage.store_data(&identity_key(&ClientConfig::default()), &serde_json::to_vec(&own).unwrap()).unwrap();
        let config = br#"{"clientInfo": "<Mac15,3> <Mac OS X;15.1;24B83> <x>", "customLocalUserID": "0", "customLocale": "it_IT",
            "customDeviceID": "01234567-89AB-CDEF-0123-456789ABCDEF", "customRoutingInfo": "42", "customTimeZone": "CET",
            "customSerialNumber": "C02X", "customXcodeVersion": "26.0 (26A242)"}"#;
        storage.store_data(CONFIG_KEY, config).unwrap();
        let mut provider = MacosAdiProvider::new(storage);
        provider.daemon = Some(Arc::new(Vec::new()));
        assert!(provider.needs_provisioning().unwrap());
        let info = wait(provider.get_client_info()).unwrap();
        assert_eq!(info.client_info, "<Mac15,3> <Mac OS X;15.1;24B83> <x>");
        assert_eq!((info.xcode_version.as_deref(), info.locale.as_deref()), (Some("26.0 (26A242)"), Some("it_IT")));

        // Provisioned as it, and kept beside iLoader X's own.
        let made = Identity { provisioned_as: info.client_info, ..whole() };
        let told = made.headers(&provider.config).unwrap();
        assert_eq!(told["X-Apple-I-MD-LU"], "0");
        assert_eq!(told["X-Mme-Device-Id"], "01234567-89AB-CDEF-0123-456789ABCDEF");
        provider.save(&made).unwrap();
        *provider.identity() = Some(made);
        provider.require_current_mac_identity();
        assert!(!provider.needs_provisioning().unwrap());
        let kept = MacosAdiProvider::load(provider.storage.as_ref(), &ClientConfig::default()).unwrap();
        assert_eq!(kept.identifier, own.identifier);

        // What goes with each request.
        let data = AnisetteData {
            extra: provider.config.headers(),
            locale: Some("it_IT".into()),
            ..AnisetteData::for_tests()
        };
        let headers = data.get_headers();
        for (name, value) in [("X-Apple-I-MD-LU", "0"), ("X-Apple-I-SRL-NO", "C02X"), ("X-Apple-I-MD-RINFO", "42"),
                              ("X-Apple-Locale", "it_IT"), ("X-Apple-I-TimeZone", "CET")] {
            assert_eq!(headers[name], value);
        }
        assert!(headers["X-Apple-I-Client-Time"].ends_with('Z') && headers["X-Apple-I-Client-Time"].len() == 20);
        assert_eq!(data.get_client_provided_data()["loc"].as_string(), Some("it_IT"));
        assert_eq!(AnisetteData::for_tests().get_headers().len(), 3);
    }

    #[test]
    fn a_kept_daemon_that_changed_isnt_used() {
        let storage = Box::new(InMemoryStorage::new());
        storage.store_data(&MacosAdiProvider::daemon_key(&SOURCES[0]), b"not Apple's").unwrap();
        assert!(MacosAdiProvider::new(storage).stored_daemon().is_none());
    }

    #[test]
    fn a_damaged_identity_is_no_identity() {
        let storage = InMemoryStorage::new();
        for raw in [&b"{}"[..], b"nonsense", br#"{"identifier":"AA==","host":"AA==","adi_pb":"AA==","routing":"","provisioned_as":""}"#] {
            storage.store_data(&identity_key(&ClientConfig::default()), raw).unwrap();
            assert!(MacosAdiProvider::load(&storage, &ClientConfig::default()).is_none());
        }
    }

    /// Against Apple: a whole sign-in up to the account. Identities until Apple
    /// takes one, then its answer about an address that can't exist. Minutes.
    #[test]
    #[ignore = "talks to Apple"]
    fn a_sign_in_against_apple() {
        use crate::auth::apple_account::AppleAccount;
        wait(async {
            let storage = std::env::temp_dir().join(format!("mac-adi-sign-in-{}", std::process::id()));
            let kept = || Box::new(crate::util::fs_storage::FsStorage::new(storage.clone()));
            let started = std::time::Instant::now();
            let error = AppleAccount::builder(&format!("iloaderx{:08x}@icloud.invalid", rand::random::<u32>()))
                .anisette_generator(crate::anisette::provider_for(ADDRESS, kept()).unwrap())
                .login("not-a-password", |_| async { unreachable!("no account, no code") })
                .await
                .err()
                .map(|e| format!("{e:?}"))
                .unwrap_or_default();
            println!("{:?}", started.elapsed());
            assert!(error.contains("-20970"), "{error}");
            assert!(MacosAdiProvider::load(&*kept(), &ClientConfig::default()).is_some(), "the one Apple took is kept");
            std::fs::remove_dir_all(storage).unwrap();
        });
    }

    /// Against Apple: downloads the daemon, provisions an identity (no Apple
    /// Account involved) and makes headers with it, then again from what was
    /// kept. `cargo test -- --ignored on_this_device`.
    #[test]
    #[ignore = "talks to Apple"]
    fn on_this_device_against_apple() {
        wait(async {
            let storage = std::env::temp_dir().join(format!("mac-adi-{}", std::process::id()));
            let open = || MacosAdiProvider::new(Box::new(crate::util::fs_storage::FsStorage::new(storage.clone())));
            let mut provider = open();
            let gs = Arc::new(GrandSlam::new(provider.get_client_info().await.unwrap(), false).await.unwrap());
            provider.require_current_mac_identity();
            provider.provision(gs.clone(), false).await.unwrap();
            let first = provider.get_anisette_data().await.unwrap();
            assert_eq!(BASE64_STANDARD.decode(&first.machine_id).unwrap().len(), 60);
            assert_eq!(BASE64_STANDARD.decode(&first.one_time_password).unwrap().len(), 28);
            let mut again = open();
            again.provision(gs, false).await.unwrap();
            let second = again.get_anisette_data().await.unwrap();
            assert_eq!(first.machine_id, second.machine_id);
            assert_eq!(first.device_unique_identifier, second.device_unique_identifier);
            std::fs::remove_dir_all(storage).unwrap();
        });
    }
}
