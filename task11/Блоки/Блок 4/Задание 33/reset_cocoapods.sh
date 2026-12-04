#!/usr/bin/env bash
set -euo pipefail
cd ios
rm -rf Pods Podfile.lock .symlinks
pod cache clean --all
arch -x86_64 pod repo update
arch -x86_64 pod install
