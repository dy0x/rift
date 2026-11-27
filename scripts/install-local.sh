#!/usr/bin/env bash
# Build this checkout and install it as ~/Applications/Rift.app, signed with a
# local code-signing identity so the Accessibility grant survives rebuilds.
#
#   scripts/install-local.sh            # first "Apple Development" identity in the keychain
#   RIFT_SIGN_IDENTITY=<sha1> scripts/install-local.sh
#
# Does not start, stop or restart Rift.
set -euo pipefail

repo=$(cd "$(dirname "$0")/.." && pwd)
app="${RIFT_APP:-$HOME/Applications/Rift.app}"
bin_dir="${RIFT_BIN_DIR:-$HOME/.local/bin}"

identity="${RIFT_SIGN_IDENTITY:-$(security find-identity -v -p codesigning |
    awk -F'"' '/Apple Development/ { print $2; exit }')}"
if [[ -z "$identity" ]]; then
    echo "No code-signing identity found; set RIFT_SIGN_IDENTITY." >&2
    exit 1
fi

cd "$repo"
cargo build --release --locked --package rift-wm --bin rift --bin rift-cli
version=$(cargo metadata --no-deps --format-version 1 |
    python3 -c 'import json,sys; print(next(p["version"] for p in json.load(sys.stdin)["packages"] if p["name"] == "rift-wm"))')

staging=$(mktemp -d)
trap 'rm -rf "$staging"' EXIT
mkdir -p "$staging/Rift.app/Contents/MacOS"
cp target/release/rift "$staging/Rift.app/Contents/MacOS/rift"
sed "s/@VERSION@/$version/g" assets/Info.plist > "$staging/Rift.app/Contents/Info.plist"
plutil -lint "$staging/Rift.app/Contents/Info.plist" >/dev/null
cp target/release/rift-cli "$staging/rift-cli"

codesign --force --timestamp=none --sign "$identity" \
    --identifier git.acsandmann.rift "$staging/Rift.app"
codesign --force --timestamp=none --sign "$identity" \
    --identifier git.acsandmann.rift.cli "$staging/rift-cli"
codesign --verify --strict "$staging/Rift.app"

mkdir -p "$(dirname "$app")" "$bin_dir"
rm -rf "$app"
mv "$staging/Rift.app" "$app"
install -m 0755 "$staging/rift-cli" "$bin_dir/rift-cli"
# A plain copy would invalidate the bundle signature, so link to it.
ln -sf "$app/Contents/MacOS/rift" "$bin_dir/rift"

echo "Installed $app ($version, $(git rev-parse --short HEAD)) signed by: $identity"
echo "rift and rift-cli are in $bin_dir"
