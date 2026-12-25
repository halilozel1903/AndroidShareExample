#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"

launch
tap "Message"
adb shell input text "Hello%sfrom%sAndroid!"
adb shell input keyevent KEYCODE_ESCAPE
sleep 2
shot message "Hello from Android!"
tap "Share"
sleep 4
shot sheet "Hello from Android!"
