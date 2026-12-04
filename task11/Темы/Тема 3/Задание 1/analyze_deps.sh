#!/usr/bin/env bash
set -euo pipefail
flutter pub deps --style=compact | tee pub-deps.txt
