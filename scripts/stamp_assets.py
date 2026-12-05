#!/usr/bin/env python3
"""Give the site's shared files addresses that change with their contents.

    python3 scripts/stamp_assets.py _site

Safari keeps assets/site.css, site.js, i18n-it.js and icons.svg for a while,
so a page that changed could load the old styles and script (the install page
did: its new steps drew with the old CSS). Each link to one of them in the
assembled site's .html files gets ?v=<first 10 hex digits of its SHA-256>, so a
changed file is a new address. The files themselves keep their names.
"""
import hashlib
import re
import sys
from pathlib import Path

root = Path(sys.argv[1] if len(sys.argv) > 1 else "_site")
names = ("site.css", "site.js", "i18n-it.js", "icons.svg")
stamps = {n: hashlib.sha256((root / "assets" / n).read_bytes()).hexdigest()[:10]
          for n in names if (root / "assets" / n).is_file()}
link = re.compile(r'assets/(' + "|".join(re.escape(n) for n in stamps) + r')(?=["#])')
for page in root.rglob("*.html"):
    text = page.read_text()
    stamped = link.sub(lambda m: f"assets/{m.group(1)}?v={stamps[m.group(1)]}", text)
    if stamped != text:
        page.write_text(stamped)
print("stamped:", ", ".join(f"{n} {h}" for n, h in stamps.items()))
