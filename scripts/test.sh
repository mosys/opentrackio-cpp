#!/bin/bash

# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Mo-Sys Solutions

set -e  # Exit on error

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$SCRIPT_DIR/.."

cd "$PROJECT_ROOT"

echo "========================================"
echo "Building OpenTrackIO C++ Tests"
echo "========================================"
echo

echo "Configuring CMake with tests enabled (building as static library)..."
cmake -B build -DCMAKE_BUILD_TYPE=Debug -DOPENTRACKIO_BUILD_TESTS=ON -DBUILD_STATIC_LIBS=ON

echo
echo "Building tests in Debug mode..."
cmake --build build --target tests

echo
echo "========================================"
echo "Running Tests"
echo "========================================"
echo

./build/tests/tests

echo
echo "========================================"
echo "All tests passed successfully!"
echo "========================================"

