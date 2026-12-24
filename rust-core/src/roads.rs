//! Direct Connection's other roads to the remote-pairing listener.
//!
//! On an iPhone (2026-12-24) the listener takes a connection from Direct
//! Connection's socket (see `direct`) and resets it on the first message, on
//! Wi-Fi's address and on Personal Hotspot's alike. It did the same in October
//! to one that reached it on the loopback tunnel's own address, while one from
//! the tunnel's far end is answered. So it seems to turn away a peer that has
//! the address it was reached at. A [`Road`] differs in that: the address it
//! goes to (IPv4 or IPv6), the one it comes from, and the interface it's bound
//! to. [`find`] tries them all, and the first that is answered is what the
//! tunnel is dialled by.
//!
//! A road is written with interface names, not addresses, so it can be kept
//! for later and logged as it is: `host/4 from pdp_ip0/4 via lo0`.

use std::ffi::CStr;
use std::fmt;
use std::io;
use std::net::{IpAddr, Ipv4Addr, Ipv6Addr, SocketAddr, SocketAddrV6};
use std::time::Duration;

use tokio::net::TcpStream;
use tokio::task::JoinSet;

use crate::direct;

/// Which of an interface's addresses: its IPv4 one, or its IPv6 one of the
/// link or of the network.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Kind {
    V4,
    V6Link,
    V6,
}

/// An address by where it is. No name is the interface that holds the address
/// Direct Connection goes to.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Place {
    pub interface: Option<String>,
    pub kind: Kind,
}

/// The interface a socket is bound to.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Via {
    Loopback,
    Host,
    Any,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Road {
    pub to: Place,
    /// The address it comes from; the system's choice when `None`.
    pub from: Option<Place>,
    pub via: Via,
}

impl fmt::Display for Place {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        let kind = match self.kind {
            Kind::V4 => "4",
            Kind::V6Link => "6link",
            Kind::V6 => "6",
        };
        write!(f, "{}/{kind}", self.interface.as_deref().unwrap_or("host"))
    }
}

impl fmt::Display for Road {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "{}", self.to)?;
        if let Some(from) = &self.from {
            write!(f, " from {from}")?;
        }
        f.write_str(match self.via {
            Via::Loopback => " via lo0",
            Via::Host => " via host",
            Via::Any => " via any",
        })
    }
}

impl Place {
    fn parse(text: &str) -> Option<Self> {
        let (name, kind) = text.split_once('/')?;
        Some(Self {
            interface: (name != "host").then(|| name.to_string()),
            kind: match kind {
                "4" => Kind::V4,
                "6link" => Kind::V6Link,
                "6" => Kind::V6,
                _ => return None,
            },
        })
    }
}

impl Road {
    /// The one everything else goes by.
    pub fn usual() -> Self {
        Self {
            to: Place {
                interface: None,
                kind: Kind::V4,
            },
            from: None,
            via: Via::Loopback,
        }
    }

    /// Reads what `Display` wrote.
    pub fn parse(text: &str) -> Option<Self> {
        let (rest, via) = text.split_once(" via ")?;
        let (to, from) = match rest.split_once(" from ") {
            Some((to, from)) => (to, Some(Place::parse(from)?)),
            None => (rest, None),
        };
        Some(Self {
            to: Place::parse(to)?,
            from,
            via: match via {
                "lo0" => Via::Loopback,
                "host" => Via::Host,
                "any" => Via::Any,
                _ => return None,
            },
        })
    }
}

/// One address of one of this iPhone's interfaces.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Own {
    pub interface: String,
    pub index: u32,
    pub ip: IpAddr,
}

impl Own {
    fn kind(&self) -> Kind {
        match self.ip {
            IpAddr::V4(_) => Kind::V4,
            IpAddr::V6(ip) if ip.segments()[0] & 0xffc0 == 0xfe80 => Kind::V6Link,
            IpAddr::V6(_) => Kind::V6,
        }
    }
}

/// Every address this machine's interfaces hold now.
pub fn own() -> Vec<Own> {
    let mut found = Vec::new();
    let mut list: *mut libc::ifaddrs = std::ptr::null_mut();
    // SAFETY: getifaddrs fills `list` on success, which is walked once and
    // freed; each address is read as the type its family says it is.
    unsafe {
        if libc::getifaddrs(&mut list) != 0 {
            return found;
        }
        let mut next = list;
        while let Some(entry) = next.as_ref() {
            next = entry.ifa_next;
            if entry.ifa_addr.is_null() || entry.ifa_flags & libc::IFF_UP as libc::c_uint == 0 {
                continue;
            }
            let ip = match i32::from((*entry.ifa_addr).sa_family) {
                libc::AF_INET => {
                    let address = &*entry.ifa_addr.cast::<libc::sockaddr_in>();
                    IpAddr::V4(Ipv4Addr::from(u32::from_be(address.sin_addr.s_addr)))
                }
                libc::AF_INET6 => {
                    let address = &*entry.ifa_addr.cast::<libc::sockaddr_in6>();
                    let mut bytes = address.sin6_addr.s6_addr;
                    // Apple's systems can leave the scope inside a link's.
                    if bytes[0] == 0xfe && bytes[1] & 0xc0 == 0x80 {
                        bytes[2] = 0;
                        bytes[3] = 0;
                    }
                    IpAddr::V6(Ipv6Addr::from(bytes))
                }
                _ => continue,
            };
            found.push(Own {
                interface: CStr::from_ptr(entry.ifa_name)
                    .to_string_lossy()
                    .into_owned(),
                index: libc::if_nametoindex(entry.ifa_name),
                ip,
            });
        }
        libc::freeifaddrs(list);
    }
    found
}

/// The address at `place`, when `host` is where Direct Connection goes.
fn at<'a>(place: &Place, host: Ipv4Addr, own: &'a [Own]) -> Option<&'a Own> {
    let holder = own.iter().find(|o| o.ip == IpAddr::V4(host))?;
    let Some(name) = &place.interface else {
        return if place.kind == Kind::V4 {
            Some(holder)
        } else {
            own.iter()
                .find(|o| o.interface == holder.interface && o.kind() == place.kind)
        };
    };
    own.iter()
        .find(|o| o.interface == *name && o.kind() == place.kind)
}

/// `own` as an IPv6 socket writes it.
fn socket_address(own: &Own, port: u16) -> SocketAddr {
    let (ip, scope) = match own.ip {
        IpAddr::V4(ip) => (ip.to_ipv6_mapped(), 0),
        IpAddr::V6(ip) if own.kind() == Kind::V6Link => (ip, own.index),
        IpAddr::V6(ip) => (ip, 0),
    };
    SocketAddr::V6(SocketAddrV6::new(ip, port, 0, scope))
}

/// Connects to `port` at `host` by `road`.
pub async fn dial(
    road: &Road,
    host: Ipv4Addr,
    port: u16,
    limit: Duration,
) -> io::Result<TcpStream> {
    if *road == Road::usual() {
        return direct::dial(host, port, limit).await;
    }
    let own = own();
    let gone = || io::Error::new(io::ErrorKind::AddrNotAvailable, "no address there now");
    let to = at(&road.to, host, &own).ok_or_else(gone)?;
    let bound = match road.via {
        Via::Loopback => Some(direct::loopback_index()?),
        Via::Host => Some(to.index),
        Via::Any => None,
    };
    let socket = direct::socket(bound)?;
    if let Some(from) = &road.from {
        socket.bind(socket_address(at(from, host, &own).ok_or_else(gone)?, 0))?;
    }
    match tokio::time::timeout(limit, socket.connect(socket_address(to, port))).await {
        Ok(connected) => connected,
        Err(_) => Err(io::Error::from(io::ErrorKind::TimedOut)),
    }
}

/// Every road to `host` there is with the addresses in `own`, other than the
/// usual one: first the few that leave the source to the system, then the many
/// from an address that isn't the one gone to.
pub fn all(host: Ipv4Addr, own: &[Own]) -> Vec<Road> {
    let Some(holder) = own.iter().find(|o| o.ip == IpAddr::V4(host)) else {
        return Vec::new();
    };
    // Where to: the address itself, the interface's IPv6 ones, and the ones
    // the listener may also serve.
    let mut to: Vec<Place> = Vec::new();
    for kind in [Kind::V4, Kind::V6Link, Kind::V6] {
        let place = Place {
            interface: None,
            kind,
        };
        if at(&place, host, own).is_some() {
            to.push(place);
        }
    }
    // One for each interface and kind: a tunnel's or mobile data's among them.
    let mut places: Vec<Place> = Vec::new();
    for other in own.iter().filter(|o| o.interface != holder.interface) {
        let place = Place {
            interface: Some(other.interface.clone()),
            kind: other.kind(),
        };
        if !places.contains(&place) {
            places.push(place);
        }
    }
    to.extend(
        places
            .iter()
            .filter(|p| {
                let name = p.interface.as_deref().unwrap_or("");
                name.starts_with("lo") || name.starts_with("pdp_ip")
            })
            .cloned(),
    );
    let same_family = |a: Kind, b: Kind| (a == Kind::V4) == (b == Kind::V4);
    let (mut from_another, mut plain) = (Vec::new(), Vec::new());
    for to in to {
        for via in [Via::Loopback, Via::Any, Via::Host] {
            for from in places.iter().filter(|p| **p != to) {
                if same_family(from.kind, to.kind) {
                    from_another.push(Road {
                        to: to.clone(),
                        from: Some(from.clone()),
                        via,
                    });
                }
            }
            plain.push(Road {
                to: to.clone(),
                from: None,
                via,
            });
        }
    }
    plain.extend(from_another);
    plain.retain(|r| *r != Road::usual());
    plain
}

/// Roads tried at once, and how long each has to be answered.
const WIDTH: usize = 12;
const LIMIT: Duration = Duration::from_millis(800);
/// More than an iPhone's interfaces make, as a rule: a few seconds' worth.
const MOST: usize = 300;

/// Tries the roads to the listener on `port` until one is answered. The
/// second value says how it went, for the log.
pub async fn find(host: Ipv4Addr, port: u16) -> (Option<Road>, String) {
    let mut roads = all(host, &own());
    let count = roads.len();
    roads.truncate(MOST);
    let mut waiting = roads.into_iter();
    let mut running = JoinSet::new();
    // What the roads that didn't work ran into, and how many of each.
    let mut met: Vec<(String, usize, Road)> = Vec::new();
    loop {
        while running.len() < WIDTH {
            let Some(road) = waiting.next() else { break };
            running.spawn(async move {
                let (code, said) = direct::probe_pairing(&road, host, port, LIMIT).await;
                (road, code, said)
            });
        }
        let Some(done) = running.join_next().await else {
            break;
        };
        let Ok((road, code, said)) = done else {
            continue;
        };
        if code == direct::ANSWERED {
            let said = format!("answered {road}");
            return (Some(road), said);
        }
        match met.iter_mut().find(|(text, ..)| *text == said) {
            Some((_, times, _)) => *times += 1,
            None => met.push((said, 1, road)),
        }
    }
    let met: Vec<String> = met
        .into_iter()
        .map(|(said, times, road)| format!("{times}× {said}, as {road}"))
        .collect();
    (
        None,
        format!("none of {count} was answered: {}", met.join("; ")),
    )
}

#[cfg(test)]
mod tests {
    use super::*;

    fn held(interface: &str, index: u32, ip: &str) -> Own {
        Own {
            interface: interface.into(),
            index,
            ip: ip.parse().unwrap(),
        }
    }

    /// The addresses of the iPhone the listener was seen to reset on.
    fn iphone() -> Vec<Own> {
        vec![
            held("lo0", 1, "127.0.0.1"),
            held("lo0", 1, "::1"),
            held("pdp_ip0", 4, "10.96.0.2"),
            held("pdp_ip0", 4, "2001:db8::2"),
            held("bridge100", 9, "172.20.10.1"),
            held("bridge100", 9, "fe80::1"),
        ]
    }

    const HOST: Ipv4Addr = Ipv4Addr::new(172, 20, 10, 1);

    #[test]
    fn a_road_reads_back_as_it_was_written() {
        for road in all(HOST, &iphone()).iter().chain([&Road::usual()]) {
            assert_eq!(Road::parse(&road.to_string()).as_ref(), Some(road));
        }
        assert_eq!(Road::usual().to_string(), "host/4 via lo0");
        for bad in [
            "",
            "host/4",
            "host/5 via lo0",
            "host via lo0",
            "host/4 via en0",
        ] {
            assert_eq!(Road::parse(bad), None, "{bad}");
        }
    }

    #[test]
    fn the_roads_cover_other_sources_and_ipv6() {
        let roads: Vec<String> = all(HOST, &iphone()).iter().map(|r| r.to_string()).collect();
        for expected in [
            "host/4 from pdp_ip0/4 via lo0",
            "host/4 from lo0/4 via lo0",
            "host/6link via lo0",
            "host/6link from pdp_ip0/6 via any",
            "pdp_ip0/4 via lo0",
            "host/4 via any",
        ] {
            assert!(roads.iter().any(|r| r == expected), "{expected}: {roads:?}");
        }
        assert!(!roads.contains(&Road::usual().to_string()));
        // IPv4 and IPv6 don't mix.
        assert!(!roads
            .iter()
            .any(|r| r.starts_with("host/4 from") && r.contains("/6")));
        let mut once = roads.clone();
        once.sort();
        once.dedup();
        assert_eq!(once.len(), roads.len());
        assert!(all(Ipv4Addr::new(192, 0, 2, 1), &iphone()).is_empty());
    }

    #[test]
    fn a_links_address_keeps_its_scope() {
        let own = iphone();
        let link = Place {
            interface: None,
            kind: Kind::V6Link,
        };
        assert_eq!(
            socket_address(at(&link, HOST, &own).unwrap(), 80).to_string(),
            "[fe80::1%9]:80"
        );
        assert_eq!(
            socket_address(&own[4], 80).to_string(),
            "[::ffff:172.20.10.1]:80"
        );
    }

    #[test]
    fn this_machines_loopback_is_found() {
        assert!(own()
            .iter()
            .any(|o| o.ip == IpAddr::V4(Ipv4Addr::LOCALHOST)));
    }

    /// The search ends and says what it met, on whatever this machine has.
    #[tokio::test]
    async fn nothing_listening_is_said() {
        let listener = tokio::net::TcpListener::bind((Ipv4Addr::LOCALHOST, 0))
            .await
            .unwrap();
        let port = listener.local_addr().unwrap().port();
        drop(listener);
        let (road, said) = find(Ipv4Addr::LOCALHOST, port).await;
        assert_eq!(road, None);
        assert!(said.starts_with("none of "), "{said}");
    }
}
