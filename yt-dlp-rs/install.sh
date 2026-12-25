#!/bin/sh
# Website helper: fetch and run the canonical yt-dlp-rs installer.
#
# One-liner (Linux/macOS, AMD64/ARM64):
#   curl -fsSL https://hakergeniusz.github.io/yt-dlp-rs/install.sh | sh
#
#   sh install.sh --prefix ~/.local/bin    # any installer flag is forwarded
#   sh install.sh --version v0.6.3
#   sh install.sh --name yt-dlp-rs         # keep an existing Python yt-dlp
#
# The real installer (OS/arch detection, SHA-256 verification, prefix-only
# writes) lives in the yt-dlp-rs repository; this file only forwards args.

set -eu

URL='https://raw.githubusercontent.com/hakergeniusz/yt-dlp-rs/main/install.sh'

if ! command -v curl >/dev/null 2>&1; then
    printf 'error: curl is required to download the yt-dlp-rs installer\n' >&2
    exit 1
fi

curl -fsSL "$URL" | sh -s -- "$@"
