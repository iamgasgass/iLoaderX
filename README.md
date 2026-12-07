<div align="center">

<img src="docs/icon.png" alt="iLoader X" width="120" />

# iLoader X

**Install SideStore and LiveContainer directly on your iPhone. No PC required.**

<!-- release:line:start -->
**Version 1.6.1** (2026-12-04) · Bundle ID `com.iamgasgass.iloaderx` · iOS 17.4+ (iOS 27 pairs with itself) · built with Xcode 27.2 / iOS 27.2 SDK
<!-- release:line:end -->

[![Install](https://img.shields.io/badge/Install-iLoader%20X-AC1A32?style=for-the-badge)](https://iamgasgass.github.io/iLoaderX/)
[![Release](https://img.shields.io/github/v/release/iamgasgass/iLoaderX?style=for-the-badge&color=AC1A32)](https://github.com/iamgasgass/iLoaderX/releases/latest)
[![siboot X runs in iSH](https://img.shields.io/badge/siboot%20X%20runs%20in-iSH-orange?style=for-the-badge)](#with-siboot-x-in-ish-recommended)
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
(version 2.4.2, commit `7a8265a`; first forked at 2.1.1, `141d7ee`), redistributed in source form under its
[licence](LICENSE.md). Everything that does the work (on-device pairing,
provisioning, signing and installing SideStore, LiveContainer and other IPAs)
is SideInstaller's; iLoader X gives it its own name, bundle ID, icon and garnet look.

iLoader X is itself a sideloaded app, so something has to install it first. With no computer, on
iOS 27, that is **[siboot X](https://github.com/iamgasgass/sibootX)** (a fork of
[siboot by FrizzleM](https://github.com/FrizzleM/siboot), MIT): one line in
[iSH](https://apps.apple.com/app/id1436902243), a free terminal on the App Store, pairs the iPhone with
itself and installs iLoader X already paired and signing with the same certificate.

**[BariStore by barismd](https://github.com/barismd/BariStore)** (MIT) is the a-Shell and rootshell
engine: siboot X runs on it in a-Shell, and this repository carries **iLoader X for rootshell**
([`rootshell/`](rootshell)), a fork of it (with its fixes up to 1.2.3, `25f161c`) that does the same
in rootshell. A current rootshell has WebAssembly turned off, so it
only runs in rootshell 1.0.17 or earlier.

> [!IMPORTANT]
> iLoader X is **not** the official SideInstaller and is not affiliated with FrizzleM.
> For the original app, go to <https://github.com/FrizzleM/SideInstaller>.
> Problems with this fork belong in this repository's issues, not in SideInstaller's.

> [!NOTE]
> Apple removed Open Minis, the app iLoader X was first installed from (with siboot), from the App
> Store, and a current rootshell has turned WebAssembly off. iLoader X goes on in
> [iSH](https://apps.apple.com/app/id1436902243) with
> [siboot X](#with-siboot-x-in-ish-recommended), the recommended way (or in
> [a-Shell](#with-siboot-x-in-a-shell-or-a-shell-mini)). Still on rootshell 1.0.17 or earlier, or on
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

**Install page: <https://iamgasgass.github.io/iLoaderX/install.html>** — siboot X in iSH (no computer,
recommended) or a-Shell, and the IPA.

| | |
|---|---|
| siboot X in iSH (iOS 27+, recommended) | `wget -qO- https://raw.githubusercontent.com/iamgasgass/sibootX/main/ish/install.sh \| sh` |
| siboot X in a-Shell / a-Shell mini (iOS 27+) | `curl -fsSL https://raw.githubusercontent.com/iamgasgass/sibootX/main/ashell/install.sh \| sh` |
| AltStore / SideStore source | `https://iamgasgass.github.io/iLoaderX/iloaderx.json` |
| Latest IPA (unsigned) | <https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.ipa> |

Then connect [LocalDevVPN](https://apps.apple.com/app/id6755608044), pair (iOS 27
pairs with itself; iOS 17.4 – 26 imports a pairing file made on a computer), sign
in with your Apple ID and install SideStore or LiveContainer from the Install tab.

## How to use it

Every way without a computer needs **iOS 27 or later, Wi-Fi, Developer Mode on** and
[LocalDevVPN](https://apps.apple.com/app/id6755608044) (free, App Store), and your Apple Account (a
free one works).

### With siboot X in iSH (recommended)

[siboot X](https://github.com/iamgasgass/sibootX) runs in [iSH](https://apps.apple.com/app/id1436902243),
a free terminal on the App Store. It pairs the iPhone with itself, signs iLoader X with your own Apple
Account, installs it, and hands it the pairing file and the certificate it signed it with
(`handoff_certificate.p12`, its password beside it), so iLoader X is paired from its first launch and
both sign with one certificate. Pairing and installing are confirmed on an iPhone in iSH (siboot X
1.1.1).

1. **Turn on Developer Mode.** Settings › Privacy & Security › Developer Mode, then restart. Not
   there yet? It appears once siboot X is waiting to pair, so turn it on then.
2. **Connect LocalDevVPN.** On Wi-Fi, open it and tap **Connect**.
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

### With siboot X in a-Shell or a-Shell mini

Connect LocalDevVPN on Wi-Fi, then paste this into [a-Shell](https://apps.apple.com/app/id1473805438)
(or [a-Shell mini](https://apps.apple.com/app/id1543537943)) and press Return:

```sh
curl -fsSL https://raw.githubusercontent.com/iamgasgass/sibootX/main/ashell/install.sh | sh
```

Then as in iSH, from step 5: **Start pairing**, **Pair with siboot X** in Settings, install and open
iLoader X. Keep a-Shell open while siboot X works: iOS stops it in the background.

### In rootshell (outdated)

A current rootshell has WebAssembly turned off, so this works only in **rootshell 1.0.17 or earlier**.
There, **iLoader X for rootshell** ([`rootshell/`](rootshell), a fork of
[BariStore](https://github.com/barismd/BariStore) by barismd, MIT) installs iLoader X paired and with its
certificate:

1. Developer Mode on, LocalDevVPN connected on Wi-Fi.
2. In rootshell's Settings › General, turn on **Location Diary Mode** and **Terminal Notifications**;
   in Settings › Terminal, **Open Links from Programs**. **Allow While Using App** for location and
   **Allow** Local Network when rootshell asks (without it pairing fails with "no route").
3. Paste this into rootshell and press Return; its store opens in Safari, where you pair
   (**Pair with iLoader X** in Settings › Developer Mode), sign in and install **iLoader X**, the first
   app under Featured:

   ```sh
   sh -c "$(curl -fsSL https://iamgasgass.github.io/iLoaderX/install.sh)"
   ```

4. **Open iLoader X** and sign in with the same Apple Account: it is already paired and imports the
   certificate.

| Command | |
|---|---|
| `iloaderx` | Opens the store in Safari. |
| `iloaderx refresh` | Refreshes all apps (iLoader X included), without opening the store. |
| `iloaderx update` | Updates iLoader X for rootshell. |
| `iloaderx log` | Prints the log, to share when something goes wrong. |

Two Shortcuts make it one tap ([how to make them](rootshell/docs/shortcut.md)). siboot X's rootshell
line works in the same rootshell versions. More: [rootshell/README.md](rootshell/README.md).

### In Open Minis (discontinued)

Apple removed [Open Minis](https://apps.apple.com/app/id6759188481) from the App Store. Where it's still
installed (1.16 or later), with LocalDevVPN connected, in its Shell Terminal:

```sh
wget -qO- https://raw.githubusercontent.com/iamgasgass/sibootX/main/minis/install.sh | sh
```

siboot X pairs, signs and installs iLoader X, and hands it the pairing and the certificate, as above.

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
| iOS 27+ in iSH with siboot X | ✅ Recommended: pairing and installing confirmed on an iPhone |
| iOS 27+ in a-Shell or a-Shell mini with siboot X | ✅ Yes |
| iOS 27+ in rootshell 1.0.17 or earlier | ⚠️ Outdated: iLoader X for rootshell or siboot X |
| iOS 27+ in a current rootshell | ❌ No: rootshell turned WebAssembly off |
| iOS 27+ in Open Minis 1.16+ | ⚠️ Discontinued: works only where it is still installed |
| iOS 17.4 – 26 | Install the IPA another way (SideStore, AltStore, LiveContainer, TrollStore); pair with a pairing file made on a computer |

## The icon

Drawn from scratch for iLoader X: a garnet rounded “L” with a download arrow landing on
a tray in the notch. Two looks, each with every appearance iOS asks for; the app's tool
tiles (Apps, My apps, Certificates, Downloads, Entitlements, Location, Pairing, Side by
Side, JIT, Sources, and the custom IPA tile) are drawn in the same glass design
(`tools/icon/tools.mjs`), and the whole app is garnet (`ios-app/Theme.swift`, `AccentColor`).
Every app in the app's lists has its icon: iLoader X, SideStore, LiveContainer, AltStore and
Madeira their own, anything else the custom IPA tile.

**Settings › Icons** switches every tile inside the app to **siboot X**'s look: white glyphs on a
garnet pattern, SideInstaller's original art with its blue turned garnet as siboot X draws it
(`tools/icon/siboot-art/`), and the tiles it never had drawn the same way (`tools/icon/siboot.mjs`).

<img src="docs/icon-variants.png" alt="iLoader X icon variants" width="100%" />

| | Where | Variants |
|---|---|---|
| **Liquid Glass** (primary) | `ios-app/Assets.xcassets/AppIcon.appiconset` | the same artwork as the in-app logo (`AppLogo`): Default, Dark (the in-app dark tile) and Tinted, at every iPhone, iPad, CarPlay and App Store size; iOS 26 derives Clear from it |
| **iOS 6** (alternate) | `ios-app/Assets.xcassets/AppIcon-iOS6.appiconset` | linen backdrop, beveled garnet gel “L”, embossed gunmetal arrow, the gloss arc baked in; every size, plus Dark (chrome arrow on charcoal) and Tinted |

Switch between them in **Settings › App Icon**. The artwork is generated from
code, so it can be regenerated at any size:

```sh
node tools/icon/render.mjs build/icon        # masters + Icon Composer layers + preview sheet (Playwright/Chromium)
python3 tools/icon/build_assets.py build/icon # asset catalog sets (icons, logo, tool tiles), docs/
```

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

Compared with SideInstaller 2.4.2 (`7a8265a`), as its licence asks:

- **Name**: “iLoader X” everywhere the app shows its name, in all ten languages
  (product/target `iLoaderX`, `iLoaderXTests`, `iLoaderXLiveActivity`; the
  pairing name in Settings › Developer Mode and the certificate's machine name
  are “iLoader X”).
- **Identifiers**: bundle ID `com.iamgasgass.iloaderx` (Live Activity
  `.LiveActivity`, tests `.tests`); URL scheme `iloaderx://`; document types
  `com.iamgasgass.iloaderx.ipa` / `.mobiledevicepairing`, plus `.plist` pairing files and
  `.p12` / `.pfx` certificates; keychain service `com.iamgasgass.iloaderx.appleID`. It installs
  beside SideInstaller and shares nothing with it.
- **Icon and look**: new artwork, Liquid Glass primary and iOS 6 alternate (above), the
  in-app logo, the tool tiles, a Settings › App Icon picker (`ios-app/AppIconPicker.swift`)
  and a garnet theme and accent colour throughout.
- **Links**: update banner, Side by Side, problem reports, source-code link and
  terms use `iamgasgass/iLoaderX` and its install page, not FrizzleM's; the official-source
  check points to iamgasgass.github.io/iLoaderX instead of sideinstaller.net.
- **About**: links this fork's source; Support the project opens PayPal.me/iamgasgass (no
  Discord or crypto wallets). Credits, as both licences ask: “Based on SideInstaller by
  FrizzleM” and “Based on BariStore by barismd” under Links, FrizzleM and barismd in Special
  thanks, SideInstaller and BariStore first under Built with; BariStore as siboot X credits it,
  the a-Shell and rootshell engine (siboot X runs on it in a-Shell, iLoader X for rootshell is a
  fork of it); in all ten languages.
- **Install site and source**: `site/` replaces sideinstaller.net and `frizzlem.json`:
  Overview (`index.html`, with the app's Install screen drawn in CSS), Install
  (`install.html`: laid out as sideinstaller.net's install guide, with siboot X in iSH and a-Shell,
  the terms to accept first, a QR code on a computer, and the Shortcuts), Help (`help.html`: revoked certificates, BariStore,
  siboot X, rootshell, Open Minis…), Terms, in English and Italian, dark garnet like the app; the source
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
- **Settings › Appearance**, as siboot X's: System, Light or Dark, and **Black background** (dark
  mode on pure black, for OLED screens). The light look is iLoader X's garnet on a pale rose page,
  with siboot X's colours (`ios-app/Appearance.swift`, `Theme`).
- **iLoader X for rootshell** (`rootshell/`): BariStore (MIT) forked into the project at
  `ec02e6f` and brought up to 1.2.3 (`25f161c`: Local Network asked before pairing, Location
  While Using App, iOS's stops explained). Renamed (`iloaderx` command, `~/.iloaderx`,
  `iloaderx.wasm`, garnet page, “Pair with iLoader X”), with iLoader X first under Featured and
  self-update from this repository's releases. On install it hands iLoader X its pairing
  record and the certificate it signs with (a PBES2 `.p12`, its password in a file beside it
  and in the preferences); the app imports it once signed in
  (`CertManager.importHandedOverCertificate`, trying each password, since iOS can hand back
  a cached one), so the two never revoke each other's. Tested natively and in rootshell's
  runtime by `build.yml` / `checks.yml`, which also put `iloaderx.wasm` (+ `.sha256`) on each
  release; `site/install.sh` is its install line. Its version is the app's (CI checks).
- **BariStore compatibility**: Certificates › **Import a certificate (.p12)** (and `.p12` files
  opened in the app) to sign with BariStore's certificate; **Export for BariStore** writes the
  PBES2/AES-256 archive it imports (`p12::ArchiveFormat::Modern`, `si_cert_export_format`);
  `.plist` pairing files (BariStore's export) open in the app. Tests:
  `reads_a_baristore_export_with_its_password` (an archive made with BariStore's own `pkcs12`)
  and `exports_a_modern_archive_for_baristore`.
- **How to use it**: siboot X in iSH first (recommended), then a-Shell; rootshell (WebAssembly is off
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
### Latest: iLoader X 1.6.1 (2026-12-04)

**JIT, rebuilt to work like StikDebug**

- **LiveContainer**: on an iPhone with TXM (iOS 26+, A15 and later; all on iOS 27) LiveContainer gets the universal calls, as LiveContainer's own universal.js asks of StikDebug. When LiveContainer relaunches itself to open an app, iLoader X finds the new copy and attaches to it, so the app gets its JIT memory.
- **Multitask windows**: every app LiveContainer opens in a multitask window (its own LiveProcess) is found and attached to as well, each with its own session.
- **Stays alive**: during a JIT session iLoader X keeps running behind the app as StikDebug does: silent audio taken back every 2 s, background location and a background task. Allow iLoader X's location for it.
- **Attach**: more tolerant, as StikDebug: an error is tried again once, other answers are gone on from.
- **JIT menu**: Auto, Universal, Legacy, maciOS and Geode. Auto gives known apps their own way and the rest Universal; on an iPhone without TXM every app is attached and let go, with no menu.
- The log tells what the iPhone needs (TXM), each process followed and each JIT region prepared.

Includes 1.6.0's Appearance and SideInstaller 2.4.1.

| File | |
|---|---|
| [`iLoaderX.ipa`](https://github.com/iamgasgass/iLoaderX/releases/download/v1.6.1/iLoaderX.ipa) | SideStore, AltStore, LiveContainer, Sideloadly · 18.4 MB · SHA-256 `ca831d6d6e25775f2d513773fc2f1bb3c1431a913f4f29b74d9d444c0f50d314` |
| [`iLoaderX.tipa`](https://github.com/iamgasgass/iLoaderX/releases/download/v1.6.1/iLoaderX.tipa) | TrollStore |
| [`iloaderx.wasm`](https://github.com/iamgasgass/iLoaderX/releases/download/v1.6.1/iloaderx.wasm) | iLoader X for rootshell (`iloaderx update`) |

Release page: <https://github.com/iamgasgass/iLoaderX/releases/tag/v1.6.1>
<!-- release:latest:end -->

Each release has `iLoaderX.ipa`, `iLoaderX.tipa` and `iloaderx.wasm` (+ `.sha256`):
<https://github.com/iamgasgass/iLoaderX/releases>.

## Licence

[SideInstaller License](LICENSE.md), © 2026 FrizzleM: non-commercial; source
redistribution with this licence, attribution and the changes listed above. iLoader X
is not sold or monetized in any way. iLoader X for rootshell (`rootshell/`) is under BariStore's
[MIT licence](rootshell/LICENSE), with its [third-party notices](rootshell/THIRD_PARTY_NOTICES.md).
