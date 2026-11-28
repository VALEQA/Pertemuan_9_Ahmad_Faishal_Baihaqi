#!/usr/bin/env bash
# Build script for Vercel: unduh Flutter SDK (pinned) lalu build web release.
set -euo pipefail

FLUTTER_VERSION="${FLUTTER_VERSION:-3.47.5}"
FLUTTER_HOME="${FLUTTER_HOME:-/tmp/flutter-sdk}"

if [ ! -x "$FLUTTER_HOME/bin/flutter" ]; then
  echo "==> Cloning Flutter $FLUTTER_VERSION"
  rm -rf "$FLUTTER_HOME"
  git clone --depth 1 --branch "$FLUTTER_VERSION" \
    https://github.com/flutter/flutter.git "$FLUTTER_HOME"
fi

export PATH="$FLUTTER_HOME/bin:$PATH"
export PUB_CACHE="${PUB_CACHE:-$HOME/.pub-cache}"

flutter --version
flutter config --enable-web --no-analytics >/dev/null
flutter pub get
flutter build web --release --base-href /
