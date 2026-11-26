#!/usr/bin/env bash
# T3 Foundation Gemstone Project [t3gemstone.org]
# SPDX-License-Identifier: Apache-2.0
#
# Install the firmware files listed in WHENCE into a firmware directory,
# together with WHENCE and the licence files.
#
# Every firmware file in the repository must be listed in WHENCE, so that its
# source, version and licence are always known. The script refuses to install
# anything otherwise.
#
# Usage: ./copy-firmware.sh <destdir>      e.g. <rootfs>/lib/firmware

set -euo pipefail

# sort and comm must agree on the order whatever the user's locale is.
export LC_ALL=C

if [[ $# -ne 1 ]]; then
    echo "usage: $0 <destdir>" >&2
    exit 1
fi

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$1"

mapfile -t files < <(sed -n 's/^File:[[:space:]]*//p' "$SRC/WHENCE" | sort)

missing=()
for f in "${files[@]}"; do
    [[ -f "$SRC/$f" ]] || missing+=("$f")
done
if [[ ${#missing[@]} -gt 0 ]]; then
    printf 'error: listed in WHENCE but missing: %s\n' "${missing[@]}" >&2
    exit 1
fi

# Everything outside hidden directories that is not documentation, a licence
# or this script is a firmware file.
mapfile -t unlisted < <(
    cd "$SRC" && find . -type f -not -path './.*' \
        -not -name README.md -not -name WHENCE -not -name 'LICENCE.*' \
        -not -name copy-firmware.sh |
        sed 's|^\./||' | sort | comm -23 - <(printf '%s\n' "${files[@]}")
)
if [[ ${#unlisted[@]} -gt 0 ]]; then
    printf 'error: not listed in WHENCE: %s\n' "${unlisted[@]}" >&2
    exit 1
fi

for f in "${files[@]}" WHENCE; do
    install -D -m 0644 "$SRC/$f" "$DEST/$f"
done
install -m 0644 "$SRC"/LICENCE.* "$DEST/"

echo "Installed ${#files[@]} firmware files into $DEST"
