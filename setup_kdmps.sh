#!/usr/bin/env bash
set -e
echo "== KDMPS Gagel setup =="
flutter pub get
if [ ! -d "android" ]; then
  flutter create .
fi

# Try to set applicationId and app_name if files exist
GRADLE="android/app/build.gradle"
MANIFEST="android/app/src/main/AndroidManifest.xml"
STRINGS="android/app/src/main/res/values/strings.xml"

if [ -f "$GRADLE" ]; then
  sed -i.bak 's/applicationId \".*\"/applicationId \"com.kdmps.gagel\"/g' "$GRADLE" || true
fi

if [ -f "$MANIFEST" ]; then
  sed -i.bak 's/package=\"[^\"]*\"/package=\"com.kdmps.gagel\"/g' "$MANIFEST" || true
  sed -i.bak 's/android:label=\"[^\"]*\"/android:label=\"KDMPS Gagel\"/g' "$MANIFEST" || true
fi

if [ -f "$STRINGS" ]; then
  sed -i.bak 's#<string name="app_name">.*</string>#<string name="app_name">KDMPS Gagel</string>#g' "$STRINGS" || true
fi

echo "Done. You can now build: flutter build apk --release"
