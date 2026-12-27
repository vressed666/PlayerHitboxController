#!/bin/sh
# Minimal Gradle launcher. Downloads the pinned distribution when necessary.
set -eu
APP_HOME=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
DIST_URL="https://services.gradle.org/distributions/gradle-8.14.3-bin.zip"
GRADLE_HOME="${GRADLE_USER_HOME:-$HOME/.gradle}/wrapper/manual/gradle-8.14.3"
if [ ! -x "$GRADLE_HOME/bin/gradle" ]; then
  mkdir -p "$(dirname "$GRADLE_HOME")"
  ZIP="$(dirname "$GRADLE_HOME")/gradle-8.14.3-bin.zip"
  echo "Downloading Gradle 8.14.3..."
  curl -fL "$DIST_URL" -o "$ZIP"
  unzip -q -o "$ZIP" -d "$(dirname "$GRADLE_HOME")"
fi
exec "$GRADLE_HOME/bin/gradle" -p "$APP_HOME" "$@"
