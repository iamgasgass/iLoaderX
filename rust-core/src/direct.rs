//! Direct Connection: this iPhone's own lockdownd, without a loopback VPN.
//!
//! iOS refuses an app's plain connection to one of the iPhone's own addresses
//! (EPERM), which is what the loopback VPN gets round by lending the iPhone an
//! address that isn't its own. There's another way: an IPv6 socket that also
//! speaks IPv4 (`IPV6_V6ONLY` off), bound to the loopback interface
//! (`IPV6_BOUND_IF` = `lo0`), dialling the iPhone's own IPv4 address in its
//! IPv4-mapped form (`::ffff:192.168.1.20`). lockdownd then sees a connection
//! to the address it serves the local network on, and nothing leaves the
//! iPhone.
//!
//! So it needs an address of the iPhone's own that lockdownd serves: Wi-Fi's,
//! or Personal Hotspot's when there's no Wi-Fi. Mobile data's own address
//! (`pdp_ip0`) is a point-to-point link's and doesn't count.
//! `DirectLink.hosts` picks them.
//!
//! What runs on top is the classic route: a lockdown pair record opens a
//! session, CoreDeviceProxy opens the tunnel, and every service goes through
//! it. [`tunnel_ffi`] and [`heartbeat_ffi`] do what idevice's own
//! `tunnel_create_usb` and `heartbeat_connect` do, with a time limit those
//! don't have, and hand back the same handles, so nothing above changes.
//!
//! An RPPairing record, the kind this iPhone makes by pairing with itself, has
//! a route of its own, [`pairing_tunnel`]: the remote-pairing listener, dialled
//! the same way. Whether iOS keeps such a tunnel open to itself is what the
//! app's check finds out. And a lockdown record can have an RPPairing one made
//! beside it, over the tunnel it opens ([`remote_record`]), for the apps that
//! read only that.
//!
//! The technique is the one SideKite 2.3.1 ships, learned from how it behaves;
//! the code here is iLoader X's own.

use std::ffi::{c_char, c_void};
use std::future::Future;
use std::io;
use std::net::{IpAddr, Ipv4Addr, SocketAddr, SocketAddrV6};
use std::panic::{catch_unwind, AssertUnwindSafe};
use std::pin::Pin;
use std::time::Duration;

use idevice::core_device_proxy::CoreDeviceProxy;
use idevice::heartbeat::HeartbeatClient;
use idevice::pairing_file::PairingFile;
use idevice::provider::IdeviceProvider;
use idevice::remote_pairing::{
    connect_tls_psk_tunnel_native, RemotePairingClient, RpPairingFile, RpPairingSocket,
};
use idevice::rsd::RsdHandshake;
use idevice::tcp::handle::AdapterHandle as TunnelAdapter;
use idevice::{Idevice, IdeviceError, IdeviceService, RemoteXpcClient};
use idevice_ffi::core_device_proxy::AdapterHandle;
use idevice_ffi::heartbeat::HeartbeatClientHandle;
use idevice_ffi::provider::IdeviceProviderHandle;
use idevice_ffi::rp_pairing_file::RpPairingFileHandle;
use idevice_ffi::rsd::RsdHandshakeHandle;
use idevice_ffi::IdevicePairingFile;
use tokio::net::{TcpSocket, TcpStream};
use tokio::time::timeout;

use crate::ffi_util::{cstr, req_str};

/// `si_direct_probe`'s results. lockdownd answered; nothing listens there
/// (refused); nothing came back in time; iOS wouldn't let the app connect
/// (EPERM, EACCES); something took the connection and hung up or answered as
/// something else; any other failure; an argument was wrong.
pub const ANSWERED: i32 = 0;
pub const REFUSED: i32 = 1;
pub const TIMED_OUT: i32 = 2;
pub const BLOCKED: i32 = 3;
pub const HUNG_UP: i32 = 4;
pub const FAILED: i32 = 5;
pub const INVALID: i32 = -1;

/// lockdownd's port, the same on every iPhone.
const LOCKDOWN_PORT: u16 = 62078;
/// What lockdownd calls itself in its answer to `QueryType`.
const LOCKDOWN_TYPE: &str = "com.apple.mobile.lockdown";
/// Nothing leaves the iPhone, so a connection opens at once or not at all.
const CONNECT_LIMIT: Duration = Duration::from_secs(5);

/// `ip` as the IPv6 socket dials it: `::ffff:a.b.c.d`.
fn mapped(ip: Ipv4Addr, port: u16) -> SocketAddr {
    SocketAddr::V6(SocketAddrV6::new(ip.to_ipv6_mapped(), port, 0, 0))
}

/// The socket the connection goes out on: IPv6, open to IPv4-mapped
/// addresses, and on Apple's systems bound to `lo0`.
fn socket() -> io::Result<TcpSocket> {
    let socket = TcpSocket::new_v6()?;
    set_int(&socket, libc::IPV6_V6ONLY, 0)?;
    #[cfg(target_vendor = "apple")]
    {
        // SAFETY: a NUL-terminated literal.
        let lo0 = unsafe { libc::if_nametoindex(c"lo0".as_ptr()) };
        if lo0 == 0 {
            return Err(io::Error::last_os_error());
        }
        set_int(&socket, libc::IPV6_BOUND_IF, lo0 as libc::c_int)?;
    }
    Ok(socket)
}

/// Sets one of the socket's integer `IPPROTO_IPV6` options.
fn set_int(socket: &TcpSocket, option: libc::c_int, value: libc::c_int) -> io::Result<()> {
    use std::os::fd::AsRawFd;
    // SAFETY: the descriptor is open for as long as `socket` is, and the value
    // is read during the call.
    let result = unsafe {
        libc::setsockopt(
            socket.as_raw_fd(),
            libc::IPPROTO_IPV6,
            option,
            (&value as *const libc::c_int).cast::<c_void>(),
            size_of::<libc::c_int>() as libc::socklen_t,
        )
    };
    if result == 0 {
        Ok(())
    } else {
        Err(io::Error::last_os_error())
    }
}

/// Connects to `port` on `ip`, one of this iPhone's own addresses.
pub(crate) async fn dial(ip: Ipv4Addr, port: u16, limit: Duration) -> io::Result<TcpStream> {
    let socket = match socket() {
        // A test machine whose kernel has no IPv6 (a Linux container) still
        // tests what's said over the connection. Never in the app, and never
        // on a Mac, where the tests use the socket the app does.
        #[cfg(all(test, not(target_vendor = "apple")))]
        Err(e) if e.raw_os_error() == Some(libc::EAFNOSUPPORT) => {
            return TcpStream::connect((ip, port)).await;
        }
        socket => socket?,
    };
    match timeout(limit, socket.connect(mapped(ip, port))).await {
        Ok(connected) => connected,
        Err(_) => Err(io::Error::from(io::ErrorKind::TimedOut)),
    }
}

/// Reaches this iPhone's lockdownd and the services it starts, each at
/// [`dial`].
#[derive(Debug)]
struct DirectProvider {
    ip: Ipv4Addr,
    pairing_file: PairingFile,
    label: String,
}

impl IdeviceProvider for DirectProvider {
    fn connect(
        &self,
        port: u16,
    ) -> Pin<Box<dyn Future<Output = Result<Idevice, IdeviceError>> + Send>> {
        let (ip, label) = (self.ip, self.label.clone());
        Box::pin(async move {
            let stream = dial(ip, port, CONNECT_LIMIT).await?;
            Ok(Idevice::new(Box::new(stream), label))
        })
    }

    fn label(&self) -> &str {
        &self.label
    }

    fn get_pairing_file(
        &self,
    ) -> Pin<Box<dyn Future<Output = Result<PairingFile, IdeviceError>> + Send>> {
        let pairing_file = self.pairing_file.clone();
        Box::pin(async move { Ok(pairing_file) })
    }
}

/// Asks what's at `ip`:`port` for its type, which lockdownd tells anyone, and
/// says how it went, with a line for the log. `limit` covers the connection,
/// and the answer again.
async fn probe(ip: Ipv4Addr, port: u16, limit: Duration) -> (i32, String) {
    let stream = match dial(ip, port, limit).await {
        Ok(stream) => stream,
        Err(e) => return refusal(&e),
    };
    let mut device = Idevice::new(Box::new(stream), "iLoader X");
    match timeout(limit, device.get_type()).await {
        Ok(Ok(kind)) if kind == LOCKDOWN_TYPE => (ANSWERED, "lockdownd answered".into()),
        Ok(Ok(kind)) => (HUNG_UP, format!("something else answered ({kind})")),
        Ok(Err(e)) => (
            HUNG_UP,
            format!("took the connection, then hung up ({e:?})"),
        ),
        Err(_) => (TIMED_OUT, "took the connection and said nothing".into()),
    }
}

/// [`probe`] for the remote-pairing listener: the first message a tunnel sends
/// it (`attemptPairVerify`), which needs no pairing file.
async fn probe_pairing(ip: Ipv4Addr, port: u16, limit: Duration) -> (i32, String) {
    let stream = match dial(ip, port, limit).await {
        Ok(stream) => stream,
        Err(e) => return refusal(&e),
    };
    let mut client = RemotePairingClient::new(RpPairingSocket::new(stream), "iLoader X");
    match timeout(limit, client.attempt_pair_verify()).await {
        Ok(Ok(_)) => (ANSWERED, "the pairing service answered".into()),
        Ok(Err(e)) => (
            HUNG_UP,
            format!("took the connection, but isn't the pairing service ({e:?})"),
        ),
        Err(_) => (TIMED_OUT, "took the connection and said nothing".into()),
    }
}

/// Listeners asked for before giving up: iOS drops one after a handshake that
/// fails.
const PAIRING_LISTENERS: usize = 2;
/// How often a listener that isn't accepting yet is dialled, and the pause
/// between.
const LISTENER_DIALS: usize = 6;
const LISTENER_PAUSE: Duration = Duration::from_millis(200);

/// Opens the tunnel with an RPPairing record at `ip`, on the socket [`dial`]
/// uses for both connections. Never pairs anew: a record the iPhone doesn't
/// know fails.
async fn pairing_tunnel(
    ip: Ipv4Addr,
    port: u16,
    record: &mut RpPairingFile,
    label: &str,
) -> Result<(TunnelAdapter, RsdHandshake), IdeviceError> {
    let stream = dial(ip, port, CONNECT_LIMIT).await?;
    let mut client = RemotePairingClient::new(RpPairingSocket::new(stream), label);
    client.attempt_pair_verify().await?;
    client
        .validate_pairing(record)
        .await
        .map_err(|e| at("pair-verify", e))?;
    let mut failure = None;
    for _ in 0..PAIRING_LISTENERS {
        let port = client
            .create_tcp_listener()
            .await
            .map_err(|e| at("createListener", e))?;
        let stream = dial_listener(ip, port).await?;
        match connect_tls_psk_tunnel_native(stream, client.encryption_key()).await {
            Ok(tunnel) => {
                let (client_ip, server_ip) = (
                    parsed(&tunnel.info.client_address)?,
                    parsed(&tunnel.info.server_address)?,
                );
                let (mtu, rsd) = (tunnel.info.mtu as usize, tunnel.info.server_rsd_port);
                let mut adapter = idevice::tcp::adapter::Adapter::new(
                    Box::new(tunnel.into_inner()),
                    client_ip,
                    server_ip,
                );
                // As idevice's own tunnels cap it.
                adapter.set_mss(mtu.min(8192).saturating_sub(60));
                return services(adapter.to_async_handle(), rsd).await;
            }
            Err(e) => failure = Some(at("tunnel handshake", e)),
        }
    }
    Err(failure.unwrap_or_else(|| IdeviceError::InternalError("no listener".into())))
}

/// Dials the listener `createListener` opened, again when it isn't accepting
/// yet.
async fn dial_listener(ip: Ipv4Addr, port: u16) -> Result<TcpStream, IdeviceError> {
    let mut tries = 1;
    loop {
        match dial(ip, port, CONNECT_LIMIT).await {
            Err(e) if e.kind() == io::ErrorKind::ConnectionRefused && tries < LISTENER_DIALS => {
                tries += 1;
                tokio::time::sleep(LISTENER_PAUSE).await;
            }
            dialled => return dialled.map_err(|e| at("tunnel port", e.into())),
        }
    }
}

/// `e`, with how far it got.
fn at(stage: &str, e: IdeviceError) -> IdeviceError {
    IdeviceError::InternalError(format!("{stage}: {e:?}"))
}

fn parsed(address: &str) -> Result<IpAddr, IdeviceError> {
    address
        .parse()
        .map_err(|_| IdeviceError::InternalError(format!("not an address: {address}")))
}

/// The list of services at the far end of an open tunnel.
async fn services(
    mut adapter: TunnelAdapter,
    port: u16,
) -> Result<(TunnelAdapter, RsdHandshake), IdeviceError> {
    let stream = adapter
        .connect(port)
        .await
        .map_err(|e| IdeviceError::InternalError(e.to_string()))?;
    let handshake = RsdHandshake::new(stream).await?;
    Ok((adapter, handshake))
}

/// CoreDeviceProxy's tunnel through `provider`.
async fn lockdown_tunnel(
    provider: &dyn IdeviceProvider,
) -> Result<(TunnelAdapter, RsdHandshake), IdeviceError> {
    let proxy = CoreDeviceProxy::connect(provider).await?;
    let port = proxy.tunnel_info().server_rsd_port;
    let adapter = proxy
        .create_software_tunnel()
        .map_err(|e| IdeviceError::InternalError(e.to_string()))?
        .to_async_handle();
    services(adapter, port).await
}

/// Makes a new RPPairing record over a lockdown record's tunnel, as a
/// computer does over the cable: the iPhone trusts the tunnel already, so it
/// shows no code. Returns the record's file.
async fn remote_record(
    provider: &dyn IdeviceProvider,
    label: &str,
) -> Result<Vec<u8>, IdeviceError> {
    let (mut adapter, handshake) = lockdown_tunnel(provider).await?;
    let service = handshake
        .services
        .get("com.apple.internal.dt.coredevice.untrusted.tunnelservice")
        .ok_or(IdeviceError::ServiceNotFound)?;
    let stream = adapter
        .connect(service.port)
        .await
        .map_err(|e| IdeviceError::InternalError(e.to_string()))?;
    let mut connection = RemoteXpcClient::new(stream).await?;
    connection.do_handshake().await?;
    let _ = connection.recv_root().await?;
    let mut record = RpPairingFile::generate(label);
    let mut client = RemotePairingClient::new(connection, label);
    // The code a device that asks for none expects.
    client
        .connect(&mut record, async || "000000".to_string())
        .await?;
    Ok(record.to_bytes())
}

/// Why the connection didn't open.
fn refusal(e: &io::Error) -> (i32, String) {
    match e.kind() {
        io::ErrorKind::ConnectionRefused => (REFUSED, "refused the connection".into()),
        io::ErrorKind::TimedOut => (TIMED_OUT, "didn't answer".into()),
        io::ErrorKind::PermissionDenied => (BLOCKED, format!("iOS blocked the connection ({e})")),
        _ => (FAILED, format!("the connection failed ({e})")),
    }
}

/// `text` as an IPv4 address an iPhone could hold on a network.
unsafe fn address(text: *const c_char) -> Option<Ipv4Addr> {
    req_str(text)?
        .trim()
        .parse::<Ipv4Addr>()
        .ok()
        .filter(|ip| !ip.is_unspecified() && !ip.is_broadcast() && !ip.is_multicast())
}

/// `si_direct_probe`. Never panics across the boundary.
///
/// # Safety
/// `ip` must be null or a valid C string, and `out_summary` null or writable;
/// `*out_summary` is freed with `si_string_free`.
pub unsafe fn probe_ffi(ip: *const c_char, wait_ms: i32, out_summary: *mut *mut c_char) -> i32 {
    probed_ffi(ip, wait_ms, out_summary, |ip, limit| {
        probe(ip, LOCKDOWN_PORT, limit)
    })
}

/// `si_direct_probe_pairing`: [`probe_ffi`] for the remote-pairing listener on
/// `port`.
///
/// # Safety
/// As [`probe_ffi`].
pub unsafe fn probe_pairing_ffi(
    ip: *const c_char,
    port: u16,
    wait_ms: i32,
    out_summary: *mut *mut c_char,
) -> i32 {
    probed_ffi(ip, wait_ms, out_summary, |ip, limit| {
        probe_pairing(ip, port, limit)
    })
}

unsafe fn probed_ffi<F: Future<Output = (i32, String)>>(
    ip: *const c_char,
    wait_ms: i32,
    out_summary: *mut *mut c_char,
    look: impl FnOnce(Ipv4Addr, Duration) -> F,
) -> i32 {
    let (code, summary) = match address(ip) {
        None => (INVALID, "not an IPv4 address".to_string()),
        Some(ip) => {
            let limit = Duration::from_millis(wait_ms.max(1) as u64);
            catch_unwind(AssertUnwindSafe(|| {
                match tokio::runtime::Builder::new_current_thread()
                    .enable_all()
                    .build()
                {
                    Ok(rt) => rt.block_on(look(ip, limit)),
                    Err(e) => (FAILED, format!("no runtime to connect with ({e})")),
                }
            }))
            .unwrap_or_else(|_| (FAILED, "stopped on an internal error".into()))
        }
    };
    if !out_summary.is_null() {
        *out_summary = cstr(summary);
    }
    code
}

/// `si_direct_provider_new`: a provider for idevice's FFI that reaches this
/// iPhone at `ip`, one of its own addresses. 0 on success, when it takes
/// `pairing_file` over; otherwise -1, and `pairing_file` stays the caller's.
///
/// # Safety
/// `ip` and `label` must be null or valid C strings, `pairing_file` null or
/// from `idevice_pairing_file_read`, and `out_provider` null or writable.
/// `*out_provider` is freed with `idevice_provider_free`.
pub unsafe fn provider_ffi(
    ip: *const c_char,
    pairing_file: *mut IdevicePairingFile,
    label: *const c_char,
    out_provider: *mut *mut IdeviceProviderHandle,
) -> i32 {
    let (Some(ip), Some(label)) = (address(ip), req_str(label)) else {
        return INVALID;
    };
    if pairing_file.is_null() || out_provider.is_null() {
        return INVALID;
    }
    let provider = DirectProvider {
        ip,
        pairing_file: Box::from_raw(pairing_file).0,
        label,
    };
    *out_provider = Box::into_raw(Box::new(IdeviceProviderHandle(Box::new(provider))));
    0
}

/// Runs `work` on idevice's own runtime, which the handles it makes go on
/// using, for at most `limit_ms`. 0 with `keep` called on what it made, or -1
/// with the reason in `*out_error`, worded as idevice's FFI words it. Never
/// panics across the boundary.
unsafe fn limited<T: 'static>(
    limit_ms: i32,
    out_error: *mut *mut c_char,
    work: impl Future<Output = Result<T, IdeviceError>>,
    keep: impl FnOnce(T),
) -> i32 {
    let limit = Duration::from_millis(limit_ms.max(1) as u64);
    let made = catch_unwind(AssertUnwindSafe(|| {
        idevice_ffi::run_sync_local(async move {
            match timeout(limit, work).await {
                Ok(Ok(made)) => Ok(made),
                Ok(Err(e)) => Err(format!("{e:?}")),
                Err(_) => Err(format!("no answer within {} s", limit.as_secs_f32())),
            }
        })
    }))
    .unwrap_or_else(|_| Err("stopped on an internal error".into()));
    match made {
        Ok(made) => {
            keep(made);
            0
        }
        Err(message) => {
            if !out_error.is_null() {
                *out_error = cstr(message);
            }
            INVALID
        }
    }
}

/// `si_direct_heartbeat_connect`: idevice's `heartbeat_connect`, for at most
/// `limit_ms`.
///
/// # Safety
/// `provider` must be null or from `provider_ffi`, and `out_client` and
/// `out_error` null or writable.
pub unsafe fn heartbeat_ffi(
    provider: *mut IdeviceProviderHandle,
    limit_ms: i32,
    out_client: *mut *mut HeartbeatClientHandle,
    out_error: *mut *mut c_char,
) -> i32 {
    if provider.is_null() || out_client.is_null() {
        return INVALID;
    }
    let provider: &dyn IdeviceProvider = &*(*provider).0;
    limited(
        limit_ms,
        out_error,
        HeartbeatClient::connect(provider),
        |client| *out_client = Box::into_raw(Box::new(HeartbeatClientHandle(client))),
    )
}

/// `si_direct_tunnel_new`: idevice's `tunnel_create_usb`, for at most
/// `limit_ms`.
///
/// # Safety
/// `provider` must be null or from `provider_ffi`, and the rest null or
/// writable.
pub unsafe fn tunnel_ffi(
    provider: *mut IdeviceProviderHandle,
    limit_ms: i32,
    out_adapter: *mut *mut AdapterHandle,
    out_handshake: *mut *mut RsdHandshakeHandle,
    out_error: *mut *mut c_char,
) -> i32 {
    if provider.is_null() || out_adapter.is_null() || out_handshake.is_null() {
        return INVALID;
    }
    let provider: &dyn IdeviceProvider = &*(*provider).0;
    limited(
        limit_ms,
        out_error,
        lockdown_tunnel(provider),
        |(adapter, handshake)| {
            *out_adapter = Box::into_raw(Box::new(AdapterHandle(adapter)));
            *out_handshake = Box::into_raw(Box::new(RsdHandshakeHandle(handshake)));
        },
    )
}

/// `si_direct_pairing_tunnel_new`: [`tunnel_ffi`] with an RPPairing record,
/// through the remote-pairing listener on `port`. `record` stays the caller's.
///
/// # Safety
/// `ip` and `label` must be null or valid C strings, `record` null or from
/// `rp_pairing_file_read`, and the rest null or writable.
#[allow(clippy::too_many_arguments)]
pub unsafe fn pairing_tunnel_ffi(
    ip: *const c_char,
    port: u16,
    record: *mut RpPairingFileHandle,
    label: *const c_char,
    limit_ms: i32,
    out_adapter: *mut *mut AdapterHandle,
    out_handshake: *mut *mut RsdHandshakeHandle,
    out_error: *mut *mut c_char,
) -> i32 {
    let (Some(ip), Some(label)) = (address(ip), req_str(label)) else {
        return INVALID;
    };
    if record.is_null() || out_adapter.is_null() || out_handshake.is_null() {
        return INVALID;
    }
    let record = &mut (*record).0;
    limited(
        limit_ms,
        out_error,
        async move { pairing_tunnel(ip, port, record, &label).await },
        |(adapter, handshake)| {
            *out_adapter = Box::into_raw(Box::new(AdapterHandle(adapter)));
            *out_handshake = Box::into_raw(Box::new(RsdHandshakeHandle(handshake)));
        },
    )
}

/// `si_direct_remote_record`: [`remote_record`], as the text of its plist.
///
/// # Safety
/// `provider` must be null or from `provider_ffi`, `label` null or a valid C
/// string, and the rest null or writable.
pub unsafe fn remote_record_ffi(
    provider: *mut IdeviceProviderHandle,
    label: *const c_char,
    limit_ms: i32,
    out_record: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    let Some(label) = req_str(label) else {
        return INVALID;
    };
    if provider.is_null() || out_record.is_null() {
        return INVALID;
    }
    let provider: &dyn IdeviceProvider = &*(*provider).0;
    let work = async move {
        String::from_utf8(remote_record(provider, &label).await?)
            .map_err(|_| IdeviceError::InternalError("the record isn't text".into()))
    };
    limited(limit_ms, out_error, work, |record| {
        *out_record = cstr(record)
    })
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::ffi::CString;
    use std::ptr::null_mut;
    use std::sync::Arc;

    use rustls::client::danger::HandshakeSignatureValid;
    use rustls::pki_types::{pem::PemObject, CertificateDer, PrivateKeyDer, UnixTime};
    use tokio::io::{AsyncReadExt, AsyncWriteExt};
    use tokio::net::TcpListener;

    const LIMIT: Duration = Duration::from_millis(400);
    const HERE: Ipv4Addr = Ipv4Addr::LOCALHOST;

    /// A stand-in on an IPv4 listener, as lockdownd's is: reads one framed
    /// plist, checks it asks for the type, then sends `answer` framed, or
    /// hangs up without one.
    async fn stand_in(answer: Option<&'static str>) -> u16 {
        let listener = TcpListener::bind((HERE, 0)).await.unwrap();
        let port = listener.local_addr().unwrap().port();
        tokio::spawn(async move {
            // Every connection, so the provider can come back.
            while let Ok((mut stream, _)) = listener.accept().await {
                let length = stream.read_u32().await.unwrap() as usize;
                let mut request = vec![0; length];
                stream.read_exact(&mut request).await.unwrap();
                assert!(String::from_utf8_lossy(&request).contains("QueryType"));
                let Some(kind) = answer else { continue };
                let body = format!(
                    "<?xml version=\"1.0\" encoding=\"UTF-8\"?><plist version=\"1.0\"><dict>\
                     <key>Request</key><string>QueryType</string>\
                     <key>Type</key><string>{kind}</string></dict></plist>"
                );
                stream.write_u32(body.len() as u32).await.unwrap();
                stream.write_all(body.as_bytes()).await.unwrap();
            }
        });
        port
    }

    /// The address goes out IPv4-mapped, which is what has the kernel treat
    /// the IPv6 socket's connection as an IPv4 one.
    #[test]
    fn dials_the_mapped_address() {
        assert_eq!(
            mapped(Ipv4Addr::new(192, 168, 1, 20), LOCKDOWN_PORT).to_string(),
            "[::ffff:192.168.1.20]:62078"
        );
    }

    #[tokio::test]
    async fn lockdownd_answers() {
        let port = stand_in(Some(LOCKDOWN_TYPE)).await;
        assert_eq!(probe(HERE, port, LIMIT).await.0, ANSWERED);
    }

    /// The case the app is in: the address is the machine's own on its
    /// network, not 127.0.0.1. On a Mac the socket is bound to `lo0`, as on
    /// the iPhone.
    #[tokio::test]
    async fn reaches_the_machines_own_network_address() {
        let route = std::net::UdpSocket::bind((Ipv4Addr::UNSPECIFIED, 0)).unwrap();
        // Sends nothing: it only picks the address the route goes out from.
        let own = match route.connect("203.0.113.1:9").and_then(|()| route.local_addr()) {
            Ok(SocketAddr::V4(own)) => *own.ip(),
            other => {
                eprintln!("this machine is on no network ({other:?}): nothing to dial");
                return;
            }
        };
        let listener = TcpListener::bind((own, 0)).await.unwrap();
        let port = listener.local_addr().unwrap().port();
        let (dialled, taken) = tokio::join!(dial(own, port, LIMIT), listener.accept());
        assert!(dialled.is_ok(), "{own}: {dialled:?}");
        assert!(taken.is_ok());
    }

    #[tokio::test]
    async fn something_else_answers() {
        let port = stand_in(Some("com.example.other")).await;
        let (code, said) = probe(HERE, port, LIMIT).await;
        assert_eq!(code, HUNG_UP);
        assert!(said.contains("com.example.other"), "{said}");
    }

    /// As iOS 26.4's lockdownd does to a connection through a loopback VPN.
    #[tokio::test]
    async fn hung_up_on_the_first_request() {
        let port = stand_in(None).await;
        assert_eq!(probe(HERE, port, LIMIT).await.0, HUNG_UP);
    }

    #[tokio::test]
    async fn a_closed_port_refuses() {
        let listener = TcpListener::bind((HERE, 0)).await.unwrap();
        let port = listener.local_addr().unwrap().port();
        drop(listener);
        assert_eq!(probe(HERE, port, LIMIT).await.0, REFUSED);
    }

    #[tokio::test]
    async fn a_silent_port_times_out() {
        let listener = TcpListener::bind((HERE, 0)).await.unwrap();
        let port = listener.local_addr().unwrap().port();
        assert_eq!(probe(HERE, port, LIMIT).await.0, TIMED_OUT);
    }

    #[test]
    fn failures_are_told_apart() {
        let code = |kind: io::ErrorKind| refusal(&io::Error::from(kind)).0;
        assert_eq!(code(io::ErrorKind::PermissionDenied), BLOCKED);
        assert_eq!(code(io::ErrorKind::ConnectionRefused), REFUSED);
        assert_eq!(code(io::ErrorKind::TimedOut), TIMED_OUT);
        assert_eq!(code(io::ErrorKind::AddrNotAvailable), FAILED);
    }

    #[test]
    fn the_probe_wants_an_address() {
        for bad in ["", "iphone.local", "::1", "10.7.0.1/32", "0.0.0.0", "224.0.0.251"] {
            let ip = CString::new(bad).unwrap();
            let mut summary = null_mut();
            unsafe {
                assert_eq!(probe_ffi(ip.as_ptr(), 100, &mut summary), INVALID, "{bad}");
                crate::ffi_util::string_free(summary);
            }
        }
        unsafe { assert_eq!(probe_ffi(std::ptr::null(), 100, null_mut()), INVALID) };
    }

    /// A pair record as a computer writes one, with throwaway keys.
    fn record() -> PairingFile {
        let der = |bytes: &[u8]| bytes.to_vec();
        PairingFile {
            device_certificate: der(b"device").into(),
            host_private_key: der(b"host key"),
            host_certificate: der(b"host").into(),
            root_private_key: der(b"root key"),
            root_certificate: der(b"root").into(),
            system_buid: "BUID".into(),
            host_id: "HOST".into(),
            escrow_bag: None,
            wifi_mac_address: "00:00:00:00:00:00".into(),
            udid: None,
        }
    }

    /// idevice reaches a service through the provider, and gets the record.
    #[tokio::test]
    async fn the_provider_connects() {
        let port = stand_in(Some(LOCKDOWN_TYPE)).await;
        let provider = DirectProvider {
            ip: HERE,
            pairing_file: record(),
            label: "test".into(),
        };
        let mut device = provider.connect(port).await.unwrap();
        assert_eq!(device.get_type().await.unwrap(), LOCKDOWN_TYPE);
        assert_eq!(provider.get_pairing_file().await.unwrap().host_id, "HOST");
        assert_eq!(provider.label(), "test");
    }

    /// The pairing file changes hands only when a provider is made.
    #[test]
    fn a_provider_takes_the_record_only_on_success() {
        let good = CString::new("192.168.1.20").unwrap();
        let bad = CString::new("nowhere").unwrap();
        let file = Box::into_raw(Box::new(IdevicePairingFile(record())));
        let mut provider = null_mut();
        unsafe {
            assert_eq!(
                provider_ffi(bad.as_ptr(), file, good.as_ptr(), &mut provider),
                INVALID
            );
            assert!(provider.is_null());
            // Still the test's: it can be handed over now.
            assert_eq!(
                provider_ffi(good.as_ptr(), file, good.as_ptr(), &mut provider),
                0
            );
            assert!(!provider.is_null());
            idevice_ffi::provider::idevice_provider_free(provider);
        }
    }

    /// A provider no lockdownd answers says why, and leaves nothing behind.
    #[test]
    fn a_tunnel_that_cannot_open_says_why() {
        let provider = DirectProvider {
            // TEST-NET-1: held by no machine.
            ip: Ipv4Addr::new(192, 0, 2, 1),
            pairing_file: record(),
            label: "test".into(),
        };
        let mut handle = IdeviceProviderHandle(Box::new(provider));
        let (mut adapter, mut handshake, mut client) = (null_mut(), null_mut(), null_mut());
        let (mut why, mut why_heartbeat) = (null_mut(), null_mut());
        unsafe {
            assert_eq!(
                tunnel_ffi(&mut handle, 300, &mut adapter, &mut handshake, &mut why),
                INVALID
            );
            assert_eq!(
                heartbeat_ffi(&mut handle, 300, &mut client, &mut why_heartbeat),
                INVALID
            );
            assert!(adapter.is_null() && handshake.is_null() && client.is_null());
            for why in [why, why_heartbeat] {
                assert!(!std::ffi::CStr::from_ptr(why).to_bytes().is_empty());
                crate::ffi_util::string_free(why);
            }
        }
    }

    /// lockdownd that takes the connection and goes quiet doesn't hold the
    /// app: the limit ends it.
    #[test]
    fn the_limit_ends_a_quiet_connection() {
        let mut why = null_mut();
        let started = std::time::Instant::now();
        unsafe {
            let code = limited(
                200,
                &mut why,
                std::future::pending::<Result<(), IdeviceError>>(),
                |()| unreachable!(),
            );
            assert_eq!(code, INVALID);
            let said = std::ffi::CStr::from_ptr(why).to_string_lossy().into_owned();
            assert_eq!(said, "no answer within 0.2 s");
            crate::ffi_util::string_free(why);
        }
        assert!(started.elapsed() < Duration::from_secs(5));
    }

    /// Takes every connection, reads what comes first, and answers `reply`.
    async fn answering(reply: Vec<u8>) -> u16 {
        let listener = TcpListener::bind((HERE, 0)).await.unwrap();
        let port = listener.local_addr().unwrap().port();
        tokio::spawn(async move {
            while let Ok((mut stream, _)) = listener.accept().await {
                let _ = stream.read(&mut [0; 512]).await;
                let _ = stream.write_all(&reply).await;
            }
        });
        port
    }

    /// The pairing service's answer to `attemptPairVerify`, framed.
    fn pairing_reply() -> Vec<u8> {
        let body = r#"{"message":{"plain":{"_0":{"response":{"_1":{"handshake":{"_0":
            {"wireProtocolVersion":26}}}}}}},"originatedBy":"device","sequenceNumber":0}"#;
        let mut frame = b"RPPairing".to_vec();
        frame.extend_from_slice(&(body.len() as u16).to_be_bytes());
        frame.extend_from_slice(body.as_bytes());
        frame
    }

    #[tokio::test]
    async fn only_the_pairing_service_answers_its_probe() {
        let service = answering(pairing_reply()).await;
        assert_eq!(probe_pairing(HERE, service, LIMIT).await.0, ANSWERED);
        let other = answering(b"HTTP/1.1 400 Bad Request\r\n\r\n".to_vec()).await;
        assert_eq!(probe_pairing(HERE, other, LIMIT).await.0, HUNG_UP);
        let closed = {
            let gone = TcpListener::bind((HERE, 0)).await.unwrap();
            gone.local_addr().unwrap().port()
        };
        assert_eq!(probe_pairing(HERE, closed, LIMIT).await.0, REFUSED);
    }

    /// A service that hangs up instead of verifying the record fails there,
    /// and no new pairing is tried.
    #[tokio::test]
    async fn a_record_that_is_not_verified_says_so() {
        let port = answering(pairing_reply()).await;
        let mut record = RpPairingFile::generate("test");
        let before = record.to_bytes();
        let failed = pairing_tunnel(HERE, port, &mut record, "test").await;
        let said = format!("{:?}", failed.err().unwrap());
        assert!(said.contains("pair-verify"), "{said}");
        assert_eq!(record.to_bytes(), before);
    }

    #[test]
    fn the_pairing_calls_check_their_arguments() {
        let (mut adapter, mut handshake) = (null_mut(), null_mut());
        let (mut why, mut text) = (null_mut(), null_mut());
        let good = CString::new("192.0.2.1").unwrap();
        let mut record = RpPairingFileHandle(RpPairingFile::generate("test"));
        unsafe {
            for (ip, file) in [
                (std::ptr::null(), &mut record as *mut _),
                (good.as_ptr(), null_mut()),
            ] {
                assert_eq!(
                    pairing_tunnel_ffi(
                        ip,
                        49152,
                        file,
                        good.as_ptr(),
                        50,
                        &mut adapter,
                        &mut handshake,
                        &mut why
                    ),
                    INVALID
                );
            }
            assert_eq!(
                remote_record_ffi(null_mut(), good.as_ptr(), 50, &mut text, &mut why),
                INVALID
            );
            assert_eq!(probe_pairing_ffi(std::ptr::null(), 1, 50, null_mut()), INVALID);
        }
        assert!(adapter.is_null() && handshake.is_null() && text.is_null() && why.is_null());
    }

    // The whole lockdown way: a session, CoreDeviceProxy and its tunnel.

    const HOST_KEY: &[u8] = include_bytes!("../testdata/direct/host.key");
    const HOST_CERT: &[u8] = include_bytes!("../testdata/direct/host.pem");
    const DEVICE_KEY: &[u8] = include_bytes!("../testdata/direct/device.key");
    const DEVICE_CERT: &[u8] = include_bytes!("../testdata/direct/device.pem");

    /// A lockdown pairing file as a computer saves it, read as the app does.
    fn saved_record() -> PairingFile {
        let mut record = plist::Dictionary::new();
        for (key, pem) in [
            ("DeviceCertificate", DEVICE_CERT),
            ("HostCertificate", HOST_CERT),
            ("HostPrivateKey", HOST_KEY),
            ("RootCertificate", HOST_CERT),
            ("RootPrivateKey", HOST_KEY),
        ] {
            record.insert(key.into(), plist::Value::Data(pem.to_vec()));
        }
        for (key, text) in [
            ("HostID", "HOST"),
            ("SystemBUID", "BUID"),
            ("WiFiMACAddress", "00:00:00:00:00:00"),
        ] {
            record.insert(key.into(), text.into());
        }
        let mut file = Vec::new();
        plist::to_writer_xml(&mut file, &record).unwrap();
        PairingFile::from_bytes(&file).unwrap()
    }

    /// Takes only the host certificate of [`saved_record`], as lockdownd does.
    #[derive(Debug)]
    struct OnlyTheHost(rustls::crypto::CryptoProvider);

    impl rustls::server::danger::ClientCertVerifier for OnlyTheHost {
        fn root_hint_subjects(&self) -> &[rustls::DistinguishedName] {
            &[]
        }

        fn verify_client_cert(
            &self,
            cert: &CertificateDer<'_>,
            _: &[CertificateDer<'_>],
            _: UnixTime,
        ) -> Result<rustls::server::danger::ClientCertVerified, rustls::Error> {
            if *cert == CertificateDer::from_pem_slice(HOST_CERT).unwrap() {
                Ok(rustls::server::danger::ClientCertVerified::assertion())
            } else {
                Err(rustls::Error::General("another host".into()))
            }
        }

        fn verify_tls12_signature(
            &self,
            message: &[u8],
            cert: &CertificateDer<'_>,
            dss: &rustls::DigitallySignedStruct,
        ) -> Result<HandshakeSignatureValid, rustls::Error> {
            let algorithms = &self.0.signature_verification_algorithms;
            rustls::crypto::verify_tls12_signature(message, cert, dss, algorithms)
        }

        fn verify_tls13_signature(
            &self,
            message: &[u8],
            cert: &CertificateDer<'_>,
            dss: &rustls::DigitallySignedStruct,
        ) -> Result<HandshakeSignatureValid, rustls::Error> {
            let algorithms = &self.0.signature_verification_algorithms;
            rustls::crypto::verify_tls13_signature(message, cert, dss, algorithms)
        }

        fn supported_verify_schemes(&self) -> Vec<rustls::SignatureScheme> {
            self.0
                .signature_verification_algorithms
                .supported_schemes()
        }
    }

    /// The iPhone's end of TLS.
    fn device_tls() -> tokio_rustls::TlsAcceptor {
        let crypto = rustls::crypto::aws_lc_rs::default_provider();
        let config = rustls::ServerConfig::builder_with_provider(Arc::new(crypto.clone()))
            .with_safe_default_protocol_versions()
            .unwrap()
            .with_client_cert_verifier(Arc::new(OnlyTheHost(crypto)))
            .with_single_cert(
                vec![CertificateDer::from_pem_slice(DEVICE_CERT).unwrap()],
                PrivateKeyDer::from_pem_slice(DEVICE_KEY).unwrap(),
            )
            .unwrap();
        Arc::new(config).into()
    }

    /// Reads one request, checks which it is, and answers with `answer`'s keys.
    async fn serve<S: AsyncReadExt + AsyncWriteExt + Unpin>(
        stream: &mut S,
        request: &str,
        answer: &[(&str, plist::Value)],
    ) -> plist::Dictionary {
        let mut asked = vec![0; stream.read_u32().await.unwrap() as usize];
        stream.read_exact(&mut asked).await.unwrap();
        let asked: plist::Dictionary = plist::from_bytes(&asked).unwrap();
        assert_eq!(asked["Request"].as_string(), Some(request));
        let mut reply = plist::Dictionary::new();
        reply.insert("Request".into(), request.into());
        for (key, value) in answer {
            reply.insert((*key).into(), value.clone());
        }
        let mut body = Vec::new();
        plist::to_writer_xml(&mut body, &reply).unwrap();
        stream.write_u32(body.len() as u32).await.unwrap();
        stream.write_all(&body).await.unwrap();
        stream.flush().await.unwrap();
        asked
    }

    /// lockdownd's side of a CoreDeviceProxy tunnel, up to the tunnel's own
    /// handshake; it then keeps the connection until the other end closes it.
    async fn device(lockdownd: TcpListener) {
        let (mut stream, _) = lockdownd.accept().await.unwrap();
        serve(&mut stream, "GetValue", &[("Value", "27.0.1".into())]).await;
        let session = serve(
            &mut stream,
            "StartSession",
            &[("EnableSessionSSL", true.into()), ("SessionID", "S".into())],
        )
        .await;
        assert_eq!(session["HostID"].as_string(), Some("HOST"));
        assert_eq!(session["SystemBUID"].as_string(), Some("BUID"));

        let mut stream = device_tls().accept(stream).await.unwrap();
        serve(&mut stream, "GetValue", &[("Value", "UDID".into())]).await;
        let service = TcpListener::bind((HERE, 0)).await.unwrap();
        let port = service.local_addr().unwrap().port();
        let asked = serve(
            &mut stream,
            "StartService",
            &[
                ("Port", plist::Value::Integer(port.into())),
                ("EnableServiceSSL", true.into()),
            ],
        )
        .await;
        assert_eq!(
            asked["Service"].as_string(),
            Some("com.apple.internal.devicecompute.CoreDeviceProxy")
        );

        let (proxy, _) = service.accept().await.unwrap();
        let mut proxy = device_tls().accept(proxy).await.unwrap();
        let mut magic = [0; 8];
        proxy.read_exact(&mut magic).await.unwrap();
        assert_eq!(&magic, b"CDTunnel");
        let mut request = vec![0; proxy.read_u16().await.unwrap() as usize];
        proxy.read_exact(&mut request).await.unwrap();
        let request: serde_json::Value = serde_json::from_slice(&request).unwrap();
        assert_eq!(request["type"], "clientHandshakeRequest");
        let reply = serde_json::json!({
            "type": "serverHandshakeResponse",
            "clientParameters": { "address": "fd00::2", "mtu": 16000, "netmask": "ffff:ffff:ffff:ffff::" },
            "serverAddress": "fd00::1",
            "serverRSDPort": 50000,
        })
        .to_string();
        proxy.write_all(b"CDTunnel").await.unwrap();
        proxy.write_u16(reply.len() as u16).await.unwrap();
        proxy.write_all(reply.as_bytes()).await.unwrap();
        proxy.flush().await.unwrap();
        let _ = proxy.read(&mut [0; 1]).await;
    }

    /// [`DirectProvider`], with the stand-in's port for lockdownd's.
    #[derive(Debug)]
    struct Elsewhere(DirectProvider, u16);

    impl IdeviceProvider for Elsewhere {
        fn connect(
            &self,
            port: u16,
        ) -> Pin<Box<dyn Future<Output = Result<Idevice, IdeviceError>> + Send>> {
            self.0
                .connect(if port == LOCKDOWN_PORT { self.1 } else { port })
        }

        fn label(&self) -> &str {
            self.0.label()
        }

        fn get_pairing_file(
            &self,
        ) -> Pin<Box<dyn Future<Output = Result<PairingFile, IdeviceError>> + Send>> {
            self.0.get_pairing_file()
        }
    }

    /// With a computer's record, the direct sockets carry everything up to the
    /// tunnel: lockdownd's session over TLS, and CoreDeviceProxy's own
    /// connection.
    #[tokio::test]
    async fn a_lockdown_record_opens_the_tunnel() {
        let lockdownd = TcpListener::bind((HERE, 0)).await.unwrap();
        let port = lockdownd.local_addr().unwrap().port();
        let device = tokio::spawn(device(lockdownd));
        let provider = Elsewhere(
            DirectProvider {
                ip: HERE,
                pairing_file: saved_record(),
                label: "test".into(),
            },
            port,
        );
        let proxy = timeout(Duration::from_secs(20), CoreDeviceProxy::connect(&provider))
            .await
            .expect("in time")
            .expect("a tunnel");
        assert_eq!(proxy.tunnel_info().client_address, "fd00::2");
        assert_eq!(proxy.tunnel_info().server_address, "fd00::1");
        assert_eq!(proxy.tunnel_info().server_rsd_port, 50000);
        drop(proxy);
        device.await.expect("the stand-in's checks");
    }
}
