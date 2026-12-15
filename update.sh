#!/bin/bash
# Points a cask at an app's latest GitHub release and fills in its checksum.
# Usage: ./update.sh taskline   (or menuline, crispline, clipline, shotline)
set -euo pipefail
cd "$(dirname "$0")"
APP="$1"
CASK="Casks/$APP.rb"
TAG="$(gh release view -R "tikacrazy/$APP" --json tagName -q .tagName)"
VERSION="${TAG#v}"
NAME="$(tr '[:lower:]' '[:upper:]' <<< "${APP:0:1}")${APP:1}"
URL="https://github.com/tikacrazy/$APP/releases/download/$TAG/$NAME-$VERSION.zip"
SHA="$(curl -fsSL "$URL" | shasum -a 256 | cut -d' ' -f1)"
sed -i '' -E "s/^  version \".*\"/  version \"$VERSION\"/; s/^  sha256 \".*\"/  sha256 \"$SHA\"/" "$CASK"
echo "$CASK → $VERSION ($SHA)"
