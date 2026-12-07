#!/bin/bash

set -xeu -o pipefail

rm -f ./*.zip

# shellcheck source=/dev/null  # doesn't matter, no vars used in this script
source ./extra/env.sh
# env.sh switches the strict mode off before its functions.
set -xeu -o pipefail
./extra/prepare.sh
./extra/buildall.sh
./extra/package.sh
