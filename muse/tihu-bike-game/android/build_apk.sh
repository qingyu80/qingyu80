#!/usr/bin/env bash
# Build & sign the 醍醐骑自行车 APK without Gradle, using only the Android SDK
# build-tools (aapt2, d8, zipalign, apksigner) and a JDK.
#
# Required environment:
#   ANDROID_SDK    path to the Android SDK (platforms;android-34, build-tools;34.0.0)
#   KEYSTORE       path to the signing keystore (NEVER commit this file)
#   KEY_ALIAS      key alias inside the keystore
#   KEYSTORE_PASS  keystore/key password (pass via environment, never commit)
# Optional:
#   OUT_APK        output path (default: ./tihu-bike-game.apk next to this script)
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
GAME_DIR="$(dirname "$HERE")"
BUILD="$HERE/build"
BT="$ANDROID_SDK/build-tools/34.0.0"
ANDROID_JAR="$ANDROID_SDK/platforms/android-34/android.jar"
OUT_APK="${OUT_APK:-$HERE/tihu-bike-game.apk}"

: "${ANDROID_SDK:?set ANDROID_SDK}" "${KEYSTORE:?set KEYSTORE}" \
  "${KEY_ALIAS:?set KEY_ALIAS}" "${KEYSTORE_PASS:?set KEYSTORE_PASS}"

rm -rf "$BUILD"
mkdir -p "$BUILD/assets" "$BUILD/classes" "$BUILD/dex"

# 1. Web game + launcher icons
cp "$GAME_DIR/index.html" "$BUILD/assets/index.html"
python3 "$HERE/make_icon.py"

# 2. Compile resources and link the APK skeleton (manifest + res + assets)
"$BT/aapt2" compile --dir "$HERE/app/src/main/res" -o "$BUILD/res.zip"
"$BT/aapt2" link -o "$BUILD/unsigned.apk" \
  -I "$ANDROID_JAR" \
  --manifest "$HERE/app/src/main/AndroidManifest.xml" \
  -A "$BUILD/assets" \
  "$BUILD/res.zip"

# 3. Compile Java -> dex
javac -encoding UTF-8 -source 17 -target 17 -cp "$ANDROID_JAR" -d "$BUILD/classes" \
  "$HERE/app/src/main/java/com/qingyu80/tihubike/MainActivity.java"
"$BT/d8" --lib "$ANDROID_JAR" --output "$BUILD/dex" \
  "$BUILD/classes/com/qingyu80/tihubike/MainActivity.class"

# 4. Add classes.dex, align, sign (v2+v3), verify
(cd "$BUILD/dex" && zip -q "$BUILD/unsigned.apk" classes.dex)
"$BT/zipalign" -f 4 "$BUILD/unsigned.apk" "$BUILD/aligned.apk"
"$BT/apksigner" sign \
  --ks "$KEYSTORE" --ks-key-alias "$KEY_ALIAS" \
  --ks-pass "pass:$KEYSTORE_PASS" --key-pass "pass:$KEYSTORE_PASS" \
  --out "$OUT_APK" "$BUILD/aligned.apk"
"$BT/apksigner" verify --verbose --print-certs "$OUT_APK"
"$BT/aapt2" dump badging "$OUT_APK" | head -5
echo "Signed APK: $OUT_APK"
