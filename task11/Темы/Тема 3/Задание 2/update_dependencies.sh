#!/usr/bin/env bash
set -euo pipefail
flutter pub get
grep -A4 -n 'shared_preferences:' pubspec.lock || true
flutter pub upgrade
grep -A4 -n 'shared_preferences:' pubspec.lock || true
