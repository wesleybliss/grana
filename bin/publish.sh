#!/usr/bin/env bash
set -euo pipefail

# Resolve repo root (script is in bin/)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$REPO_ROOT"

read -p "Did you update the version before running this? (y/N) " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Creating Google Play App Bundle (release-signed)"

    flutter build appbundle --flavor standard -PrequireReleaseSigning=true

    AAB_PATH="build/app/outputs/bundle/standardRelease/app-standard-release.aab"
    if [ ! -f "$AAB_PATH" ]; then
        echo "ERROR: Expected AAB not found at $AAB_PATH"
        exit 1
    fi

    ABS_PATH="$(cd "$(dirname "$AAB_PATH")" && pwd)/$(basename "$AAB_PATH")"
    echo ""
    echo "AAB generated at:"
    echo "$ABS_PATH"
fi
