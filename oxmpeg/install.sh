#!/bin/sh
# Website helper: fetch and run the canonical oxmpeg installer.
#
# Supports macOS and Linux on ARM64 (aarch64/arm64) and AMD64 (x86_64/amd64).
#
# Usage:
#   curl -fsSL https://hakergeniusz.github.io/oxmpeg/install.sh | sh
#   sh install.sh --dry-run
#   OXMPEG_VERSION=v0.5.0 sh install.sh
#   OXMPEG_INSTALL_DIR=/opt/bin sh install.sh
#
# The real installer (platform detection, release asset selection, SHA-256
# verification, user-scoped install) lives in the oxmpeg repository; this file
# only forwards arguments and environment variables, so it never needs updating.

set -eu

URL="${OXMPEG_INSTALLER_URL:-https://raw.githubusercontent.com/hakergeniusz/oxmpeg/main/install.sh}"
FALLBACK_URL='https://raw.githubusercontent.com/hakergeniusz/oxmpeg/feat/install-script/install.sh'

if ! command -v curl >/dev/null 2>&1; then
    printf 'error: curl is required to download the oxmpeg installer\n' >&2
    exit 1
fi

# Guard the platforms the canonical installer supports before fetching.
os=$(uname -s)
case "$os" in
    Linux|Darwin) ;;
    MINGW*|MSYS*|CYGWIN*)
        printf 'error: Windows is not supported by this shell installer; get the .zip from https://github.com/hakergeniusz/oxmpeg/releases/latest\n' >&2
        exit 1
        ;;
    *)
        printf 'error: unsupported OS: %s (supported: Linux, macOS)\n' "$os" >&2
        exit 1
        ;;
esac

arch=$(uname -m)
case "$arch" in
    x86_64|amd64|aarch64|arm64) ;;
    *)
        printf 'error: unsupported architecture: %s (supported: x86_64/amd64, aarch64/arm64)\n' "$arch" >&2
        exit 1
        ;;
esac

# main/install.sh is the permanent source once the install-script PR lands;
# the branch fallback keeps this forwarder working before that merge.
if curl -fsSI "$URL" >/dev/null 2>&1; then
    src=$URL
elif [ -z "${OXMPEG_INSTALLER_URL:-}" ] && curl -fsSI "$FALLBACK_URL" >/dev/null 2>&1; then
    src=$FALLBACK_URL
else
    printf 'error: could not find the oxmpeg installer at %s\n' "$URL" >&2
    exit 1
fi

_script=$(curl -fsSL "$src") && printf '%s\n' "$_script" | sh -s -- "$@"
