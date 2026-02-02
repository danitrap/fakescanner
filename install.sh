#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}/.local/bin"
TARGET_PATH="${TARGET_DIR}/fakescanner"

mkdir -p "${TARGET_DIR}"
cp "${SCRIPT_DIR}/fakescanner.sh" "${TARGET_PATH}"
chmod +x "${TARGET_PATH}"

echo "Installed: ${TARGET_PATH}"
echo "Make sure ${TARGET_DIR} is in your PATH."
