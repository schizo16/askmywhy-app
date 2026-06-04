#!/usr/bin/env bash
# fix_appauth_build.sh
#
# flutter_appauth plugin pins compileSdkVersion=31 in its android/build.gradle,
# but its transitive AndroidX dependencies (via net.openid:appauth:0.11.1)
# require compileSdk 34+. This script patches the cached plugin file to use
# compileSdk 36 instead.
#
# Run this before `flutter build apk --debug` or `flutter build apk --release`.
# Must be re-run after `flutter pub cache clean` or changing flutter_appauth version.
#
# Usage: ./tools/fix_appauth_build.sh

set -euo pipefail

APP_NAME="flutter_appauth"
PATCHED="compileSdkVersion 36"
ORIGINAL="compileSdkVersion 31"

FILES=$(find ~/.pub-cache -path "*/${APP_NAME}*/android/build.gradle" -type f 2>/dev/null || true)

if [ -z "$FILES" ]; then
  echo "[fix_appauth] No ${APP_NAME} build.gradle found in pub cache."
  echo "[fix_appauth] Has 'flutter pub get' been run?"
  exit 1
fi

for F in $FILES; do
  CURRENT=$(grep -o "compileSdkVersion [0-9]*" "$F" | head -1 || echo "")
  if [ "$CURRENT" = "$PATCHED" ]; then
    echo "[fix_appauth] ✅ Already patched: $F"
  elif [ "$CURRENT" = "$ORIGINAL" ]; then
    sed -i 's/compileSdkVersion 31/compileSdkVersion 36/' "$F"
    echo "[fix_appauth] ✅ Patched: $F"
  else
    echo "[fix_appauth] ⚠️  Unknown compileSdk '$CURRENT' in $F — skipping"
  fi
done

echo "[fix_appauth] Done."
