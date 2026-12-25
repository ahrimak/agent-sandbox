#!/bin/bash
set -eu

SCRIPT_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
source "${SCRIPT_DIR}/env.sh"

container build -t ${IMAGE_NAME}:${VERSION} .
