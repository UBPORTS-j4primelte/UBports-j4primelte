#!/bin/bash
set -xe

# Copy halium.config to kernel source if KERNEL_SRC is set
if [ -n "$KERNEL_SRC" ] && [ -f halium.config ]; then
    echo "Copying halium.config to $KERNEL_SRC/arch/arm64/configs/"
    cp halium.config "$KERNEL_SRC/arch/arm64/configs/"
fi

./build/build.sh "$@"
