# iLoader X for rootshell

The part of iLoader X that runs in [rootshell](https://apps.apple.com/app/id6755794662), an App Store
terminal app: it pairs the iPhone with itself, signs with your Apple ID and installs apps, **iLoader X
first**, with no computer and none of your 3 app slots. Then the iLoader X app takes over, already
paired and signing with the same certificate.

It is a fork of [**BariStore** by barismd](https://github.com/barismd/BariStore) (MIT, at `ec02e6f`,
version 1.2.2): the program, its store page and its design notes ([AGENTS.md](AGENTS.md),
[docs/how-it-works.md](docs/how-it-works.md)) are BariStore's, renamed and coloured for iLoader X.
[LICENSE](LICENSE) is BariStore's MIT licence, kept as it is; third-party notices:
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## Install

In rootshell (iOS 27 or later, Wi-Fi, LocalDevVPN connected; the full setup is on
[the install page](https://iamgasgass.github.io/iLoaderX/install.html)):

```sh
sh -c "$(curl -fsSL https://iamgasgass.github.io/iLoaderX/install.sh)"
```

It puts `~/bin/iloaderx.wasm` in place, adds the `iloaderx` command to `~/.rootshellrc` and opens the
store in Safari. Allow rootshell **Local Network** (pairing fails with "no route" without it) and
Location **While Using the App**, and start it with rootshell in front. Pair (Settings › Privacy & Security › Developer Mode › **Pair with iLoader X**), sign
in, and install **iLoader X**, the first app under Featured.

| Command | |
|---|---|
| `iloaderx` | Opens the store in Safari. |
| `iloaderx refresh` | Refreshes all apps (iLoader X included), without opening the store. |
| `iloaderx update` | Updates this tool from iLoader X's releases (checked against their SHA-256). |
| `iloaderx log` | Prints the log. |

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
  (`install::place_certificate`: a PBES2/AES-256 `.p12` in Application Support and its password in
  iLoader X's preferences). iLoader X imports it once its Apple ID is signed in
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
