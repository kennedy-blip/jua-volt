#!/usr/bin/env bash
set -euo pipefail
FLUTTER_DIR="${TMPDIR:-/tmp}/flutter"
if [ ! -x "$FLUTTER_DIR/bin/flutter" ]; then
  git clone --depth 1 --branch stable https://github.com/flutter/flutter.git "$FLUTTER_DIR"
fi
export PATH="$FLUTTER_DIR/bin:$PATH"
flutter --version
flutter precache --web
flutter create --platforms=web --project-name juavolt .
flutter pub get
flutter build web --wasm
