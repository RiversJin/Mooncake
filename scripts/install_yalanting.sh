#!/bin/bash
set -e

# This script installs yalantinglibs into the current pixi environment.
# It is designed to be run via `pixi run install-yalanting`.

REPO_ROOT=$(pwd)
mkdir -p thirdparties
cd thirdparties

YALANTINGLIBS_VERSION=0.5.6

if [ -d "yalantinglibs-${YALANTINGLIBS_VERSION}" ]; then
    echo "yalantinglibs-${YALANTINGLIBS_VERSION} already exists. Removing for fresh install..."
    rm -rf yalantinglibs-${YALANTINGLIBS_VERSION}
fi

echo "Downloading yalantinglibs ${YALANTINGLIBS_VERSION}..."
wget -q --show-progress -O yalantinglibs.zip https://github.com/alibaba/yalantinglibs/archive/refs/tags/${YALANTINGLIBS_VERSION}.zip
unzip -q yalantinglibs.zip
rm yalantinglibs.zip

cd yalantinglibs-${YALANTINGLIBS_VERSION}
mkdir -p build && cd build

echo "Configuring yalantinglibs..."
# Install to CONDA_PREFIX so it's available in the environment
cmake .. -DBUILD_EXAMPLES=OFF -DBUILD_BENCHMARK=OFF -DBUILD_UNIT_TESTS=OFF -DCMAKE_INSTALL_PREFIX=$CONDA_PREFIX

echo "Building yalantinglibs..."
cmake --build . -j$(nproc)

echo "Installing yalantinglibs..."
cmake --install .

echo "yalantinglibs installed successfully!"
