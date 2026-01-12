#!/bin/bash

# Installation script for Claude AI CLI
# Fixed common bug patterns: quoted variables, secure temp files, error handling

set -euo pipefail  # Exit on error, undefined variables, and pipe failures

INSTALL_DIR="${HOME}/.local/bin"
TEMP_FILE=$(mktemp)  # Use secure temp file instead of predictable path

# Cleanup temp file on exit
trap 'rm -f "${TEMP_FILE}"' EXIT

echo "Installing Claude AI CLI..."

# Download the CLI with proper error handling
if ! curl -fsSL https://claude.ai/cli/download -o "${TEMP_FILE}"; then
    echo "Error: Failed to download Claude CLI" >&2
    exit 1
fi

# Verify download was successful and file is not empty
if [ ! -s "${TEMP_FILE}" ]; then
    echo "Error: Downloaded file is empty or does not exist" >&2
    exit 1
fi

echo "Download successful"

# Create installation directory
mkdir -p "${INSTALL_DIR}"

# Move file to installation directory
mv "${TEMP_FILE}" "${INSTALL_DIR}/claude"

# Make it executable
chmod +x "${INSTALL_DIR}/claude"

# Add to PATH if not already there
if [[ ":${PATH}:" != *":${INSTALL_DIR}:"* ]]; then
    echo "export PATH=\"\$PATH:${INSTALL_DIR}\"" >> ~/.bashrc
    echo "Added ${INSTALL_DIR} to PATH in ~/.bashrc"
fi

echo "Installation complete!"
