#!/usr/bin/env bash
set -euo pipefail
time dart run build_runner build --delete-conflicting-outputs --track-performance
