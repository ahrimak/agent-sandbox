#!/bin/bash
set -eu

SCRIPT_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
source "${SCRIPT_DIR}/env.sh"

if [[ $# -ne 2 ]]; then
	echo "Usage: $0 CONTAINER_NAME MOUNT_PATH" >&2
	exit 1
fi

CONTAINER_NAME="$1"
MOUNT_PATH="$(realpath "${2:-$PWD}")"

if [[ ! -d "$MOUNT_PATH" ]]; then
	echo "Directory not found: ${MOUNT_PATH}" >&2
	exit 1
fi

container create -it \
	--name "${CONTAINER_NAME}" \
	--mount "type=bind,source=${MOUNT_PATH},target=/workspace" \
	--workdir /workspace \
	"${IMAGE_NAME}:${VERSION}"
	
