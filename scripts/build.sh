#!/bin/bash

# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Mo-Sys Solutions

set -e  # Exit on error

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$SCRIPT_DIR/.."

cd "$PROJECT_ROOT"

echo "========================================"
echo "Building OpenTrackIO C++ Library"
echo "========================================"
echo

# Clean previous build
if [ -d "build" ]; then
    echo "Removing previous build directory..."
    rm -rf build
fi

echo
echo "Configuring Release build..."
echo "Note: By default builds shared library. To build static library, add -DBUILD_STATIC_LIBS=ON"
cmake -B build/release -DCMAKE_BUILD_TYPE=Release

echo
echo "Building Release configuration..."
cmake --build build/release

echo
echo "Configuring Debug build..."
cmake -B build/debug -DCMAKE_BUILD_TYPE=Debug

echo
echo "Building Debug configuration..."
cmake --build build/debug

echo
echo "========================================"
echo "Build completed successfully!"
echo "Debug build:   build/debug"
echo "Release build: build/release"
echo "========================================"

