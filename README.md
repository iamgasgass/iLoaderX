<div align="center">

<img src="docs/icon.png" alt="iLoader X" width="120" />

# iLoader X

**Install SideStore and LiveContainer directly on your iPhone. No PC required.**

<!-- release:line:start -->
**Version 1.8.2** (2026-12-29) · Bundle ID `com.iamgasgass.iloaderx` · iOS 17.4+ (iOS 27 pairs with itself) · built with Xcode 27.2 / iOS 27.2 SDK
<!-- release:line:end -->

[![Install](https://img.shields.io/badge/Install-iLoader%20X-AC1A32?style=for-the-badge)](https://iamgasgass.github.io/iLoaderX/)
[![Release](https://img.shields.io/github/v/release/iamgasgass/iLoaderX?style=for-the-badge&color=AC1A32)](https://github.com/iamgasgass/iLoaderX/releases/latest)
[![siboot X runs in a-Shell](https://img.shields.io/badge/siboot%20X%20runs%20in-a--Shell-orange?style=for-the-badge)](#with-siboot-x-in-a-shell-or-a-shell-mini-recommended)
[![Platform](https://img.shields.io/badge/platform-iOS-lightgrey?style=for-the-badge&logo=apple)](#install)
[![License](https://img.shields.io/badge/license-SideInstaller%20License-orange?style=for-the-badge)](LICENSE.md)

</div>

<h3 align="center">
<a href="https://altdirect.app/?url=https://iamgasgass.github.io/iLoaderX/iloaderx.json" target="_blank"><img src="https://altdirect.app/assets/png/AltSource_Blue.png" alt="Add iLoader X's AltSource" width="200"></a>
&nbsp;
<a href="https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.ipa" target="_blank"><img src="https://altdirect.app/assets/png/Download_Blue.png" alt="Download iLoaderX.ipa" width="200"></a>
</h3>

<p align="center"><b>iLoader X</b> installs SideStore and LiveContainer on the iPhone itself; <b><a href="https://github.com/iamgasgass/sibootX">siboot X</a></b> installs iLoader X.<br>
No computer: <a href="https://iamgasgass.github.io/iLoaderX/install.html">iamgasgass.github.io/iLoaderX</a></p>

---

iLoader X is a fork of **[SideInstaller by FrizzleM](https://github.com/FrizzleM/SideInstaller)**
(version 2.7.2, commit `8779c7e`; first forked at 2.1.1, `141d7ee`), redistributed in source form under its
[licence](LICENSE.md). It builds on SideInstaller's engine (on-device pairing, provisioning, signing and
installing SideStore, LiveContainer and other IPAs), with every SideInstaller release merged in, and goes
further:

- **Installed with no computer** by [siboot X](https://github.com/iamgasgass/sibootX) on iOS 27, already
  paired: it imports by itself the certificate siboot X signed it with, so the two never revoke each other's.
- **[Direct Connection](#direct-connection-no-vpn)**: installs, refreshes and the Tools with no VPN, on Wi-Fi or with
  Personal Hotspot on, with a Lockdown pairing file made once on a computer.
- **BariStore compatibility**: it reads and writes BariStore's certificates (`.p12`, AES-256 included) and
  pairing files.
- **My apps › App IDs**: each App ID named after the app that holds it, the day it frees up, and how many of a
  free account's 10 are left.
- **A richer Tools › Pairing**, with the iPhone's name, model, iOS and UDID, and Direct Connection's setup.
- **Tools › Devices**: other iPhones on the same Wi-Fi, paired once and then installed to, refreshed and
  given JIT over Wi-Fi.
- **Tools › Profiles**: every provisioning profile with the apps it covers, and Remove the unneeded.
- **Quick refresh**: a refresh renews only the apps' provisioning profiles, in seconds, where it can.
- **Expiry widgets** for the Home Screen and the Lock Screen, reminders before apps expire, and a refresh in the
  background when iOS allows it.
- **Tools › Developer portal**: register devices, create and delete App IDs and app groups, download profiles.
- **Anisette made on this iPhone**, with macOS's own ADI, in place of a server, if you choose it.
- **App IDs and extensions**: leave an app's extensions out, give each its own App ID, or sign an app as an App ID the
  team has already; LiveContainer2 and LiveContainer3 that share LiveContainer's apps.
- **Sources › Update all**: every update downloaded, checked and installed over its app.
- **SideStore opens already signed in** when iLoader X installs it, inside LiveContainer too, with a sign-in of its own
  and a token instead of the password.
- **Sign with your own certificate**: a `.p12` and its provisioning profile, or the `.zip` they came in, in
  place of the Apple ID, as many as you like.
- **JIT as StikDebug does it**, LiveContainer's relaunches and multitask windows included, and from Shortcuts:
  **Enable JIT** opens an app with JIT on, an app inside LiveContainer too.
- **Appearance**: Black background for OLED screens, three app icons of its own (Liquid Glass, iOS 6 and
  siboot X), and siboot X's look for its tiles.
- **Every string translated** in all languages.

Everything it changes is listed under [What this fork changes](#what-this-fork-changes).

iLoader X is itself a sideloaded app, so something has to install it first. With no computer, on
iOS 27, that is **[siboot X](https://github.com/iamgasgass/sibootX)** (a fork of
[siboot by FrizzleM](https://github.com/FrizzleM/siboot), MIT): one line in
[a-Shell](https://apps.apple.com/app/id1473805438) or [a-Shell mini](https://apps.apple.com/app/id1543537943),
free terminals on the App Store, pairs the iPhone with
itself and installs iLoader X already paired and signing with the same certificate.

siboot X runs in a-Shell on **[BariStore by barismd](https://github.com/barismd/BariStore)** (MIT),
the a-Shell and rootshell engine, as siboot X credits it.

> [!IMPORTANT]
> iLoader X is **not** the official SideInstaller and is not affiliated with FrizzleM.
> For the original app, go to <https://github.com/FrizzleM/SideInstaller>.
> Problems with this fork belong in this repository's issues, not in SideInstaller's.

> [!NOTE]
> Apple removed Open Minis, the app iLoader X was first installed from (with siboot), from the App
> Store, and a current rootshell has turned WebAssembly off. iLoader X goes on in
> [a-Shell or a-Shell mini](https://apps.apple.com/app/id1473805438) with
> [siboot X](#with-siboot-x-in-a-shell-or-a-shell-mini-recommended), the recommended way (or in
> [iSH](#with-siboot-x-in-ish) or [Node.js Lab](#with-siboot-x-in-nodejs-lab)). Still on rootshell 1.0.17 or earlier, or on
> Open Minis? [rootshell (outdated)](#in-rootshell-outdated) ·
> [Open Minis (discontinued)](#in-open-minis-discontinued).

> [!CAUTION]
> **Only install iLoader X from its official sources.**
>
> This project is open source, which means anyone can fork the code, insert a credential stealer that
> uploads your Apple ID and password to their own server, rebuild it, and redistribute it under the same
> name and icon. A malicious fork looks identical to the real app from the outside.
>
> The **only** builds of iLoader X are published here:
> - **Website:** https://iamgasgass.github.io/iLoaderX/ (with the AltStore / SideStore source
>   `https://iamgasgass.github.io/iLoaderX/iloaderx.json`)
> - **Repository:** https://github.com/iamgasgass/iLoaderX (its
>   [releases](https://github.com/iamgasgass/iLoaderX/releases), built in the open by GitHub Actions)
> - **Installer:** [siboot X](https://github.com/iamgasgass/sibootX), whose install lines download from
>   `iamgasgass/sibootX` and nowhere else
>
> Do not install iLoader X from any other site, AltStore source, Telegram channel, Discord server,
> app repo, or mirror, no matter how official it looks. Its [licence](LICENSE.md) lets it be shared in
> source form only, with that licence and its credits.

## Install

**Install page: <https://iamgasgass.github.io/iLoaderX/install.html>** — siboot X in a-Shell or a-Shell mini
(no computer, recommended), iSH or Node.js Lab, and the IPA.

| | |
|---|---|
| siboot X in a-Shell / a-Shell mini (iOS 27+, recommended) | `curl -fsSL https://raw.githubusercontent.com/iamgasgass/sibootX/main/ashell/install.sh \| sh` |
| siboot X in iSH (iOS 27+) | `wget -qO- https://raw.githubusercontent.com/iamgasgass/sibootX/main/ish/install.sh \| sh` |
| siboot X in Node.js Lab (iOS 27+) | [`app.js`](https://github.com/iamgasgass/sibootX/blob/main/nodelab/bin/app.js), saved in Node.js Lab's root folder and run |
| AltStore / SideStore source | `https://iamgasgass.github.io/iLoaderX/iloaderx.json` |
| Latest IPA (unsigned) | <https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.ipa> |

Then turn on [Loopback](#loopback) in [Clash Mi](https://apps.apple.com/app/id6744321968) or
[Clash Meta](https://apps.apple.com/app/id6809623222) (Mobile Data Mode too, in both) or [WireGuard](https://apps.apple.com/app/id1441195209) (or connect LocalDevVPN, where
it's still installed), pair (iOS 27 pairs with itself; iOS 17.4 – 26
imports a pairing file made on a computer), sign in with your Apple ID and install SideStore or
LiveContainer from the Install tab. With [Direct Connection](#direct-connection-no-vpn) set up, no VPN is needed.

## How to use it

Every way without a computer needs **iOS 27 or later, Wi-Fi, Developer Mode on** and your Apple
Account (a free one works), and **Loopback** ([below](#loopback)), now that
[LocalDevVPN](https://apps.apple.com/app/id6755608044) was taken down from the App Store (December
2026): **in Clash Mi** or **in Clash Meta**, with the same profile, which hand connections back by
themselves, as LocalDevVPN did, Mobile Data Mode (beta) included, or **in WireGuard**, which siboot X (2.8.0 in a-Shell and Node.js Lab, 1.6.0 in iSH)
and iLoader X answer themselves. Where LocalDevVPN is still installed, it works as before.

**No VPN at all?** With a Lockdown pairing file made once on a computer, iLoader X (1.8.0) and siboot X (2.11.0 in
a-Shell and Node.js Lab, 1.10.0 in iSH) reach the iPhone directly, on Wi-Fi or with Personal Hotspot on:
[Direct Connection](#direct-connection-no-vpn). Skip the Loopback step below then.

### With siboot X in a-Shell or a-Shell mini (recommended)

[siboot X](https://github.com/iamgasgass/sibootX) runs in [a-Shell](https://apps.apple.com/app/id1473805438)
or [a-Shell mini](https://apps.apple.com/app/id1543537943), free terminals on the App Store. It pairs
the iPhone with itself, signs iLoader X with your own Apple Account, installs it, and hands it the
pairing file and the certificate it signed it with (`handoff_certificate.p12`, its password beside
it), so iLoader X is paired from its first launch and both sign with one certificate. Pairing and
installing are confirmed on an iPhone in a-Shell (siboot X 2.6.1, December 2026).

1. **Turn on Developer Mode.** Settings › Privacy & Security › Developer Mode, then restart. Not
   there yet? It appears once siboot X is waiting to pair, so turn it on then.
2. **Turn on Loopback.** On Wi-Fi, in Clash Mi, Clash Meta or WireGuard ([how](#loopback)). siboot X shows how
   when it's off, and saves Loopback.conf from its page.
3. **Run siboot X.** Paste this into a-Shell (or a-Shell mini) and press Return:

   ```sh
   curl -fsSL https://raw.githubusercontent.com/iamgasgass/sibootX/main/ashell/install.sh | sh
   ```

   It installs siboot X and opens its page in a-Shell's browser. Tap **Allow** when a-Shell asks for
   the local network.
4. **Pair, the first time only.** Tap **Start pairing**: a Picture in Picture appears, which keeps
   a-Shell running while you're in Settings and shows the code. Open **Settings › Privacy & Security ›
   Developer Mode**, scroll to the bottom, tap **Pair with siboot X**, and enter your passcode and the
   6-digit code. Then go back to a-Shell.
5. **Install iLoader X:** it's the first app on the Install tab. Sign in with your Apple Account
   (siboot X keeps the sign-in Apple gives back, never the password), and the first time trust it in
   **Settings › General › VPN & Device Management**.
6. **Open iLoader X** and sign in with the **same** Apple Account: it imports siboot X's certificate by
   itself and is already paired. Then **Install SideStore** or **Install SideStore + LiveContainer**.

Keep a-Shell open while siboot X works: iOS stops it in the background, unless a Picture in Picture
keeps it running (pairing, and SideStore's certificate). Later, type `sibootx` in a-Shell to open it
again (its **My apps** refreshes what it installed), and `sibootx update` for the newest build. Full
walkthrough: [siboot X's README](https://github.com/iamgasgass/sibootX#how-to-use-it).

### With siboot X in iSH

siboot X also runs in [iSH](https://apps.apple.com/app/id1436902243), a free terminal on the App
Store, the same way. Pairing and installing are confirmed on an iPhone in iSH (siboot X 1.1.1).

1. **Turn on Developer Mode.** Settings › Privacy & Security › Developer Mode, then restart. Not
   there yet? It appears once siboot X is waiting to pair, so turn it on then.
2. **Turn on Loopback.** On Wi-Fi, in Clash Mi, Clash Meta or WireGuard ([how](#loopback)). siboot X shows
   WireGuard's way when it's off. Clash Mi and Clash Meta work in iSH since siboot X 1.6.1.
3. **Location for iSH: Always** (Settings › Privacy & Security › Location Services › iSH, or when iSH
   asks). It keeps siboot X running while you're in Safari and Settings; the location is never kept or
   sent.
4. **Run siboot X.** Paste this into iSH and press Return:

   ```sh
   wget -qO- https://raw.githubusercontent.com/iamgasgass/sibootX/main/ish/install.sh | sh
   ```

   Press Return at the checklist, tap **Allow** when iSH asks for the local network, then tap **Tap
   here to open siboot X**: its page opens in Safari.
5. **Pair, the first time only.** Tap **Start pairing**, open **Settings › Privacy & Security ›
   Developer Mode**, scroll to the bottom, tap **Pair with siboot X**, and enter your passcode and the
   6-digit code siboot X shows. Then go back to Safari. Where it doesn't show, **Import pairing file**
   on the same popup still works.
6. **Install iLoader X:** it's the first app on the Install tab. Sign in with your Apple Account
   (siboot X keeps the sign-in Apple gives back, never the password), and the first time trust it in
   **Settings › General › VPN & Device Management**.
7. **Open iLoader X** and sign in with the **same** Apple Account: it imports siboot X's certificate by
   itself and is already paired. Then **Install SideStore** or **Install SideStore + LiveContainer**.

Later, type `sibootx` in iSH to open it again (its **My apps** refreshes what it installed), and
`sibootx update` for the newest build. Full walkthrough: [siboot X's README](https://github.com/iamgasgass/sibootX#how-to-use-it).

### With siboot X in Node.js Lab

siboot X also runs in [Node.js Lab](https://apps.apple.com/app/id1550710789), free on the App Store:
the a-Shell version written again in JavaScript, with the same page and tools. Confirmed working on
an iPhone (siboot X 2.6.1, December 2026).

1. **Developer Mode** on, and **Loopback** on in Clash Mi, Clash Meta or WireGuard, on Wi-Fi ([how](#loopback)).
2. **Save [`app.js`](https://github.com/iamgasgass/sibootX/blob/main/nodelab/bin/app.js)** in Node.js
   Lab's root folder: the Files app's On My iPhone › Node.js Lab › root, the **Local** tab in Node.js
   Lab.
3. **Run it.** Open `app.js` in Node.js Lab and run it (▶). The first time, it downloads siboot X (one
   file, `sibootx.js`, checked against its SHA-256 before it runs) and starts it. Tap **Allow** when
   Node.js Lab asks for the local network.
4. **Open the page.** Tap Node.js Lab's browser (🌐) within 10 minutes: siboot X's page opens.
5. **Pair, install and open iLoader X** as in a-Shell, from step 4: a Picture in Picture keeps Node.js
   Lab running while you pair in Settings.

Keep Node.js Lab open while siboot X works. Later, run `app.js` again; About › **Check for updates**
gets the newest build. Full walkthrough: [siboot X for Node.js Lab](https://github.com/iamgasgass/sibootX/tree/main/nodelab#readme).

### In rootshell (outdated)

A current rootshell has WebAssembly turned off, so this works only in **rootshell 1.0.17 or earlier**.
There, **siboot X for rootshell** ([`rootshell/`](https://github.com/iamgasgass/sibootX/tree/main/rootshell#readme), on
[BariStore](https://github.com/barismd/BariStore)'s engine by barismd, MIT) installs iLoader X paired and with its
certificate:

1. Developer Mode on, LocalDevVPN connected on Wi-Fi.
2. In rootshell's Settings › General, turn on **Location Diary Mode** and **Terminal Notifications**;
   in Settings › Terminal, **Open Links from Programs**. **Allow** Local Network when rootshell asks
   (without it pairing fails with "no route").
3. Paste this into rootshell and press Return; siboot X's page opens in Safari, where you pair
   (**Start pairing**, then **Pair with siboot X** in Settings › Developer Mode), sign in and install
   **iLoader X**, the first app on the Install tab:

   ```sh
   sh -c "$(curl -fsSL https://raw.githubusercontent.com/iamgasgass/sibootX/main/rootshell/install.sh)"
   ```

4. **Open iLoader X** and sign in with the same Apple Account: it is already paired and imports the
   certificate.

| Command | |
|---|---|
| `sibootx` | Opens siboot X in Safari. |
| `sibootx update` | Updates siboot X for rootshell. |
| `sibootx log` | Prints the log, to share when something goes wrong. |

More: [siboot X for rootshell](https://github.com/iamgasgass/sibootX/tree/main/rootshell#readme).

### In Open Minis (discontinued)

Apple removed [Open Minis](https://apps.apple.com/app/id6759188481) from the App Store. Where it's still
installed (1.16 or later), with LocalDevVPN connected, in its Shell Terminal:

```sh
wget -qO- https://raw.githubusercontent.com/iamgasgass/sibootX/main/minis/install.sh | sh
```

siboot X pairs, signs and installs iLoader X, and hands it the pairing and the certificate, as above.

### Sign-in stops at error -29004

"Auth error -29004", "possible environment mismatch", is Apple turning down the made-up Mac the
sign-in comes from (the anisette identity) before it looks at your Apple account or password. Your
account is fine. Since about 20 December 2026 Apple refuses many new identities, roughly half at first,
eleven in twelve on 25 December and about thirty in thirty-one on 26 December, and never takes one it has refused.

iLoader X 1.7.6 and older keep the refused identity, so trying again gives the same error. From
1.8.0 on, iLoader X makes another and tries again by itself, as siboot X does from 2.11.0 (1.10.0 in iSH), and Apple asks for a verification code
once more. 1.8.1 makes up to twenty on each server instead of six, so a first sign-in can take up to two and
a half minutes. Leave Settings › Anisette Server on Auto, which goes on to a second server when one keeps
being refused. With **Make anisette on this iPhone** there's no second server, so it makes up to **a hundred**: two
minutes on average, about seven at most, and about one first sign-in in 25 still fails (sign in again, which goes on
with new ones). Next to the sign-in it says which one it's at (“12 of 100”), the screen stays on, and Cancel stops it
within seconds. The identity Apple takes is kept for the next sign-ins, until **Reset adi.pb**.

1.8.2 makes a new identity with a serial number shaped like a Mac's, as [iloader](https://github.com/nab138/iloader)
found, and Apple takes the first one (20 of 20, with made-up accounts); the twenty and the hundred stay for the day
Apple changes that. siboot X does it from 2.11.2 (1.10.2 in iSH). Everyone's identities say that same number, so the
day Apple refuses it, the next ones are made without it: after two refused in a sign-in, or at once when Apple won't
make one with it (SideInstaller's idea, after 2.7.3).

**Error -20970** is another matter: since 25 December 2026 Apple answers it, for Apple IDs that are right
too and before the password is checked, to a sign-in that doesn't say which app it comes from. 1.8.0 shows
it as a wrong Apple ID or password; 1.8.1 names iLoader X, which gets past it. Don't change your
password because of it, and don't keep trying: too many attempts can lock the account.

A version that can't sign in can't sign its own update either. Install the new `iLoaderX.ipa` with
[siboot X](https://github.com/iamgasgass/sibootX), whose sign-in is its own, or open it in
LiveContainer: it's a separate copy there, so it needs the pairing file and the sign-in again.

### Loopback

iLoader X and siboot X reach the iPhone through a VPN that hands its connections to 10.7.0.1 back to
it, so the iPhone takes them as a computer's. LocalDevVPN did that until it was taken down from the
App Store (December 2026); where it's still installed, it works as before.
[Direct Connection](#direct-connection-no-vpn) needs none of this. Otherwise use Loopback in
**Clash Mi**, in **Clash Meta** or in **WireGuard**, all free on the App Store. Setup page, in English
and Italian:
[iamgasgass.github.io/iLoaderX/loopback.html](https://iamgasgass.github.io/iLoaderX/loopback.html).

| | Clash Mi | Clash Meta | WireGuard |
|---|---|---|---|
| Profile | [`Loopback.yaml`](https://iamgasgass.github.io/iLoaderX/Loopback.yaml) | the same [`Loopback.yaml`](https://iamgasgass.github.io/iLoaderX/Loopback.yaml) | [`Loopback.conf`](https://iamgasgass.github.io/iLoaderX/loopback.html#wireguard) |
| Hands connections back | by itself, as LocalDevVPN did | by itself, as LocalDevVPN did | through iLoader X or siboot X, while they run |
| Mobile Data Mode (beta) | yes: it keeps going in Airplane Mode | yes, since iLoader X 1.7.6 and siboot X 2.10.2 (1.9.2 in iSH) | no: it stops in Airplane Mode, so join Wi-Fi |
| iLoader X | yes | yes | yes |
| siboot X in a-Shell, a-Shell mini, Node.js Lab | yes | yes | yes |
| siboot X in iSH | yes, since 1.6.1 | yes, since 1.6.1 | yes |

#### In Clash Mi

[Clash Mi](https://apps.apple.com/app/id6744321968) (mihomo) takes the profile
[`Loopback.yaml`](https://iamgasgass.github.io/iLoaderX/Loopback.yaml) (`site/Loopback.yaml`):

- On the iPhone, open the [Loopback page](https://iamgasgass.github.io/iLoaderX/loopback.html#clashmi)
  and tap **Add to Clash Mi** (`clashmi://install-config?url=https%3A%2F%2Fiamgasgass.github.io%2FiLoaderX%2FLoopback.yaml&name=Loopback&overwrite=false`), then **Add**. Or, in Clash Mi, **+** › **Add Profile Link**
  with `https://iamgasgass.github.io/iLoaderX/Loopback.yaml`.
- Choose **Loopback** in Clash Mi and **Connect**. iLoader X and siboot X needn't stay open.
- As LocalDevVPN did, only 10.7.x.x goes into the VPN, with the default route left out of it: its
  tunnel is 10.7.1.1, LocalDevVPN's address (so iLoader X names it LocalDevVPN), and mihomo's
  `loopback-address` hands every connection for 10.7.0.1 back to the iPhone. No proxy: the rest of
  the internet goes on as without a VPN. The routes are written both as `route-address` and as
  `inet4-route-address`, which is what Clash Mi applies on iOS; with only the first, it took the
  default route, so the iPhone looked like a full-tunnel VPN in Airplane Mode (confirmed on an iPhone,
  December 2026).
- **Mobile Data Mode (beta)** works through it, in iLoader X and in siboot X in a-Shell, Node.js Lab
  and iSH (1.7.0): Clash Mi keeps going in Airplane Mode.
- In a Shortcut, **Set VPN** connects **Clash Mi**.

#### In Clash Meta

[Clash Meta](https://apps.apple.com/app/id6809623222) (mihomo) takes the same profile as
Clash Mi, [`Loopback.yaml`](https://iamgasgass.github.io/iLoaderX/Loopback.yaml):

- Download the file, then in Clash Meta open **Profiles**, tap **+** and add it: Clash Meta doesn't take it
  by its link. **Add to Clash Mi** on the Loopback page opens Clash Mi only
  ([Clash Meta's steps](https://iamgasgass.github.io/iLoaderX/loopback.html#clashmeta)).
- Activate that profile, then on **Home** turn on **TUN**, and allow the VPN when iOS asks. iLoader X and
  siboot X needn't stay open.
- As in Clash Mi, mihomo's `loopback-address` hands every connection for 10.7.0.1 back to the iPhone,
  and there's no proxy: everything else goes out directly.
- Clash Meta builds the VPN from its own TUN settings: every route goes through its tunnel
  (198.18.0.1), not only 10.7.x.x, whatever the profile's routes say. iLoader X takes such a
  full-tunnel VPN by asking 10.7.0.1 itself, in Airplane Mode too since 1.7.6.
- **Mobile Data Mode (beta)** works through it from **iLoader X 1.7.6** (confirmed on an iPhone,
  December 2026) and from **siboot X 2.10.2** in a-Shell and Node.js Lab, **1.9.2** in iSH. Earlier
  versions work with it on Wi-Fi.
- In a Shortcut, **Set VPN** connects **Clash Meta**.

#### In WireGuard

WireGuard can't hand packets back by itself, so iLoader X answers it, as its WireGuard server at
127.0.0.1:51820, the way SideStore's em_proxy does, and so does siboot X (siboot 2.3.0's Loopback:
siboot X 2.8.0 in a-Shell and Node.js Lab, 1.6.0 in iSH). That means:

- Get [WireGuard](https://apps.apple.com/app/id1441195209) (free, App Store), download
  [Loopback.conf](https://iamgasgass.github.io/iLoaderX/loopback.html#wireguard), then in WireGuard tap **+** ›
  **Create from file or archive**, pick it and turn Loopback on. iLoader X's Settings › Backup connection
  shares the same file, and so does siboot X's Turn on Loopback (**Save Loopback.conf**).
- It works only while iLoader X or siboot X runs. SideStore can answer the same tunnel: in its
  settings, turn on **EMProxy (WireGuard) Server**.
- One app at a time holds the port: while SideStore, iLoader X or siboot X's terminal holds it in
  the background, the others say to close it.
- WireGuard stops in Airplane Mode, so Mobile Data Mode needs Clash Mi or Clash Meta (or LocalDevVPN).

iOS connects one VPN at a time: Clash Mi, Clash Meta or WireGuard's Loopback, not two of them.

### Direct Connection (no VPN)

From 1.8.0 iLoader X can also reach the iPhone at its own address, with no loopback VPN: on any Wi-Fi, or on mobile
data with Personal Hotspot on. Installing this way is **confirmed on an iPhone** (iPhone 14 Pro, iOS 27.0.1),
on Wi-Fi and with Personal Hotspot alone. Set it up in **Tools › Pairing › Direct Connection**, where
siboot X has it too, from 2.11.0 (1.10.0 in iSH), with the same Lockdown file. The page is there on every iOS
iLoader X runs on.

1. Once, on a computer: connect the iPhone with a cable, turn on **Show this iPhone when on Wi-Fi** in
   Finder, iTunes or Apple Devices, and save a **Lockdown** pairing file with
   [idevice_pair](https://github.com/jkcoxson/idevice_pair/releases/latest) (iLoader's exported file works
   too). iOS 27 doesn't let an app make this file by itself.
2. Tap **Import Lockdown pairing file** there, then **Check Direct Connection**, which opens a real connection and
   closes it. The card shows whether the iPhone answers and at which address, and the file it uses, which
   **Replace Lockdown pairing file** and **Remove Lockdown file** change. The pairing iLoader X uses for the rest stays.
   The check always tries the **Remote pairing** file iLoader X makes by itself too, and says which file opened the
   connection and how far the Remote pairing one got. iOS 27.0.1 turned that one away in every test, so it's used,
   and then goes first, only if a check has opened a connection with it. Importing a Remote pairing file leaves the Lockdown one in use.
3. For mobile data without a Wi-Fi network, turn on Personal Hotspot and leave Wi-Fi on. To have iLoader X turn it
   on, open **On mobile data, without Wi-Fi** there: in Shortcuts, make one named exactly **iLoader X Hotspot** with **Set
   Personal Hotspot** Off, **Wait** 1 second, **Set Personal Hotspot** On, then turn on **Turn on Personal
   Hotspot when needed**. Your plan has to include Personal Hotspot.

Signing still needs the internet, to reach Apple. When the iPhone doesn't answer directly, or answers and the
connection doesn't open, iLoader X suggests the other network first (Wi-Fi or Personal Hotspot), then the
**backup connection**: Loopback and Mobile Data Mode as before, under **Settings › Backup connection** with Device
IP and Pause to switch VPNs. Loopback isn't mentioned until then. Only iLoader X and
siboot X connect this way: what SideStore refreshes by itself still needs Loopback.

### Already sideloading

Add the source `https://iamgasgass.github.io/iLoaderX/iloaderx.json` to SideStore or AltStore, or install
[`iLoaderX.ipa`](https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.ipa) in
LiveContainer or Sideloadly, or [`iLoaderX.tipa`](https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.tipa)
with TrollStore.

Already using BariStore? It installs iLoader X too, from `https://iamgasgass.github.io/iLoaderX/iloaderx.json`
(it checks each IPA's SHA-256). Then in BariStore, Options › Apple ID › Certificates › **Export
BariStore's certificate (.p12)**, open it in iLoader X (or Tools › Certificates › **Import a certificate
(.p12)**) and type the password BariStore shows; the other way round, iLoader X's **Export for
BariStore** writes the AES-256 `.p12` BariStore imports. BariStore's Options › Pairing › **Export
pairing file** opens in iLoader X too.

| | Works? |
|---|---|
| iOS 27+ in a-Shell or a-Shell mini with siboot X | ✅ Recommended: pairing and installing confirmed on an iPhone |
| iOS 27+ in iSH with siboot X | ✅ Yes: pairing and installing confirmed on an iPhone |
| iOS 27+ in Node.js Lab with siboot X | ✅ Yes: confirmed on an iPhone |
| iOS 27+ in rootshell 1.0.17 or earlier | ⚠️ Outdated: siboot X |
| iOS 27+ in a current rootshell | ❌ No: rootshell turned WebAssembly off |
| iOS 27+ in Open Minis 1.16+ | ⚠️ Discontinued: works only where it is still installed |
| iOS 17.4 – 26 | Install the IPA another way (SideStore, AltStore, LiveContainer, TrollStore); pair with a pairing file made on a computer |

## The icon

Drawn from scratch for iLoader X: a garnet rounded “L” with a download arrow landing on
a tray in the notch. Three app icons, **Liquid Glass**, **iOS 6** and **siboot X**, each with
the appearances iOS asks for (see the table); the app's 13 tool tiles (Apps, My apps, Certificates,
Downloads, Entitlements, Location, Pairing, Side by Side, JIT, Sources, Profiles, Devices, and
the custom IPA tile) are drawn in the same glass design (`tools/icon/tools.mjs`), and the
whole app is garnet by default (`ios-app/Theme.swift`, `AccentColor`).
Every app in the app's lists has its icon: iLoader X, SideStore, LiveContainer, AltStore and
Madeira their own, anything else the custom IPA tile.

**Settings › Icons** switches every tile inside the app to **siboot X**'s look: white glyphs on a
garnet pattern, SideInstaller's original art with its blue turned garnet as siboot X draws it
(`tools/icon/siboot-art/`), and the tiles it never had (My apps, custom IPA, Profiles, Devices)
drawn the same way (`tools/icon/siboot.mjs`; Profiles and Devices as siboot X draws them). The
apps' own icons stay the same.

The sheet below shows, top to bottom: the Liquid Glass icon (Default, Dark, Clear light and dark,
Tinted), the tool tiles light and dark, the tiles in siboot X's look (Settings › Icons), the iOS 6 icon (Default, Dark,
Tinted), and the siboot X icon (Default and Dark).

<img src="docs/icon-variants.png" alt="iLoader X's three app icons and its tool tiles in both looks" width="100%" />

| | Where | Variants |
|---|---|---|
| **Liquid Glass** (primary) | `ios-app/Assets.xcassets/AppIcon.appiconset` | the same artwork as the in-app logo (`AppLogo`): Default, Dark (the in-app dark tile) and Tinted, at every iPhone, iPad, CarPlay and App Store size; iOS 26 derives Clear from it |
| **iOS 6** (alternate) | `ios-app/Assets.xcassets/AppIcon-iOS6.appiconset` | linen backdrop, beveled garnet gel “L”, embossed gunmetal arrow, the gloss arc baked in; every size, plus Dark (chrome arrow on charcoal) and Tinted |
| **siboot X** (alternate) | `ios-app/Assets.xcassets/AppIcon-Siboot.appiconset` | the crimson “L” and white arrow on siboot X's dot pattern: Default with siboot X's red dots on black, Dark with grey dots on near-black (`tools/icon/siboot-icon/`; the default is the dark one with only the pattern recoloured, by `tools/icon/siboot_icon.py`); every size; iOS tints the default itself |

Switch between them in **Settings › App Icon** (Liquid Glass, iOS 6, siboot X); iOS shows the
Dark and Tinted versions with the Home Screen's appearance. The artwork is generated
from code, so it can be regenerated at any size:

```sh
node tools/icon/render.mjs build/icon        # masters + Icon Composer layers + preview sheet (Playwright/Chromium)
python3 tools/icon/build_assets.py build/icon # asset catalog sets (icons, logo, tool tiles), docs/
```

The siboot X icon and the siboot X-look tiles are not drawn by `render.mjs`: its sheet takes them
from `tools/icon/siboot-icon/` and the `*-Siboot.imageset`s, which `siboot_icon.py` and
`build_assets.py` write.

## Building

iLoader X builds with **Xcode 27.2 and the iOS 27.2 SDK**, with Rust (`aarch64-apple-ios`) and `xcodegen`:

```sh
scripts/build-ipa.sh     # → build/iLoaderX.ipa, unsigned
```

On GitHub, `.github/workflows/build.yml` (modelled on Henge X's `build-ipa.yml`) runs on
GitHub's **`xcode-27`** image (macOS 27):

| Trigger | What it does |
|---|---|
| push to `main` or `claude/**` | builds `iLoaderX.ipa` and `iLoaderX.tipa` (TrollStore, ad hoc signed), kept as artifacts |
| push of a tag `v1.0.0` | the same, plus release `v1.0.0` with both files, the AltStore/SideStore source and this README (version line, Releases › Latest: `scripts/update_readme.py`) updated and the install page redeployed |
| Actions › Build IPA › Run workflow | the same from the branch you pick; tick **release** (with a version and notes) to publish |

The Xcode step lists every Xcode on the runner, picks 27.2 and fails if the iOS SDK isn't 27.2;
the repository variables `ILOADERX_XCODE` and `ILOADERX_IOS_SDK` change them (e.g. to a newer
27.x when GitHub adds it). `checks.yml` (Rust tests, simulator build, translations) runs on the same
image; `pages.yml` publishes `site/` to GitHub Pages (Settings › Pages › Source: **GitHub Actions**).

## What this fork changes

Compared with SideInstaller 2.7.2 (`8779c7e`), as its licence asks:

- **Name**: “iLoader X” everywhere the app shows its name, in all ten languages
  (product/target `iLoaderX`, `iLoaderXTests`, `iLoaderXLiveActivity`; the
  pairing name in Settings › Developer Mode and the certificate's machine name
  are “iLoader X”).
- **Identifiers**: bundle ID `com.iamgasgass.iloaderx` (Live Activity
  `.LiveActivity`, tests `.tests`); URL scheme `iloaderx://`; document types
  `com.iamgasgass.iloaderx.ipa` / `.mobiledevicepairing`, plus `.plist` pairing files and
  `.p12` / `.pfx` certificates; keychain service `com.iamgasgass.iloaderx.appleID`. It installs
  beside SideInstaller and shares nothing with it.
- **Icon and look**: new artwork, Liquid Glass primary with iOS 6 and siboot X alternates
  ([above](#the-icon)), the in-app logo, the 13 tool tiles, a Settings › App Icon picker
  (`ios-app/AppIconPicker.swift`), Settings › Icons for the tiles in iLoader X's garnet glass or
  siboot X's look (`ios-app/IconStyle.swift`; 1.5.0), every app in the lists shown with its own
  icon, and a garnet theme and accent colour throughout, unless another is picked (1.8.0).
- **Links**: update banner, Side by Side, problem reports, source-code link and
  terms use `iamgasgass/iLoaderX` and its install page, not FrizzleM's; the official-source
  check points to iamgasgass.github.io/iLoaderX instead of sideinstaller.net.
- **About**: links this fork's source; Support the project opens PayPal.me/iamgasgass (no
  Discord or crypto wallets). Credits, as SideInstaller's licence asks: “Based on
  SideInstaller by FrizzleM” under Links, FrizzleM in Special thanks, SideInstaller first under
  Built with. BariStore by barismd is credited only for siboot X, as siboot X credits it: the
  a-Shell and rootshell engine siboot X installs iLoader X with (Links, Special thanks, Built
  with); in all ten languages.
- **Install site and source**: `site/` replaces sideinstaller.net and `frizzlem.json`:
  Overview (`index.html`, with the app's Install and My apps screens drawn in CSS), Install
  (`install.html`: laid out as sideinstaller.net's install guide, with siboot X in a-Shell, iSH and Node.js Lab,
  the terms to accept first, a QR code on a computer, and the Shortcuts), Help (`help.html`: revoked certificates, BariStore,
  siboot X, Open Minis, LocalDevVPN, Direct Connection…), Loopback (`loopback.html`: Loopback.yaml for Clash Mi and Clash Meta, Mobile Data Mode included, and Loopback.conf for WireGuard), Terms, in English and Italian, dark garnet like the app; the source
  `iloaderx.json` carries each IPA's SHA-256.
- **SideInstaller 2.2.0** (JIT, Sources, Shortcuts, ARMSX3 pairing, a current Mac for
  sign-in) merged in with all of the above kept: its default source is iLoader X's
  (`site/iloaderx.json`), its links are `iloaderx://`, and its JIT and Sources tiles are
  redrawn in the garnet glass design.
- **SideInstaller 2.3.0** (Mobile Data Mode (beta) through Airplane Mode, release notes in
  About, StikDebug parity for iOS 27.2 with cryptex DDI, KML routes in Location) merged in the
  same way: the new text says iLoader X in all ten languages, and About › Release notes reads
  this repository's releases.
- **SideInstaller 2.4.0** (a **My apps** tab between Install and Tools: the apps iLoader X installed,
  their days left, Refresh on each and Refresh all) merged in the same way, its text saying
  iLoader X in all ten languages.
- **SideInstaller 2.4.1** (Apple IDs with capital letters, every custom IPA kept, the device IP kept,
  iLoader X in My apps after installing itself) merged in the same way.
- **SideInstaller 2.4.2** (SideStore's certificate opens when its password is wrong, Import on
  Pairing, the certificate iLoader X itself is signed with is marked before a revoke, disk image
  mirrors on raw.githubusercontent.com and jsDelivr, IPAs with setuid or read-only files extract)
  merged in the same way, its text saying iLoader X in all ten languages.
- **SideInstaller 2.5.0** (Loopback in WireGuard, now that LocalDevVPN is gone: iLoader X is the
  WireGuard server at 127.0.0.1:51820 for Loopback.conf and SideStore.conf, Settings › Loopback shares
  the tunnel, and every check and message names Loopback) merged in the same way: its text says
  iLoader X and siboot X in all ten languages, and its Loopback links open
  iamgasgass.github.io/iLoaderX/loopback.html (`site/loopback.html`).
- **SideInstaller 2.6.0** (**Customize** before signing: a custom IPA's name, icon, identifier,
  tweaks from a `.deb`, `.dylib` or `.framework` with ElleKit for Substrate, entitlements, and the
  builds' own under Install › Advanced and in Side by Side; iLoader's second anisette server
  ani2.iloader.app; a text code Apple sent to another number; Wi-Fi on any `en` interface) merged in
  the same way, its text saying iLoader X in all ten languages. What 2.6.0 took from iLoader X
  (the certificate siboot X hands over, JIT following LiveContainer's relaunch, StikDebug's keep-alive
  for a debug session) stays iLoader X's own code, with 2.6.0's two refinements: a relaunch quit
  while it was looked for is ended, and no message once JIT is being quit.
- **Tools › Pairing**, as siboot X's This iPhone: the Pairing file card shows name, model, iOS and
  UDID, from lockdown at the last connection (kept between launches), then Generate, Import and Export. **My apps › App IDs**,
  as siboot X's (after BariStore 1.3.4's): the team's App IDs soonest to expire first, each named
  after the app that holds it (an extension under its app), "Not on this iPhone" when none does, the
  day it frees up and how many of a free Apple ID's 10 are left; Reload, and Capabilities opens
  Tools › Entitlements (`ios-app/AppIDsView.swift`, its expiry from `rust-core/src/entitlements.rs`).
- **Settings › Appearance**, as siboot X's: System, Light or Dark, and **Black background** (dark
  mode on pure black, for OLED screens). The light look is iLoader X's garnet on a pale rose page,
  with siboot X's colours (`ios-app/Appearance.swift`, `Theme`).
- **JIT rebuilt to work like StikDebug** (1.6.1): on an iPhone with TXM (iOS 26+, A15 and later; all
  on iOS 27) LiveContainer gets the universal calls its own `universal.js` asks of StikDebug; when it
  relaunches itself to open an app, or opens one in a multitask window (its own LiveProcess), iLoader
  X finds each new process and attaches to it, each with its own session. A **JIT menu** has Auto,
  Universal, Legacy, maciOS and Geode (Auto gives known apps their own way and the rest Universal;
  without TXM every app is attached and let go, with no menu). Attaching is tried again once after an
  error, and during a session iLoader X stays running behind the app as StikDebug does: silent audio
  taken back every 2 s, background location (allow iLoader X's location for it) and a background
  task. The log tells what the iPhone needs, each process followed and each JIT region prepared
  (`ios-app/JIT.swift`, `JITView.swift`, `KeepAlive.swift`).
- **siboot X's certificate**: siboot X hands iLoader X the certificate it signed it with (a
  `.p12`, its password in a file beside it and in the preferences); the app imports it once signed
  in (`CertManager.importHandedOverCertificate`, trying each password, since iOS can hand back a
  cached one), so the two never revoke each other's.
- **iLoader X for rootshell removed**: the `rootshell/` fork of BariStore, its CI jobs,
  `iloaderx.wasm` and `site/install.sh` are gone (a current rootshell has WebAssembly off). In
  rootshell 1.0.17 or earlier, siboot X for rootshell installs iLoader X instead.
- **BariStore compatibility**: Certificates › **Import a certificate (.p12)** (and `.p12` files
  opened in the app) to sign with BariStore's certificate; **Export for BariStore** writes the
  PBES2/AES-256 archive it imports (`p12::ArchiveFormat::Modern`, `si_cert_export_format`);
  `.plist` pairing files (BariStore's export) open in the app. Tests:
  `reads_a_baristore_export_with_its_password` (an archive made with BariStore's own `pkcs12`)
  and `exports_a_modern_archive_for_baristore`.
- **Tools › Devices** (1.7.4, as siboot X's): one iLoader X, several iPhones. Pair another
  iPhone on the same Wi-Fi once, from its Settings › Privacy & Security › Developer Mode (remote
  pairing, with a PIN), and select it: the Install tab, My apps, Sideloaded apps, Profiles and the
  Tools then work on it over Wi-Fi, without Loopback. Its pairing is kept per UDID
  (`Application Support/Devices/<UDID>/pairing.plist`, the list in `devices.json`); when its address
  changes iLoader X finds it again on the Wi-Fi by its `_remotepairing._tcp` service's authTag
  (SipHash-2-4 keyed with the altIRK it sent as it paired, over the service's identifier, which is
  opaque: as idevice and pymobiledevice3 recognize a paired device), or you type it (Settings ›
  Wi-Fi › ⓘ on it). My apps
  and its days left are kept per iPhone. JIT works on the selected iPhone too, judged by its own
  model and iOS. On a Wi-Fi that drops multicast, **Pair at an address** sends “Pair with
  iLoader X” straight to the other iPhone's address, and a typed or last known address is asked
  directly which pairing service it has (whose, and on which port), as siboot X does. Lockdown
  pairing is never made for another iPhone (`ios-app/DevicesView.swift`, `DeviceTargets.swift`,
  `UnicastMDNS.swift`, `InstalledAppsLedger.swift`). The page is laid out as siboot X's: **This
  iPhone** and **Other devices** tabs; this iPhone's card (model, iOS, UDID, reached through
  Loopback, Export pairing file) with the apps iLoader X installed on it; each other iPhone's card
  with its address, pairing, last connection, its apps and days left, Use this iPhone / Export
  pairing file / Pair again, Address… and Forget; **On this Wi-Fi** lists what Look on this Wi-Fi
  found, known iPhones to use and unpaired ones to pair.
- **Importing a pairing file** (1.7.4, siboot 2.4.0's rules, as siboot X's): imported
  while another iPhone is selected, it becomes that iPhone's remote pairing (`public_key`,
  `private_key`, `identifier`, `alt_irk`); a lockdown-only file is refused for it, since it works
  for this iPhone alone, through Loopback. A file this iPhone refuses (the remote pairing's
  verification, or lockdown's `InvalidHostID`) is dropped rather than kept failing: below iOS 27
  Import pairing file shows again with what went wrong, from iOS 27 iLoader X pairs with itself in
  its place (`Engine.adoptPairingFile(_:kind:name:for:)`, `pairingFileRefused`,
  `dropImportedPairing`).
- **Tools › Profiles** (1.7.4): every provisioning profile on the iPhone with the apps it
  covers; Remove the unneeded takes away the expired ones, those no app uses and those a newer one
  replaced, and each app keeps the profile it opens with (`ios-app/ProfilesView.swift`,
  `ProfileRows.swift`).
- **Increased Memory Limit** (1.7.4, checked against GetMoreRam): asked for with the other
  capabilities in one PATCH, and judged by what the new provisioning profile actually grants
  (`rust-core/src/sideloader.rs`, `entitlements.rs`).
- **Install links to LiveContainer** (1.7.4): `iloaderx://install?url=…&lc=1`
  (as `sibootx install <url> --lc`) asks, then opens the IPA in LiveContainer, unsigned; extensions'
  minimum iOS is lowered with the app's under Customize; Pair in Settings has **Import pairing file**
  for when “Pair with iLoader X” doesn't show.
- **Customize a custom IPA as SideStore** (1.7.4): Install › Advanced › **Customize
  *app*** opens the sheet on the imported IPA, with **Save**, as it does for SideStore; Install
  then signs with the saved choices without the sheet in between (`Engine.customizeSelectedBuild`,
  `IPACustomizationStore.forInstall(of:)`). An `iloaderx://install` link still shows it first.
- **Expiry widgets and reminders** (1.8.1): the App expiry widget, small, medium and large on
  the Home Screen, round, rectangular and inline on the Lock Screen (`ios-live-activity/ExpiryWidget.swift`).
  The app leaves the dates in the app group it was signed with, which it reads from its own profile
  (`ios-app/ExpirySnapshot.swift`): signed without one, the widgets stay empty and Settings says so.
  Settings › App expiry has the reminders (`ExpiryCenter.swift`), and Settings › Refresh › Refresh in
  the background asks iOS for a processing task when an app has 3 days left or less
  (`BackgroundRefresh.swift`); iOS picks when, and Direct Connection or a loopback has to be on.
- **Tools › Developer portal** (1.8.1): the team's devices, App IDs and app groups, with add,
  delete and each App ID's provisioning profile (`ios-app/PortalView.swift`, `rust-core/src/portal.rs`,
  `si_portal`). A free Apple ID can't take a device off again, and a deleted App ID still counts
  towards its 10 in 7 days.
- **SideStore and AltStore open signed in** (1.8.1, Settings › SideStore, AltStore): iLoader X
  adds a small library of its own to the store it installs, SignInCourier (`signin-courier/`, source
  and build script; the built one is `ios-app/SignInCourier.bin`), and leaves a note in the store's
  container. When the store first opens, the library moves the note into the store's Keychain, marks
  the account active in its database and deletes the note. SideStore, alone or inside LiveContainer, gets
  a developer-portal token, the anisette identity it was issued to and the certificate, **not the
  password**. AltStore, and SideStore builds that don't keep tokens, sign in with the password only:
  iLoader X asks before handing it over, or doesn't with “Hand over the password without asking”. The note holds these secrets until the store is opened, and is thrown away
  unread after 7 days; for SideStore inside LiveContainer it lies in LiveContainer's Documents, which
  the Files app shows. No sign-in is handed over with an imported certificate, nor for a store signed in with another
  Apple ID (`ios-app/StoreSignIn.swift`).
- **The store gets a sign-in of its own** (1.8.2). Until 1.8.1 it was handed iLoader X's, which SideStore 0.7.0 can't
  use: a token works only with the anisette identity it was issued to, one made on this iPhone works in no other app,
  and SideStore sends a server the identity in another form, which makes it another device. Now the install says so
  (**Sign in for SideStore?**), signs in once more through a server on SideStore's list, with an identity made the way
  SideStore shows it, and sets SideStore to that server. Apple sends one more code, the first time only; the next
  installs use the same sign-in while it has a day left. Answer **Not now**, or let it fail, and the app is installed
  all the same and asks for the Apple ID. Madeira gets one too, when anisette is made on this iPhone. An old, plain
  `Account.sideconf`, for which newer SideStore builds ask a “File Password” at every launch, is deleted
  (`Engine.storeSignIn`, `rust-core/src/store_login.rs`). SignInCourier also lies beside SideStore itself now: inside
  LiveContainer, iOS didn't find it in the app's folder and opened SideStore without it. And it keeps SideStore from
  signing itself out at its first launch and after an update. SideStore inside LiveContainer opened signed in on an
  iPhone when siboot X, with the same library, installed it; **from iLoader X it hasn't been tried yet.**
- **SideStore's own sign-in passes too** (1.8.2), for the day it needs one: after **Not now**, or signed out. Apple
  refuses (-29004) nearly every identity made without a serial number shaped like a Mac's, and SideStore says “0” unless
  one is saved under Settings › User Customizations. So the install saves the number of the identity SideStore is given,
  or `C02000000000` when it's given none (SideInstaller's change after 2.7.3). One you saved stays, unless SideStore gets
  a sign-in of its own, which goes with its number; a SideStore opened before that's given nothing is left alone.
  SideStore 0.7.0 throws these settings away in a clean-up at its first launch, so there it carries SignInCourier even
  when it asks for the Apple ID, with a note that holds no account, and the library puts them back. That goes for an
  imported certificate and for Side by Side too, and stops with **Open them signed in** off. A sign-out in SideStore that
  clears the header customizations still clears the number (`SideStoreAnisetteHandoff`, `StoreSignIn.settingsNote`).
  **Not yet run on an iPhone.**
- **Anisette made on this iPhone** (1.8.1, Settings › Anisette Server and Tools › Developer
  portal, off by default): the data Apple asks a Mac for at sign-in, made by **macOS's own ADI daemon**
  instead of a server. iLoader X downloads it from Apple's servers, out of a macOS installer's recovery
  image (one 2 MB block of it), uses it only if its SHA-256 is the expected one, and runs it in an
  x86-64 interpreter of its own (`rust-core/mac-adi`, no JIT; `isideload/src/anisette/macos_adi.rs`).
  Nothing of Apple's is in this repository or in the .ipa. It has an identity and a saved sign-in of
  its own, so the servers' are as they were on going back, and Auto never goes to it. That identity
  works in no other app: with it, SideStore and Madeira aren't handed the sign-in. Confirmed working on an
  iPhone (26 December 2026).
- **Client configuration** (1.8.1, Tools › Developer portal and Settings › Anisette Server): what
  this iPhone's own anisette engine tells Apple it is, with everything SideStore's page of that name has.
  Client info, user agent, device identifier, local user ID, serial number, routing info, language, time
  zone and Xcode version, by hand or as JSON; import and export in SideStore's file format; what an anisette
  server says it is, to look at or to use; and **Reset to defaults**, which puts every value back and leaves
  adi.pb and the sign-ins, as SideStore's. **Reset adi.pb** is under it on both pages, for the engine in use
  (this iPhone's or the servers'): it signs out and clears that anisette identity, and leaves the certificate,
  the saved Apple ID and, unless you say otherwise, the client configuration. A value left empty is iLoader X's own, and one Apple
  couldn't take is refused before it's saved. Another client info, device identifier or local user ID is
  another Mac to Apple, with an identity and a sign-in of its own. A server says itself what it is, so none
  of this reaches a sign-in made through one (`ios-app/AnisetteClient.swift`,
  `isideload/src/anisette/client_config.rs`). Confirmed working on an iPhone.
- **My apps › Delete app** (1.8.1), on a long press, and **Sources check the SHA-256** a source
  gives (`sha256`, as SideStore's do) before an .ipa is kept.
- **Quick refresh** (1.7.5, on by default, Settings › Refresh; as AltStore, SideStore, BariStore
  and siboot X's `quick_refresh`): a refresh renews only the provisioning profiles of the apps it
  can, in seconds, without signing and sending each app again. For each app the App ID with its
  installed bundle ID is looked up and its new profile downloaded; an app group or Increased Memory
  Limit the App ID lost is given back first. The new profile must be for that bundle ID, unexpired,
  grant the app's groups and the capabilities it was signed with, and still allow the certificate
  its current profile allows; misagent then installs them all on one connection. Anything else
  (another certificate, an App ID gone, a profile not installed) is signed again in full, and the
  answer says which apps and why: “SideStore was signed again: it was signed with another
  certificate.” Madeira, which is handed its sign-in on each signing, is always signed in full;
  an app another team signed was skipped, and since 1.7.6 is installed anew beside its old copy
  (below). (`rust-core/src/quick.rs`, `si_quick_profiles`,
  `ios-app/QuickRefresh.swift`, `SideloadedAppsManager.quickRefresh()`,
  `DeviceConnection.installProvisioningProfiles(_:)`). Full screen, siboot X's other new option,
  is for its browser page; iLoader X is a native app with no browser bar, so it has none.
- **Tools › Devices, steadier** (1.7.5, as siboot X's): an iPhone that publishes more than one
  address (Personal Hotspot, a USB link, a second interface) is dialled at the one on this Wi-Fi's
  subnet, or where it answered from, rather than the last one heard, both in Look on this Wi-Fi and
  when an address is asked directly (`NetworkStatus.pickAddress`, `RemotePairingAnswers`); and a
  pairing refused at an iPhone's kept address (another iPhone took it) makes iLoader X look for it
  by its authTag and connect where it is now, keeping the refusal as the answer only when it's
  nowhere else (`Engine.connectOther`). The list was already written under a lock, atomically, and
  each iPhone's port kept with it. Look on this Wi-Fi finds the iPhone next to you again: an
  iPhone's address is the one it answered from when it's one of its own, else the one on this
  Wi-Fi, and never this iPhone's (this iPhone answers the question too, and an address of its own
  given to the other iPhone left it out as this one; `NetworkStatus.pickAddress`). Look on this
  Wi-Fi, and finding a moved iPhone again, also ask the Wi-Fi's broadcast address and every address
  of its subnet one by one, nearest first (a /22 at most), as siboot X does, for a Wi-Fi that drops
  multicast (`NetworkStatus.sweepAddresses`). Each search asks this iPhone first and every address
  also for its list of services, which any Apple device answers, and the log says who answered:
  `Devices: asked N address(es) directly (M not sent), Bonjour found K;` then each address that
  answered with its services (`UnicastMDNS.search`, `UnicastMDNS.whoAnswered`). The other iPhone
  answers while it's unlocked with its screen on; a locked one may not, and the answer says so.
- **siboot X icon** (1.7.5): a third choice in Settings › App Icon ([The icon](#the-icon)).
- **An address on any keypad** (1.7.5): an address is typed on the numbers-and-punctuation
  keyboard, which has a dot in every language (the decimal pad had only a comma in Italian), and a
  comma typed is taken as a dot (`DeviceTargets.typedAddress`).
- **Every Mach-O library is signed** (1.7.6; issue #1, pull request #2 by kzorin52): a library not
  named `*.dylib`, such as Reynard's Gecko engine `Frameworks/XUL`, kept its old signature and the
  app exited at launch. Every file whose header says it's a Mach-O executable, dylib or bundle
  (thin, or fat by its first slice) is now signed, as zsign does; the main executable is still
  signed on its own with the app's entitlements (`rust-core/vendor/apple-codesign-quick`, change 3).
- **Sign with your own certificate** (1.7.6, **Settings › Signing**; the Rust core and the store from
  SideInstaller 2.6): import a `.p12` and the provisioning profile made for it, or the `.zip` they
  came in (the password its readme names is tried first), and installs and refreshes sign with it
  in place of the Apple ID, with nothing asked of Apple: no sign-in, App ID or seven days, until the
  profile or the certificate runs out. As many as you like are kept, and one signs, or the Apple ID;
  the same certificate imported again with a renewed profile takes the earlier one's place. A profile
  for the App Store or another platform, one made for another certificate and an expired pair are
  refused, saying why, and so is SideStore under a profile without its app group, as it wouldn't
  start. The files stay out of backups and the password is in this iPhone's keychain
  (`rust-core/src/identity.rs`, `si_identity_inspect`, `si_sign_ipa_with_identity`,
  `ios-app/ImportedCertificates.swift`, `SigningSettingsView.swift`). It's apart from Tools ›
  Certificates › Import a certificate and from the one siboot X hands over: those are certificates
  the Apple ID signs with.
- **A refresh that can't go over the old app** (1.7.6, as siboot X's): iOS doesn't take an app signed
  by another team as an update, so it's installed anew beside the old copy, without its data, and the
  answer names the old one: “Delete the old copy of Feather.” Refresh all says before it starts which
  apps those are. At the next refresh the new copy is signed over itself, its data kept, and the old
  one is left alone and named until it's deleted. The same when going from the Apple ID to a
  certificate and back; an app of the same team keeps its bundle ID and data. The refresh from
  Shortcuts doesn't ask, and says the same in its report (`RefreshTarget`, `RefreshOutcome.oldCopies`
  and `oldCopiesLine` in `ios-app/AppsView.swift`, `ios-app/AppsShortcuts.swift`).
- **Enable JIT in Shortcuts** (1.7.6): an action that opens an app with JIT on, with the mode picked
  for it on the JIT page, from a Home Screen shortcut or an automation. An app whose JIT iLoader X is
  keeping on is only brought to the front; any other copy already running is quit first
  (`ios-app/JITShortcuts.swift`).
- **Mobile Data Mode through a full-tunnel VPN** (1.7.6): some mihomo (Clash Meta) apps send every
  route through their own tunnel, whatever the profile says, and still hand 10.7.0.1 back
  ([Clash Meta](#in-clash-meta), with the same Loopback.yaml). The
  Airplane Mode popup went by the route alone and waited for ever (“Airplane Mode is on, but Loopback
  isn't connected”); it now asks 10.7.0.1 afresh at each look, as outside Airplane Mode
  (`NetworkStatus.tunnelIsUp`).
- **Fixes from SideInstaller and BariStore** (1.7.6):
  - an install whose answer was lost is looked for on the iPhone, over a new tunnel, and not sent
    again (`DeviceConnection.confirm`);
  - opening the tunnel has a time limit, and Location gives up after three failed sends, saying so;
  - the Apple ID can be changed while a sign-in or a page is loading, without a crash or the old
    account's data, and can't while an app is being signed with it;
  - a cancelled install stops before signing, and so does an imported app that needs a newer iOS;
  - each IPA is unpacked in a folder of its own, deleted once done with;
  - an install link whose IPA address isn't encoded keeps what follows its `&`;
  - a file opened during an install or a refresh is left out, with an alert;
  - Tools › Pairing lists every copy of an app, and a revoked certificate isn't said to have failed
    when only the list didn't reload;
  - the developer disk image's files are checked against its manifest;
  - clearer messages for Apple's error -29004, a connection lost while signing, a sign-in that can't
    reach Apple and a pairing port another app holds.
- **SideInstaller 2.7.0** (1.8.0) merged in the same way, its text saying iLoader X in all ten languages:
  - **a main and a secondary color** in Settings, each with nine presets (iLoader X's garnet first), a hex code
    and the color picker, for buttons, icons, page glow, cards and the Live Activities; a color that can't be read
    is adjusted (`ios-app/AccentPalette.swift`, `AppColor.swift`). The garnet stays the default;
  - **Loopback asked for only where it's needed**, a **Backup connection** group in Settings, the first step
    **Check the connection**, and a note on every page that says what to join or turn on
    (`ios-app/ConnectionNote.swift`). An install waits when the connection goes away, then goes on. All of it is
    written on iLoader X's own Direct Connection, which SideInstaller's replaces with one for Lockdown files only;
  - **Pause to switch VPNs**, for where Apple is only reached through another VPN;
  - **sign-in past error -29004**: a refused anisette identity is replaced, up to six on each of two servers;
    iLoader's anisette server is the first one, and lillq's, offline, comes last;
  - **a wrong pairing code** can be typed again, up to five times, and a right one is no longer refused now and
    then; pairing works on a Wi-Fi that gives only IPv6;
  - **the pairing file goes only to apps known to read it**, not to any custom IPA; the Shortcuts actions that
    hand it over or replace it ask first; its name, and links' secrets, stay out of the log, which starts with the
    version, the iPhone and its iOS;
  - links in an IPA that lead out of the app are left out, malformed IPAs, tweaks and tunnel answers no longer
    crash the app, and iOS 17.4 to 17.x is let in;
  - in Shortcuts, **Is Loopback On** is **Is Backup Connection On**, and **Can iLoader X Connect** is new.
  - Left out: the certificate store and re-signing of the official app, its own release workflow, and its beta
    “Refresh with profiles only”, which iLoader X's Quick refresh already does.
- **SideInstaller 2.7.1** (1.8.1) merged in the same way:
  - **sign-in past error -20970**: the sign-in requests name iLoader X, without which Apple turns down Apple
    IDs that are right (`app_headers` in isideload's `apple_account.rs`);
  - **up to 20 anisette identities** on each of two servers, up from six, as Apple now refuses eleven in twelve;
  - **the message for -20970** no longer says the password is wrong, in all ten languages.
- **Sign-in takes the first identity** (1.8.2): a new anisette identity is made with a serial number shaped like a
  Mac's, as [iloader](https://github.com/nab138/iloader) found, and Apple no longer answers it with -29004. If Apple
  came to refuse that number, the next identities are made without it.
- **Very large sources** (1.8.2): a source with thousands of apps (11,000 in SideInstaller's #280) no longer builds every
  row and reads every icon at full size when Sources opens, which froze the page until iOS closed the app. From
  SideInstaller's fix after 2.7.3.
- **A library whose signature was cut off** by another tool is signed instead of failing the install (1.8.2), as
  [BariStore](https://github.com/barismd/BariStore) 1.7.2 does.
- **SideInstaller 2.7.2** (1.8.2) merged in the same way:
  - **JIT inside LiveContainer** from Tools › JIT and from Shortcuts, **Auto** picks the mode from the app's own code,
    and the developer disk image's download is shown and can be stopped;
  - **Sources**: beta builds, screenshots, a source's apps kept when it can't be reached, and updates told by build and
    marketing version too;
  - **Quick refresh** renews apps whose IPA is gone, never signs one from another build's IPA, and does iLoader X's own
    copy last;
  - **Developer portal**: profiles, renaming, and which app groups and capabilities an App ID has;
  - an install waits for the 2FA code on iOS 26 and later, Location reads more CSV files, and an app opens again after
    Customize takes two libraries out of it.
- **Extensions and App IDs** (1.8.2), as siboot X has them: under Customize, leave out every extension at once, give
  each one an App ID and a profile of its own, or sign a custom app as an App ID the team has already. When iOS
  refuses an app because its extensions share its profile, the install asks which of the two to do and goes on. An
  Apple Watch app inside an IPA is left out, and Customize says so.
- **LiveContainer2 and LiveContainer3** (1.8.2), under Install › Advanced, made from the LiveContainer picked there as
  LiveContainer makes them itself, sharing its apps.
- **Sources › Update all** (1.8.2) downloads every update, checks it, and installs it over the app, its data kept.
- **A 64-bit universal library** (`fat64`) inside an app is signed instead of being left with its old signature (1.8.2).
- **Direct Connection**: install, refresh and the Tools without a loopback VPN, on Wi-Fi or with
  Personal Hotspot on, with a lockdown pairing file made once on a computer (or the Remote pairing file the
  iPhone makes by itself, only if a check has opened a connection with it). It's set up in Tools › Pairing, as in
  siboot X, and confirmed on an iPhone
  ([Direct Connection](#direct-connection-no-vpn); `rust-core/src/direct.rs`, `ios-app/DirectLink.swift`).
- **How to use it**: siboot X in a-Shell or a-Shell mini first (recommended), then iSH and Node.js Lab; rootshell (WebAssembly is off
  in a current one) and Open Minis (gone from the App Store) for where they still run.
- **Removed** what only the official SideInstaller publishes: the
  sideinstaller.net pages, the AltSource (`frizzlem.json`), the DNS profile, and
  the release/signing/Pages workflows. Added `build.yml`, `checks.yml`, `pages.yml` and
  `scripts/update_source.py`.
- **Translations**: every string the app shows is translated in all nine languages (the Turkish
  gaps SideInstaller leaves are filled).
- Internal names that never show (the Rust core, `SideInstallerFFI`, Swift type
  names) are unchanged, so upstream changes merge cleanly.

## Releases

<!-- release:latest:start -->
### Latest: iLoader X 1.8.2 (2026-12-29)

**JIT inside LiveContainer, App IDs and extensions, Update all** (with SideInstaller 2.7.2)

- **Sign-in Apple takes the first time**: a new anisette identity is made with a serial number shaped like a Mac's, as iloader found, and Apple no longer answers -29004. If Apple came to refuse that number, the next are made without it.
- **SideStore can sign in by itself too**: it's set to say a serial number shaped like a Mac's, without which Apple answers its new identities with -29004, and keeps that and its client info through the clean-up of its first launch.
- **SideStore opens signed in for real**, inside LiveContainer too: it gets a sign-in of its own, as it can't use iLoader X's. AltStore's password is asked about before it's handed over, and the old `Account.sideconf` that made SideStore ask for a “File Password” at every launch is deleted.
- **JIT inside LiveContainer** (Tools › JIT, and Shortcuts), and **Auto** picks the mode from the app's own code.
- **Extensions and App IDs** under Customize: leave out every extension, give each its own App ID, or sign as an App ID the team has already. When iOS refuses an app because of its extensions, the install asks what to do and goes on.
- **LiveContainer2 and LiveContainer3** (Install › Advanced), sharing LiveContainer's apps.
- **Sources**: Update all, beta builds, screenshots, a source's apps kept when it can't be reached, and sources with thousands of apps, which froze the page.
- **Quick refresh** renews apps whose IPA is gone, never signs one from another build's IPA, and does iLoader X's own copy last.
- **Developer portal**: profiles, renaming, and which app groups and capabilities an App ID has.
- **Signing**: a library whose signature was cut off by another tool, and a 64-bit universal one (`fat64`), are signed.
- An install waits for the 2FA code on iOS 26 and later, Location reads more CSV files, and an app opens again after Customize takes two libraries out of it.
- **Not yet tried on an iPhone:** this version's changes in iLoader X itself. The library that opens SideStore signed in is siboot X's too, and worked there with SideStore inside LiveContainer.

| File | |
|---|---|
| [`iLoaderX.ipa`](https://github.com/iamgasgass/iLoaderX/releases/download/v1.8.2/iLoaderX.ipa) | SideStore, AltStore, LiveContainer, Sideloadly · 26.3 MB · SHA-256 `06cd28c2ce808faa597b3c6e7ceaba263ba37a72837dcb59bdb2e2abd317bd3a` |
| [`iLoaderX.tipa`](https://github.com/iamgasgass/iLoaderX/releases/download/v1.8.2/iLoaderX.tipa) | TrollStore |

Release page: <https://github.com/iamgasgass/iLoaderX/releases/tag/v1.8.2>
<!-- release:latest:end -->

Each release has `iLoaderX.ipa` and `iLoaderX.tipa`:
<https://github.com/iamgasgass/iLoaderX/releases>.

## Licence

[SideInstaller License](LICENSE.md), © 2026 FrizzleM: non-commercial; source
redistribution with this licence, attribution and the changes listed above. iLoader X
is not sold or monetized in any way.
