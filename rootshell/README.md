# iLoader X for rootshell

> [!WARNING]
> **Outdated.** A current rootshell has WebAssembly turned off, so iLoader X for rootshell runs only in
> rootshell 1.0.17 or earlier. Install iLoader X with **[siboot X in iSH](https://github.com/iamgasgass/sibootX#how-to-use-it)**
> instead (the recommended way; [iLoader X's README](../README.md#with-siboot-x-in-ish-recommended)).

The part of iLoader X that runs in [rootshell](https://apps.apple.com/app/id6755794662), an App Store
terminal app: it pairs the iPhone with itself, signs with your Apple ID and installs apps, **iLoader X
first**, with no computer and none of your 3 app slots. Then the iLoader X app takes over, already
paired and signing with the same certificate.

It is a fork of [**BariStore** by barismd](https://github.com/barismd/BariStore) (MIT, forked at `ec02e6f`,
1.2.2, with its fixes up to 1.2.3, `25f161c`): the program, its store page and its design notes ([AGENTS.md](AGENTS.md),
[docs/how-it-works.md](docs/how-it-works.md)) are BariStore's, renamed and coloured for iLoader X.
[LICENSE](LICENSE) is BariStore's MIT licence, kept as it is; third-party notices:
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## Install

**Before you install**, once (iOS 27 or newer):

1. Install [rootshell](https://apps.apple.com/app/id6755794662) and
   [LocalDevVPN](https://apps.apple.com/app/id6755608044) from the App Store.
2. **Developer Mode: On** (Settings › Privacy & Security › Developer Mode, then Restart). Not listed? It
   appears once iLoader X starts pairing.
3. **LocalDevVPN:** on Wi-Fi, open it and tap **Connect**.
4. **rootshell › Settings › General:** Location Diary Mode **On**, Terminal Notifications **On**. When
   rootshell asks for your location, tap **Allow While Using App**: without it iOS stops rootshell, and
   iLoader X in it, seconds after Safari opens (Settings › Privacy & Security › Location Services ›
   rootshell).
5. **rootshell › Settings › Terminal:** Open Links from Programs **On**.
6. **Local Network:** tap **Allow** when rootshell asks (before pairing; without it pairing fails with
   "no route"; turned down: Settings › Privacy & Security › Local Network › rootshell).

**Install:** paste this line into rootshell and press Return (the full setup is also on
[the install page](https://iamgasgass.github.io/iLoaderX/install.html)):

```sh
sh -c "$(curl -fsSL https://iamgasgass.github.io/iLoaderX/install.sh)"
```

It puts `~/bin/iloaderx.wasm` in place, adds the `iloaderx` command to `~/.rootshellrc` and opens the
store in Safari. Pair there (Settings › Privacy & Security › Developer Mode › **Pair with iLoader X**,
then the code that comes as a notification), sign in, and install **iLoader X**, the first app under
Featured.

## Use

> [!TIP]
> **Two Shortcuts make it one tap** ([how to make them](docs/shortcut.md), a minute each):
>
> - **iLoader X** on the Home Screen: **Open Local Shell** (rootshell), Command `iloaderx`. Opens the
>   store in Safari. Optionally **Connect LocalDevVPN** first, so LocalDevVPN needs no tap.
> - **Refresh all**: **Connect LocalDevVPN**, **Wait** 1 second, **Open Local Shell**, Command
>   `iloaderx refresh`. Renews every app without opening the store.

| Command | |
|---|---|
| `iloaderx` | Opens the store in Safari. |
| `iloaderx refresh` | Refreshes all apps (iLoader X included), without opening the store. |
| `iloaderx update` | Updates iLoader X for rootshell (checked against the release's SHA-256). |
| `iloaderx log` | Prints the log, to share when something goes wrong. |

iLoader X for rootshell runs in its rootshell tab and quits after 3 minutes without use, or with **⏻**
on its page.

## What it does

- **No computer, no second device:** pairing, signing and installing happen on the iPhone or iPad itself.
- **None of your 3 app slots:** it runs inside rootshell, an App Store app.
- **Refresh in seconds:** only the profiles are renewed, nothing is signed or uploaded again.
- **JIT with one tap** for emulators and other JIT apps.
- **Sources and updates:** app sources (SideStore/AltStore format), any IPA from Files, one-tap updates,
  beta tracks per app.
- **Your App IDs, your icons:** reuse or type App IDs, keep or drop extensions, Increased Memory Limit,
  any picture as an app's icon.
- **LiveContainer:** send an app or an IPA straight into it.
- **iPhone and iPad with one Apple ID:** export the certificate on one, import it on the other.
- **Works with the other tools:** iLoader X, SideStore, AltStore, LiveContainer and StikDebug get the
  pairing file or the certificate.

More: [Shortcuts](docs/shortcut.md) · [How it works](docs/how-it-works.md)

It lives in `~/.iloaderx` and `~/bin/iloaderx.wasm`, apart from BariStore's `~/.baristore`, so both
can be installed.

## What it adds to BariStore

- **iLoader X first:** Featured opens with iLoader X (from `iamgasgass/iLoaderX`'s releases),
  recommended.
- **Pairing handed over:** after installing iLoader X it writes the pairing record where iLoader X
  keeps its own (`Library/Application Support/rp_pairing_file.plist`), drops the merged file an older
  one left, and names it in iLoader X's preferences, as iLoader X's Side by Side does
  (`install::place_iloaderx_pairing`). iLoader X connects with it from its first launch.
- **One certificate:** it hands iLoader X the certificate it signed iLoader X with
  (`install::place_certificate`: a PBES2/AES-256 `.p12` in Application Support, its password in
  `handoff_certificate.password` beside it and in iLoader X's preferences). iLoader X imports it once its Apple ID is signed in
  (`CertManager.importHandedOverCertificate`), so both sign with one certificate, all a free Apple ID
  has room for, and neither revokes the other's.
- **iLoader X's look:** garnet page, iLoader X's icon, "Pair with iLoader X".

## Build

As BariStore: Rust with `wasm32-wasip1`, Node.js 22 for the tests in rootshell's runtime.

```sh
cargo test
CARGO_TARGET_WASM32_WASIP1_RUNNER="node scripts/rootshell.mjs" cargo test --target wasm32-wasip1 -- \
  --test-threads=1 --skip openssl --skip csr_verifies --skip opens_ours --skip usable_p12 \
  --skip signature_in_one_pass --skip redirects_chunks --skip a_lost_connection --skip shares_a_file \
  --skip signs_and_packs --skip a_big_upload
cargo build --release --target wasm32-wasip1   # → target/wasm32-wasip1/release/iloaderx.wasm
```

`.github/workflows/build.yml` (job `rootshell`) does all three and, on a release, puts `iloaderx.wasm`
and `iloaderx.wasm.sha256` on it next to the app. The version in `Cargo.toml` is the app's
(`project.yml`'s `MARKETING_VERSION`); CI stops when they differ.
