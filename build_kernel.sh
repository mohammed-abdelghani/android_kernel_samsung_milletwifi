#!/bin/bash

# Build kernel for Samsung Galaxy Tab 4 8.0 WiFi (milletwifi / SM-T330)
# This tree is focused on milletwifi only.
#
# Toolchain: expects an ARM cross toolchain. Place it at
#   ./arm-linux-androideabi-4.9/bin/arm-linux-androideabi-
# or export CROSS_COMPILE before running:
#   CROSS_COMPILE=/path/to/toolchain/bin/arm-linux-androideabi- ./build_kernel.sh

set -e

export ARCH=arm

if [ -z "$CROSS_COMPILE" ]; then
    if [ -x "$(pwd)/arm-linux-androideabi-4.9/bin/arm-linux-androideabi-gcc" ]; then
        export CROSS_COMPILE=$(pwd)/arm-linux-androideabi-4.9/bin/arm-linux-androideabi-
    elif command -v arm-linux-androideabi-gcc >/dev/null 2>&1; then
        export CROSS_COMPILE=arm-linux-androideabi-
    else
        echo "ERROR: no ARM toolchain found."
        echo "Place arm-linux-androideabi-4.9 in the project root or set CROSS_COMPILE."
        exit 1
    fi
fi

JOBS=$(nproc 2>/dev/null || echo 4)

mkdir -p output

make -C "$(pwd)" O=output evolution_milletwifi_defconfig
make -j"${JOBS}" -C "$(pwd)" O=output

echo "Build complete. Outputs in output/arch/arm/boot/:"
ls -lh output/arch/arm/boot/zImage output/arch/arm/boot/*.dtb 2>/dev/null
