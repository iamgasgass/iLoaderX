#!/bin/bash
# Holds ios-app/SignInCourier.bin (built by signin-courier/build.sh with LLVM
# and hand-written stubs) against the same source built with Apple's SDK: every
# symbol it takes from iOS has to be one the SDK has, in the library the binary
# looks for it in, or SideStore wouldn't open. Needs a Mac with Xcode.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
OURS="$WORK/ours.dylib" APPLE="$WORK/apple.dylib"
cp ios-app/SignInCourier.bin "$OURS"

xcrun --sdk iphoneos clang -target arm64-apple-ios15.0 -Os -fobjc-arc -fobjc-arc-exceptions -fblocks \
  -fvisibility=hidden -Wall -Werror -dynamiclib -install_name @executable_path/Frameworks/SignInCourier.dylib \
  -framework Foundation -framework CoreData -framework Security -o "$APPLE" signin-courier/SignInCourier.m

# "symbol library", e.g. "_SecItemAdd Security".
imports() { xcrun nm -m -u "$1" | sed -nE 's/.*external (_[^ ]+) \(from ([^)]+)\).*/\1 \2/p' | sort -u; }
imports "$OURS" > "$WORK/ours"
imports "$APPLE" > "$WORK/apple"
[ -s "$WORK/ours" ] && [ -s "$WORK/apple" ] || { echo "Couldn't read the imports."; exit 1; }

# The compilers may differ in which of the Objective-C and C runtimes' helpers
# they call; those are looked up in the SDK itself.
failed=0
SDK="$(xcrun --sdk iphoneos --show-sdk-path)"
while read -r symbol library; do
  grep -qx "$symbol $library" "$WORK/apple" && continue
  if [ "$library" = libobjc ] && grep -qw -- "$symbol" "$SDK/usr/lib/libobjc.A.tbd"; then continue; fi
  if [ "$library" = libSystem ] && grep -rqw -- "$symbol" "$SDK/usr/lib/libSystem.B.tbd" "$SDK/usr/lib/system"; then continue; fi
  echo "✗ $symbol isn't in $library (Apple's build: $(grep "^$symbol " "$WORK/apple" || echo "doesn't use it"))"
  failed=1
done < "$WORK/ours"
[ "$failed" = 0 ] || exit 1

# As a signer does it.
codesign -f -s - "$OURS"
codesign -v "$OURS"
xcrun otool -L "$OURS"
echo "SignInCourier: $(wc -l < "$WORK/ours" | tr -d ' ') imports, all where the iOS SDK has them."
