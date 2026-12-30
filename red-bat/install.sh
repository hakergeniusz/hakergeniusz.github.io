#!/bin/sh
# Website helper: compatibility forwarder for the canonical vesper installer (formerly red-bat).
#
# One-liner (Linux/macOS, amd64/arm64):
#   curl -fsSL https://hakergeniusz.github.io/red-bat/install.sh | sh
#
# The real installer (OS/arch detection, latest release, SHA-256 verification,
# ~/.local/bin install) lives in the red-bat repository; this file only forwards
# arguments and environment variables.

set -eu

URL='https://raw.githubusercontent.com/hakergeniusz/vesper/main/install.sh'

if ! command -v curl >/dev/null 2>&1; then
    printf 'error: curl is required to download the vesper installer\n' >&2
    exit 1
fi

curl -fsSL "$URL" | sh -s -- "$@"
