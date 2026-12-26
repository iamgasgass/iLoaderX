#!/bin/bash
# Builds SignInCourier.m, which iLoader X and siboot X add to SideStore and
# AltStore, without Apple's SDK: any clang and LLVM's ld64.lld (18 or later) do,
# on Linux too. What it calls in iOS is declared in stubs/.
#
#   signin-courier/build.sh            writes ios-app/SignInCourier.bin
#   signin-courier/build.sh <file>     writes it there instead
#
# The name ends in .bin so that Xcode copies it as a resource instead of
# linking it. The same source and LLVM version give the same bytes.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
OUT="${1:-../ios-app/SignInCourier.bin}"
CLANG="${CLANG:-clang}"
LD="${LD64:-ld64.lld-18}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

"$CLANG" -target arm64-apple-ios15.0 -nostdinc -isystem stubs/include \
  -isystem "$("$CLANG" -print-resource-dir)/include" \
  -Os -fobjc-arc -fobjc-arc-exceptions -fblocks -fexceptions -fobjc-exceptions -fvisibility=hidden \
  -Wall -Werror -c SignInCourier.m -o "$WORK/courier.o"
"$LD" -arch arm64 -platform_version ios 15.0 18.0 -dylib -fixup_chains -dead_strip -x \
  -install_name @executable_path/Frameworks/SignInCourier.dylib \
  -o "$WORK/courier.dylib" "$WORK/courier.o" \
  stubs/lib/libSystem.tbd stubs/lib/libobjc.tbd stubs/lib/Foundation.tbd stubs/lib/CoreFoundation.tbd \
  stubs/lib/CoreData.tbd stubs/lib/Security.tbd
cp "$WORK/courier.dylib" "$OUT"
echo "SignInCourier: $(wc -c < "$OUT") bytes"
