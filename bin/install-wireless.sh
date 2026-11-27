#!/bin/bash

# Note: the cut delimiter is actually a tab here
device=$(adb devices | grep -iE '_tcp|100\.' | cut -d '	' -f1)

if [[ -z "$device" ]]; then
    echo "No wireless device connected"
    echo "Result: $device"
    exit 1
fi

echo "Installing to: $device"

flutter build apk --release --flavor standard && \
    adb -s "$device" install build/app/outputs/flutter-apk/app-standard-release.apk
