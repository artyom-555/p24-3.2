#!/usr/bin/env bash
set -euo pipefail
grep -A8 -B2 'flutter_lints:' pubspec.lock
