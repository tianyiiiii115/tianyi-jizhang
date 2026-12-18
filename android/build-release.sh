#!/usr/bin/env bash
set -euo pipefail

ANDROID_HOME="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
if [[ -z "$ANDROID_HOME" ]]; then
  echo "Set ANDROID_HOME or ANDROID_SDK_ROOT to an Android SDK." >&2
  exit 1
fi

PLATFORM="${ANDROID_PLATFORM:-android-35}"
BUILD_TOOLS_VERSION="${ANDROID_BUILD_TOOLS_VERSION:-35.0.0}"
SDK_PLATFORM="$ANDROID_HOME/platforms/$PLATFORM"
BUILD_TOOLS="$ANDROID_HOME/build-tools/$BUILD_TOOLS_VERSION"
BUILD_DIR="$(cd "$(dirname "$0")" && pwd)/build"
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

for tool in aapt d8 zipalign apksigner; do
  if [[ ! -x "$BUILD_TOOLS/$tool" ]]; then
    echo "Missing Android build tool: $BUILD_TOOLS/$tool" >&2
    exit 1
  fi
done
if ! command -v zip >/dev/null 2>&1; then
  echo "Missing zip utility." >&2
  exit 1
fi
if [[ ! -f "$SDK_PLATFORM/android.jar" ]]; then
  echo "Missing Android platform: $SDK_PLATFORM/android.jar" >&2
  exit 1
fi

rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR/classes" "$BUILD_DIR/dex" "$BUILD_DIR/assets" "$BUILD_DIR/res/drawable"
cp "$PROJECT_DIR/../index.html" "$PROJECT_DIR/../privacy-policy.html" \
  "$PROJECT_DIR/../manifest.webmanifest" "$PROJECT_DIR/../sw.js" \
  "$PROJECT_DIR/../icon.svg" "$PROJECT_DIR/../icon-192.png" "$PROJECT_DIR/../icon-512.png" \
  "$BUILD_DIR/assets/"
cp "$PROJECT_DIR/../icon-192.png" "$BUILD_DIR/res/drawable/icon.png"

javac --release 8 -classpath "$SDK_PLATFORM/android.jar" \
  -d "$BUILD_DIR/classes" "$PROJECT_DIR/src/com/tianyii/jizhang/MainActivity.java"
mapfile -d '' CLASS_FILES < <(find "$BUILD_DIR/classes" -name '*.class' -print0)
"$BUILD_TOOLS/d8" --lib "$SDK_PLATFORM/android.jar" --min-api 23 \
  --output "$BUILD_DIR/dex" "${CLASS_FILES[@]}"
"$BUILD_TOOLS/aapt" package -f \
  -M "$PROJECT_DIR/AndroidManifest.xml" \
  -I "$SDK_PLATFORM/android.jar" \
  -S "$BUILD_DIR/res" \
  -A "$BUILD_DIR/assets" \
  -F "$BUILD_DIR/unsigned.apk"
(
  cd "$BUILD_DIR/dex"
  zip -q "$BUILD_DIR/unsigned.apk" classes.dex
)
"$BUILD_TOOLS/zipalign" -f 4 "$BUILD_DIR/unsigned.apk" "$BUILD_DIR/aligned.apk"
echo "Unsigned APK: $BUILD_DIR/aligned.apk"
