#!/bin/bash

set -xeu -o pipefail

# Download once, through a temporary name, so an interrupted download is never taken for a complete one.
function fetch() {
    local url="$1"
    local path="$2"
    if [[ ! -f "$path" ]]; then
        mkdir -p "$(dirname "$path")"
        wget -nv -O "$path.part" "$url"
        mv "$path.part" "$path"
    fi
}

# shellcheck disable=SC2154  # from env.sh
fetch "$SSLC_URL" "$COMPILE"
# shellcheck disable=SC2154  # from env.sh
fetch "$DAT3_URL" "$DAT3"
chmod +x "$COMPILE" "$DAT3"
# shellcheck disable=SC2154  # from env.sh
fetch "$SFALL_URL" "$SFALL_7Z"
