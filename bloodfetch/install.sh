#!/bin/sh
# Website helper: fetch and run the canonical bloodfetch installer.
#
# One-liner:
#   curl -fsSL https://hakergeniusz.github.io/bloodfetch/install.sh | sh
#
# Options are forwarded, e.g.:
#   curl -fsSL https://hakergeniusz.github.io/bloodfetch/install.sh | sh -s -- --prefix "$HOME/.local"
#
# The real installer (source download/build, prefix-only writes, DESTDIR and
# BLOOD_CPU support) lives in the bloodfetch repository; this file only
# forwards arguments and environment variables.

set -eu

URL='https://github.com/hakergeniusz/bloodfetch/raw/refs/heads/main/install.sh'

if ! command -v curl >/dev/null 2>&1; then
    printf 'error: curl is required to download the bloodfetch installer\n' >&2
    exit 1
fi

curl -fsSL "$URL" | sh -s -- "$@"
