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
//! `NetworkStatus.directCandidates` picks them.
//!
//! What runs on top is the classic route: a lockdown pair record opens a
//! session, CoreDeviceProxy opens the tunnel, and every service goes through
//! it. [`tunnel_ffi`] and [`heartbeat_ffi`] do what idevice's own
//! `tunnel_create_usb` and `heartbeat_connect` do, with a time limit those
//! don't have, and hand back the same handles, so nothing above changes.
//!
//! The technique is the one SideKite 2.3.1 ships, learned from how it behaves;
//! the code here is iLoader X's own.

use std::ffi::{c_char, c_void};
use std::future::Future;
use std::io;
use std::net::{Ipv4Addr, SocketAddr, SocketAddrV6};
use std::panic::{catch_unwind, AssertUnwindSafe};
use std::pin::Pin;
use std::time::Duration;

use idevice::core_device_proxy::CoreDeviceProxy;
use idevice::heartbeat::HeartbeatClient;
use idevice::pairing_file::PairingFile;
use idevice::provider::IdeviceProvider;
use idevice::rsd::RsdHandshake;
use idevice::{Idevice, IdeviceError, IdeviceService};
use idevice_ffi::core_device_proxy::AdapterHandle;
use idevice_ffi::heartbeat::HeartbeatClientHandle;
use idevice_ffi::provider::IdeviceProviderHandle;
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
async fn dial(ip: Ipv4Addr, port: u16, limit: Duration) -> io::Result<TcpStream> {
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
    let (code, summary) = match address(ip) {
        None => (INVALID, "not an IPv4 address".to_string()),
        Some(ip) => {
            let limit = Duration::from_millis(wait_ms.max(1) as u64);
            catch_unwind(AssertUnwindSafe(|| {
                match tokio::runtime::Builder::new_current_thread()
                    .enable_all()
                    .build()
                {
                    Ok(rt) => rt.block_on(probe(ip, LOCKDOWN_PORT, limit)),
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
    let internal = |e: String| IdeviceError::InternalError(e);
    let work = async move {
        let proxy = CoreDeviceProxy::connect(provider).await?;
        let port = proxy.tunnel_info().server_rsd_port;
        let mut adapter = proxy
            .create_software_tunnel()
            .map_err(|e| internal(e.to_string()))?
            .to_async_handle();
        let stream = adapter
            .connect(port)
            .await
            .map_err(|e| internal(e.to_string()))?;
        let handshake = RsdHandshake::new(stream).await?;
        Ok((adapter, handshake))
    };
    limited(limit_ms, out_error, work, |(adapter, handshake)| {
        *out_adapter = Box::into_raw(Box::new(AdapterHandle(adapter)));
        *out_handshake = Box::into_raw(Box::new(RsdHandshakeHandle(handshake)));
    })
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::ffi::CString;
    use std::ptr::null_mut;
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
}
