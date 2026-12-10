#!/bin/bash
set -e
# Build the Polaris ISO using archiso
# Run this inside an Arch Linux environment (VM or container)

PROFILE_DIR="$(cd "$(dirname "$0")" && pwd)"
OUTPUT_DIR="${1:-./output}"

echo "=== Building Polaris 0.1 ISO ==="
echo "Profile: $PROFILE_DIR"
echo "Output: $OUTPUT_DIR"

mkdir -p "$OUTPUT_DIR"

# Clean previous builds
rm -rf work/

# Build
mkarchiso -v -w work -o "$OUTPUT_DIR" "$PROFILE_DIR"

echo "=== ISO built successfully ==="
ls -lh "$OUTPUT_DIR"/*.iso
