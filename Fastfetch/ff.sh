#!/usr/bin/env bash
# Finds its own folder (even through symlinks), so no hardcoded paths.
dir="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"

if [ -n "$KITTY_WINDOW_ID" ] && [ -f "$dir/logo.png" ]; then
  exec fastfetch --logo-type kitty-direct --logo "$dir/logo.png" "$@"
else
  exec fastfetch "$@"   # not in kitty: normal text logo
fi
