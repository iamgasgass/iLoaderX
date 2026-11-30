#!/usr/bin/env python3
"""Put a release in README.md, between its release markers.

    VERSION=1.3.0 IPA=build/iLoaderX.ipa NOTES_FILE=notes.md XCODE=27.2 IOS_SDK=27.2 \
        python3 scripts/update_readme.py

Rewrites what sits between
  <!-- release:line:start --> … <!-- release:line:end -->      the line under the title
  <!-- release:latest:start --> … <!-- release:latest:end -->  Releases › Latest
and leaves the rest of the README as it is. build.yml runs it on every
release, with update_source.py, and commits both.
"""
import hashlib
import os
import re
import sys
from datetime import datetime, timezone
from pathlib import Path

REPO = os.environ.get("REPO", "iamgasgass/iLoaderX")
README = Path(os.environ.get("README_FILE", "README.md"))
version = os.environ.get("VERSION", "").strip().lstrip("vV")
ipa = Path(os.environ.get("IPA", "build/iLoaderX.ipa"))
notes_file = os.environ.get("NOTES_FILE")
xcode = os.environ.get("XCODE", "").strip()
sdk = os.environ.get("IOS_SDK", "").strip()
if not version:
    sys.exit("error: VERSION isn't set")
if not ipa.is_file():
    sys.exit(f"error: no IPA at {ipa}")

notes = Path(notes_file).read_text().strip() if notes_file and Path(notes_file).is_file() else ""
notes = notes or f"iLoader X {version}"
# Headings inside the notes sit under "### Latest" in the README.
notes = re.sub(r"^#{1,4} ", "#### ", notes, flags=re.M)
sha = hashlib.sha256(ipa.read_bytes()).hexdigest()
size = ipa.stat().st_size
date = datetime.now(timezone.utc).strftime("%Y-%m-%d")
built = f" · built with Xcode {xcode} / iOS {sdk} SDK" if xcode and sdk else ""
dl = f"https://github.com/{REPO}/releases/download/v{version}"

line = (f"**Version {version}** ({date}) · Bundle ID `com.iamgasgass.iloaderx` · "
        f"iOS 17.4+ (iOS 27 pairs with itself){built}")
latest = f"""### Latest: iLoader X {version} ({date})

{notes}

| File | |
|---|---|
| [`iLoaderX.ipa`]({dl}/iLoaderX.ipa) | SideStore, AltStore, LiveContainer, Sideloadly · {size / 1048576:.1f} MB · SHA-256 `{sha}` |
| [`iLoaderX.tipa`]({dl}/iLoaderX.tipa) | TrollStore |
| [`iloaderx.wasm`]({dl}/iloaderx.wasm) | iLoader X for rootshell (`iloaderx update`) |

Release page: <https://github.com/{REPO}/releases/tag/v{version}>"""


def put(text: str, name: str, body: str) -> str:
    start, end = f"<!-- release:{name}:start -->", f"<!-- release:{name}:end -->"
    pattern = re.compile(re.escape(start) + r".*?" + re.escape(end), re.S)
    if not pattern.search(text):
        sys.exit(f"error: {README} has no {start} … {end}")
    return pattern.sub(lambda _: f"{start}\n{body}\n{end}", text, count=1)


text = README.read_text()
text = put(text, "line", line)
text = put(text, "latest", latest)
README.write_text(text)
print(f"README: iLoader X {version}")
