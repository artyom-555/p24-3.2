#!/usr/bin/env bash
set -euo pipefail
find lib -type f \( -name '*.g.dart' -o -name '*.freezed.dart' \) -delete
dart run build_runner build --delete-conflicting-outputs
