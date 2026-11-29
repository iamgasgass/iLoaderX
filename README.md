<div align="center">

<img src="docs/icon.png" alt="iLoader X" width="120" />

# iLoader X

**Install SideStore and LiveContainer directly on your iPhone. No PC required.**

Bundle ID `com.iamgasgass.iloaderx` · iOS 17.4+ (iOS 27 pairs with itself)

[![Install](https://img.shields.io/badge/Install-iLoader%20X-AC1A32?style=for-the-badge)](https://iamgasgass.github.io/iLoaderX/)
[![Release](https://img.shields.io/github/v/release/iamgasgass/iLoaderX?style=for-the-badge&color=AC1A32)](https://github.com/iamgasgass/iLoaderX/releases/latest)
[![License](https://img.shields.io/badge/license-SideInstaller%20License-orange?style=for-the-badge)](LICENSE.md)

</div>

---

iLoader X is a fork of **[SideInstaller by FrizzleM](https://github.com/FrizzleM/SideInstaller)**
(version 2.2.0, commit `08936ec`; first forked at 2.1.1, `141d7ee`), redistributed in source form under its
[licence](LICENSE.md). Everything that does the work (on-device pairing,
provisioning, signing and installing SideStore, LiveContainer and other IPAs)
is SideInstaller's; iLoader X gives it its own name, bundle ID and icon.

> [!IMPORTANT]
> iLoader X is **not** the official SideInstaller and is not affiliated with FrizzleM.
> For the original app, go to <https://github.com/FrizzleM/SideInstaller>.
> Problems with this fork belong in this repository's issues, not in SideInstaller's.

## Install

**Install page: <https://iamgasgass.github.io/iLoaderX/>** — add the source to
SideStore or AltStore, install in LiveContainer or TrollStore, or download the IPA.

| | |
|---|---|
| AltStore / SideStore source | `https://iamgasgass.github.io/iLoaderX/iloaderx.json` |
| Latest IPA (unsigned) | <https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.ipa> |

Then connect [LocalDevVPN](https://apps.apple.com/app/id6755608044), pair (iOS 27
pairs with itself; iOS 17.4 – 26 imports a pairing file made on a computer), sign
in with your Apple ID and install SideStore or LiveContainer from the Install tab.

## How to use it

Both ways need **iOS 27 or later, Wi-Fi and Developer Mode on**, and no computer.

### With rootshell and BariStore (recommended)

[BariStore](https://github.com/barismd/BariStore) (MIT) runs inside
[rootshell](https://apps.apple.com/app/id6755794662), an App Store app, and pairs, signs and
installs on the iPhone itself. It installs iLoader X from iLoader X's source and keeps it
refreshed, and iLoader X signs with BariStore's certificate, so neither revokes the other's.

1. **Get the apps.** Install rootshell and [LocalDevVPN](https://apps.apple.com/app/id6755608044)
   (free, App Store). On Wi-Fi, open LocalDevVPN and tap **Connect**.
2. **Set up rootshell once.** Settings › General: **Location Diary Mode** and **Terminal
   Notifications** on. Settings › Terminal: **Open Links from Programs** on. **Allow** Local Network.
3. **Install BariStore.** Paste into rootshell and press Return; the store opens in Safari, where
   you pair (Settings › Developer Mode › Pair with BariStore) and sign in:

   ```sh
   sh -c "$(curl -fsSL https://barismd.github.io/BariStore/install.sh)"
   ```

4. **Install iLoader X.** In BariStore: **Sources** (top of Featured) › Add a source:
   `https://iamgasgass.github.io/iLoaderX/iloaderx.json` › **Add source**, then install iLoader X
   from Featured. BariStore checks the download against the source's SHA-256.
5. **Share one certificate.** A free Apple ID has room for one development certificate. In
   BariStore, Options › Apple ID › Certificates › **Export BariStore's certificate (.p12)**, share
   it to iLoader X (or iLoader X › Tools › Certificates › **Import a certificate (.p12)**) and type
   the password BariStore shows.
6. **Open iLoader X.** With LocalDevVPN connected it pairs the iPhone with itself, or open
   BariStore's Options › Pairing › **Export pairing file** in iLoader X to skip that. Then tap
   **Install SideStore** or **Install SideStore + LiveContainer**.

BariStore refreshes iLoader X with your other apps (**Refresh all**, or `baristore refresh` in
rootshell). The other way round, iLoader X › Tools › Certificates › Export › **Export for
BariStore** writes the AES-256 `.p12` BariStore imports (it refuses the triple-DES one other tools
read).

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

Already sideloading? Use the [install page](https://iamgasgass.github.io/iLoaderX/install.html):
SideStore / AltStore source, LiveContainer, TrollStore or the plain IPA.

## The icon

Drawn from scratch for iLoader X: a garnet rounded “L” with a download arrow landing on
a tray in the notch. Two looks, each with every appearance iOS asks for; the app's tool
tiles (Apps, Certificates, Downloads, Entitlements, Location, Pairing, Side by Side,
JIT, Sources) are
drawn in the same glass design (`tools/icon/tools.mjs`), and the whole app is garnet
(`ios-app/Theme.swift`, `AccentColor`):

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
| push of a tag `v1.0.0` | the same, plus release `v1.0.0` with both files, the AltStore/SideStore source updated and the install page redeployed |
| Actions › Build IPA › Run workflow | the same from the branch you pick; tick **release** (with a version and notes) to publish |

The Xcode step lists every Xcode on the runner, picks 27.2 and fails if the iOS SDK isn't 27.2;
the repository variables `ILOADERX_XCODE` and `ILOADERX_IOS_SDK` change them (e.g. to a newer
27.x when GitHub adds it). `checks.yml` (Rust tests, simulator build, translations) runs on the same
image; `pages.yml` publishes `site/` to GitHub Pages (Settings › Pages › Source: **GitHub Actions**).

## What this fork changes

Compared with SideInstaller 2.2.0 (`08936ec`), as its licence asks:

- **Name**: “iLoader X” everywhere the app shows its name, in all ten languages
  (product/target `iLoaderX`, `iLoaderXTests`, `iLoaderXLiveActivity`; the
  pairing name in Settings › Developer Mode and the certificate's machine name
  are “iLoader X”).
- **Identifiers**: bundle ID `com.iamgasgass.iloaderx` (Live Activity
  `.LiveActivity`, tests `.tests`); URL scheme `iloaderx://`; document types
  `com.iamgasgass.iloaderx.ipa` / `.mobiledevicepairing`; keychain service
  `com.iamgasgass.iloaderx.appleID`. It installs beside SideInstaller and shares
  nothing with it.
- **Icon**: new artwork, Liquid Glass primary and iOS 6 alternate (above), the
  in-app logo, and a Settings › App Icon picker (`ios-app/AppIconPicker.swift`).
- **Links**: update banner, Side by Side, problem reports, source-code link and
  terms use `iamgasgass/iLoaderX` and its install page, not FrizzleM's.
- **Official-source check**: points to iamgasgass.github.io/iLoaderX instead of
  sideinstaller.net.
- **Install site and source**: `site/` replaces sideinstaller.net and `frizzlem.json`:
  Overview (`index.html`, with the app's Install screen drawn in CSS), Install
  (`install.html`: siboot, SideStore/AltStore/LiveContainer, IPA and TrollStore), Help
  (`help.html`), Terms, in English and Italian, dark garnet like the app; written for
  iLoader X (`assets/site.css`, `assets/site.js`), plus the source `iloaderx.json`.
- **About**: Support the project opens PayPal.me/iamgasgass (no Discord or crypto
  wallets); FrizzleM in Special thanks, SideInstaller first under Built with.
- **About**: links this fork's source and credits SideInstaller by FrizzleM.
- **SideInstaller 2.2.0** (JIT, Sources, Shortcuts, ARMSX3 pairing, a current Mac for
  sign-in) merged in with all of the above kept: its default source is iLoader X's
  (`site/iloaderx.json`), its links are `iloaderx://`, and its JIT and Sources tiles are
  redrawn in the garnet glass design.
- **How to use it**: rootshell + BariStore first (Open Minis left the App Store), siboot with
  `--ipa` second.
- **BariStore compatibility**: Certificates › **Import a certificate (.p12)** (and `.p12` files
  opened in the app) to sign with BariStore's certificate; **Export for BariStore** writes the
  PBES2/AES-256 archive it imports (`p12::ArchiveFormat::Modern`, `si_cert_export_format`);
  `.plist` pairing files (BariStore's export) open in the app; the source carries each IPA's
  SHA-256, which BariStore checks. Tests: `reads_a_baristore_export_with_its_password` (an archive
  made with BariStore's own `pkcs12`) and `exports_a_modern_archive_for_baristore`.
- **Removed** what only the official SideInstaller publishes: the
  sideinstaller.net pages, the AltSource (`frizzlem.json`), the DNS profile, and
  the release/signing/Pages workflows. Added `build.yml`, `pages.yml` and
  `scripts/update_source.py`.
- Internal names that never show (the Rust core, `SideInstallerFFI`, Swift type
  names) are unchanged, so upstream changes merge cleanly.

## Licence

[SideInstaller License](LICENSE.md), © 2026 FrizzleM: non-commercial; source
redistribution with this licence, attribution and the changes listed above. iLoader X
is not sold or monetized in any way.
