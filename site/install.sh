# iLoader X for rootshell (rootshell/ in github.com/iamgasgass/iLoaderX, a fork of
# BariStore by barismd, MIT). In a rootshell tab (its sh runs a script given with -c,
# not one piped to it; rootshell's shell runs no pipeline of programs either):
#   sh -c "$(curl -fsSL https://iamgasgass.github.io/iLoaderX/install.sh)"
# Puts the newest iLoader X in ~/bin/iloaderx.wasm (the newest release, or the
# newest test build while no release has one), the iloaderx command in
# ~/.rootshellrc, and opens the store in Safari. Run it again to update.
cd ~ || exit 1
# rootshell holds this tab's curl and mkdir while iLoader X runs in another tab:
# then only the command is set up.
if [ -f .iloaderx/live ] && [ -f bin/iloaderx.wasm ]; then
  if bin/iloaderx.wasm --join install; then exit 0; fi
fi
[ -d bin ] || mkdir bin
[ -d .iloaderx ] || mkdir .iloaderx
echo "Downloading iLoader X..."
if curl -fsL -o bin/iloaderx.new https://github.com/iamgasgass/iLoaderX/releases/latest/download/iloaderx.wasm; then
  :
else
  # GitHub lists releases by version, newest first.
  curl -fsSL -o .iloaderx/releases.json "https://api.github.com/repos/iamgasgass/iLoaderX/releases?per_page=30" || exit 1
  release=$(grep -o -m 1 'download/v[0-9A-Za-z.-]*/iloaderx.wasm' .iloaderx/releases.json)
  rm -f .iloaderx/releases.json
  if [ -z "$release" ]; then
    echo "No iLoader X build was found on GitHub. Try again later."
    exit 1
  fi
  curl -fsSL -o bin/iloaderx.new "https://github.com/iamgasgass/iLoaderX/releases/$release" || exit 1
fi
mv -f bin/iloaderx.new bin/iloaderx.wasm || exit 1
bin/iloaderx.wasm install || exit 1
. ./.rootshellrc
iloaderx
