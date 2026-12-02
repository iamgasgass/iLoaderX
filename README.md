<div align="center">

<img src="docs/icon.png" alt="iLoader X" width="120" />

# iLoader X

**Install SideStore and LiveContainer directly on your iPhone. No PC required.**

<!-- release:line:start -->
**Version 1.5.0** (2026-12-02) · Bundle ID `com.iamgasgass.iloaderx` · iOS 17.4+ (iOS 27 pairs with itself) · built with Xcode 27.2 / iOS 27.2 SDK
<!-- release:line:end -->

[![Install](https://img.shields.io/badge/Install-iLoader%20X-AC1A32?style=for-the-badge)](https://iamgasgass.github.io/iLoaderX/)
[![Release](https://img.shields.io/github/v/release/iamgasgass/iLoaderX?style=for-the-badge&color=AC1A32)](https://github.com/iamgasgass/iLoaderX/releases/latest)
[![rootshell](https://img.shields.io/badge/rootshell-iloaderx-AC1A32?style=for-the-badge)](https://iamgasgass.github.io/iLoaderX/install.html#rootshell)
[![Platform](https://img.shields.io/badge/platform-iOS-lightgrey?style=for-the-badge&logo=apple)](#install)
[![License](https://img.shields.io/badge/license-SideInstaller%20License-orange?style=for-the-badge)](LICENSE.md)

</div>

<h3 align="center">
<a href="https://altdirect.app/?url=https://iamgasgass.github.io/iLoaderX/iloaderx.json" target="_blank"><img src="https://altdirect.app/assets/png/AltSource_Blue.png" alt="Add iLoader X's AltSource" width="200"></a>
&nbsp;
<a href="https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.ipa" target="_blank"><img src="https://altdirect.app/assets/png/Download_Blue.png" alt="Download iLoaderX.ipa" width="200"></a>
</h3>

<p align="center"><b>iLoader X</b> installs SideStore and LiveContainer on the iPhone itself.<br>
No computer: <a href="https://iamgasgass.github.io/iLoaderX/install.html">iamgasgass.github.io/iLoaderX</a></p>

---

iLoader X is a fork of **[SideInstaller by FrizzleM](https://github.com/FrizzleM/SideInstaller)**
(version 2.4.0, commit `9427f13`; first forked at 2.1.1, `141d7ee`), redistributed in source form under its
[licence](LICENSE.md). Everything that does the work (on-device pairing,
provisioning, signing and installing SideStore, LiveContainer and other IPAs)
is SideInstaller's; iLoader X gives it its own name, bundle ID, icon and garnet look.

It also carries **iLoader X for rootshell** ([`rootshell/`](rootshell)), a fork of
**[BariStore by barismd](https://github.com/barismd/BariStore)** (MIT, with its fixes up to 1.2.3,
`25f161c`): one line in the App Store app rootshell pairs the iPhone with itself and installs
iLoader X already paired and signing with the same certificate, with no computer at all.

> [!IMPORTANT]
> iLoader X is **not** the official SideInstaller and is not affiliated with FrizzleM.
> For the original app, go to <https://github.com/FrizzleM/SideInstaller>.
> Problems with this fork belong in this repository's issues, not in SideInstaller's.

> [!NOTE]
> Apple removed Open Minis, the app iLoader X was first installed from (with siboot), from the App
> Store. iLoader X goes on in [rootshell](https://apps.apple.com/app/id6755794662) with
> [iLoader X for rootshell](#with-rootshell-recommended). Still on Open Minis?
> [iLoader X with siboot in Open Minis](#with-siboot-in-open-minis).

> [!CAUTION]
> **Only install iLoader X from its official sources.**
>
> This project is open source, which means anyone can fork the code, insert a credential stealer that
> uploads your Apple ID and password to their own server, rebuild it, and redistribute it under the same
> name and icon. A malicious fork looks identical to the real app from the outside.
>
> The **only** builds of iLoader X are published here:
> - **Website:** https://iamgasgass.github.io/iLoaderX/ (with the install line for rootshell and the
>   AltStore / SideStore source `https://iamgasgass.github.io/iLoaderX/iloaderx.json`)
> - **Repository:** https://github.com/iamgasgass/iLoaderX (its
>   [releases](https://github.com/iamgasgass/iLoaderX/releases), built in the open by GitHub Actions)
>
> Do not install iLoader X from any other site, AltStore source, Telegram channel, Discord server,
> app repo, or mirror, no matter how official it looks. Its [licence](LICENSE.md) lets it be shared in
> source form only, with that licence and its credits.

## Install

**Install page: <https://iamgasgass.github.io/iLoaderX/>** — rootshell (no computer, recommended),
the SideStore / AltStore source, LiveContainer, TrollStore or the IPA.

| | |
|---|---|
| rootshell (iOS 27+) | `sh -c "$(curl -fsSL https://iamgasgass.github.io/iLoaderX/install.sh)"` |
| AltStore / SideStore source | `https://iamgasgass.github.io/iLoaderX/iloaderx.json` |
| Latest IPA (unsigned) | <https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.ipa> |

Then connect [LocalDevVPN](https://apps.apple.com/app/id6755608044), pair (iOS 27
pairs with itself; iOS 17.4 – 26 imports a pairing file made on a computer), sign
in with your Apple ID and install SideStore or LiveContainer from the Install tab.

## How to use it

Both ways need **iOS 27 or later, Wi-Fi and Developer Mode on**, and no computer.

### With rootshell (recommended)

**iLoader X for rootshell** ([`rootshell/`](rootshell), a fork of
[BariStore](https://github.com/barismd/BariStore) by barismd, MIT) runs inside
[rootshell](https://apps.apple.com/app/id6755794662), an App Store app: it pairs the iPhone with
itself, signs with your Apple ID and installs iLoader X, already paired and with the certificate it
signed it with, so the two never revoke each other's. No computer, none of your 3 app slots.

1. **Get the apps.** Install rootshell and [LocalDevVPN](https://apps.apple.com/app/id6755608044)
   (free, App Store). On Wi-Fi, open LocalDevVPN and tap **Connect**.
2. **Set up rootshell once.** Settings › General: **Location Diary Mode** and **Terminal
   Notifications** on. Settings › Terminal: **Open Links from Programs** on. When rootshell asks, **Allow While Using App** for location (without it
   iOS stops rootshell seconds after Safari opens) and **Allow** Local Network (before pairing: without it
   pairing fails with "no route"; Settings › Privacy & Security › Local Network › rootshell).
3. **Run iLoader X in rootshell.** Paste and press Return; its store opens in Safari, where you pair
   (Settings › Developer Mode › **Pair with iLoader X**) and sign in:

   ```sh
   sh -c "$(curl -fsSL https://iamgasgass.github.io/iLoaderX/install.sh)"
   ```

4. **Install iLoader X**, the first app under Featured. It is handed the pairing and the certificate.
5. **Open iLoader X** and sign in with the same Apple account: it imports that certificate by itself
   and is already paired. Then **Install SideStore** or **Install SideStore + LiveContainer**.

> [!TIP]
> **Two Shortcuts make it one tap** ([how to make them](rootshell/docs/shortcut.md), a minute each):
>
> - **iLoader X** on the Home Screen: **Open Local Shell** (rootshell), Command `iloaderx`. Opens the
>   store in Safari. Optionally **Connect LocalDevVPN** first, so LocalDevVPN needs no tap.
> - **Refresh all**: **Connect LocalDevVPN**, **Wait** 1 second, **Open Local Shell**, Command
>   `iloaderx refresh`. Renews every app without opening the store.

| Command | |
|---|---|
| `iloaderx` | Opens the store in Safari. |
| `iloaderx refresh` | Refreshes all apps (iLoader X included), without opening the store. |
| `iloaderx update` | Updates iLoader X for rootshell. |
| `iloaderx log` | Prints the log, to share when something goes wrong. |

iLoader X for rootshell runs in its rootshell tab and quits after 3 minutes without use, or with **⏻**
on its page. More: [rootshell/README.md](rootshell/README.md).

Already using BariStore? It installs iLoader X too, from `https://iamgasgass.github.io/iLoaderX/iloaderx.json`
(it checks each IPA's SHA-256). Then in BariStore, Options › Apple ID › Certificates › **Export
BariStore's certificate (.p12)**, open it in iLoader X (or Tools › Certificates › **Import a certificate
(.p12)**) and type the password BariStore shows; the other way round, iLoader X's **Export for
BariStore** writes the AES-256 `.p12` BariStore imports. BariStore's Options › Pairing › **Export
pairing file** opens in iLoader X too.

### With siboot in Open Minis

Apple has removed [Open Minis](https://apps.apple.com/app/id6759188481) from the App Store, so
this works only where it's still installed. In Open Minis' Shell Terminal, with LocalDevVPN
connected:

```sh
wget -qO- https://raw.githubusercontent.com/FrizzleM/siboot/main/minis/install.sh | sh -s -- --ipa https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.ipa
```

`--ipa` makes [siboot](https://github.com/FrizzleM/siboot) (MIT) install iLoader X instead of
SideInstaller; siboot pairs the iPhone, asks for your Apple account and installs it. Ignore its
closing “Open SideInstaller” link. Later: `siboot --ipa <the same URL>`; `siboot developer-mode
[--turn-on]` shows or turns on Developer Mode.

siboot 1.0.0 runs in rootshell too, as a store page in Safari
(`sh -c "$(curl -fsSL https://raw.githubusercontent.com/FrizzleM/siboot/main/rootshell/install.sh)"`).
There, add iLoader X's source (`https://iamgasgass.github.io/iLoaderX/iloaderx.json`) under
**Sources** and **Get** iLoader X, or pick `iLoaderX.ipa` from Files on its Install tab. In rootshell,
[iLoader X for rootshell](#with-rootshell-recommended) is the way that also hands iLoader X its
pairing and certificate.

Already sideloading? Use the [install page](https://iamgasgass.github.io/iLoaderX/install.html):
SideStore / AltStore source, LiveContainer, TrollStore or the plain IPA.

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

Compared with SideInstaller 2.4.0 (`9427f13`), as its licence asks:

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
  thanks, SideInstaller and BariStore first under Built with; in all ten languages.
- **Install site and source**: `site/` replaces sideinstaller.net and `frizzlem.json`:
  Overview (`index.html`, with the app's Install screen drawn in CSS), Install
  (`install.html`: rootshell, Open Minis / siboot, already sideloading, IPA and TrollStore, and
  the two rootshell Shortcuts), Help (`help.html`: revoked certificates, BariStore, rootshell
  pairing, Open Minis…), Terms, in English and Italian, dark garnet like the app; the source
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
- **How to use it**: rootshell first (Open Minis left the App Store), siboot with `--ipa` second.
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
### Latest: iLoader X 1.5.0 (2026-12-02)

**Icons everywhere, and siboot X's look**

- **Every app has its icon**: iLoader X in My apps, SideStore, LiveContainer, AltStore and Madeira by their bundle ID, anything else the new custom IPA tile; in My apps, Sideloaded apps, Pairing and Entitlements.
- **New tiles** in the garnet glass design: My apps and custom IPA (Install menu, Side by Side, sources).
- **Settings › Icons**: switch every tile in the app between iLoader X's garnet glass and **siboot X**'s white glyphs on a garnet pattern, now at full resolution and for every tool. The apps' own icons stay the same.
- Every string translated in all nine languages.

Includes 1.4.0's My apps tab.

| File | |
|---|---|
| [`iLoaderX.ipa`](https://github.com/iamgasgass/iLoaderX/releases/download/v1.5.0/iLoaderX.ipa) | SideStore, AltStore, LiveContainer, Sideloadly · 18.4 MB · SHA-256 `05e51459eb9f87d20434ac00f0f102f9917a5de88f29c6ea62a028d9a695f936` |
| [`iLoaderX.tipa`](https://github.com/iamgasgass/iLoaderX/releases/download/v1.5.0/iLoaderX.tipa) | TrollStore |
| [`iloaderx.wasm`](https://github.com/iamgasgass/iLoaderX/releases/download/v1.5.0/iloaderx.wasm) | iLoader X for rootshell (`iloaderx update`) |

Release page: <https://github.com/iamgasgass/iLoaderX/releases/tag/v1.5.0>
<!-- release:latest:end -->

Each release has `iLoaderX.ipa`, `iLoaderX.tipa` and `iloaderx.wasm` (+ `.sha256`):
<https://github.com/iamgasgass/iLoaderX/releases>.

## Licence

[SideInstaller License](LICENSE.md), © 2026 FrizzleM: non-commercial; source
redistribution with this licence, attribution and the changes listed above. iLoader X
is not sold or monetized in any way. iLoader X for rootshell (`rootshell/`) is under BariStore's
[MIT licence](rootshell/LICENSE), with its [third-party notices](rootshell/THIRD_PARTY_NOTICES.md).
