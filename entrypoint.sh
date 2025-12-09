#!/bin/bash
set -e

# 1. Create an internal build directory (hidden from host)
mkdir -p /tmp/build
cd /tmp/build

# 2. Run CMake pointing to the mounted source code
echo "Configuring project..."
cmake /mnt/cpack-exercise

# 3. Build the packages
echo "Building packages..."
make package

# 4. Copy the generated packages back to the host
echo "Copying packages to host..."
cp *.deb *.tar.gz /mnt/cpack-exercise/

echo "Done! Packages are in your host directory."