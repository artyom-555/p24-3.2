#!/usr/bin/env bash
set -euo pipefail
flutter pub get
grep -RniE 'geolocator|project :|implementation' android/app/build.gradle android/app/build.gradle.kts android/settings.gradle || true
