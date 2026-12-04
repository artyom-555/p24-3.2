#!/usr/bin/env bash
set -euo pipefail
cd android
./gradlew :app:dependencies
./gradlew clean
cd ..
flutter build apk
