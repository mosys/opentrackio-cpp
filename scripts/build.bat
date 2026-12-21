@echo off

@REM SPDX-License-Identifier: Apache-2.0
@REM Copyright 2026 Mo-Sys Solutions

setlocal

set SCRIPT_DIR=%~dp0
set PROJECT_ROOT=%SCRIPT_DIR%..

REM Change to project root
cd /d "%PROJECT_ROOT%"

echo ========================================
echo Building OpenTrackIO C++ Library
echo ========================================
echo.

REM Clean previous build
if exist build (
    echo Removing previous build directory...
    rd /s /q build
)

echo.
echo Configuring Release build...
echo Note: By default builds shared library (DLL). To build static library, add -DBUILD_STATIC_LIBS=ON
cmake -B build/release -G "Visual Studio 17 2022" -A x64 -DCMAKE_BUILD_TYPE=Release
if errorlevel 1 (
    echo Error: Release configuration failed
    exit /b 1
)

echo.
echo Configuring Debug build...
cmake -B build/debug -G "Visual Studio 17 2022" -A x64 -DCMAKE_BUILD_TYPE=Debug
if errorlevel 1 (
    echo Error: Debug configuration failed
    exit /b 1
)

echo.
echo Building Debug configuration...
cmake --build build/debug --config Debug
if errorlevel 1 (
    echo Error: Debug build failed
    exit /b 1
)

echo.
echo Building Release configuration...
cmake --build build/release --config Release
if errorlevel 1 (
    echo Error: Release build failed
    exit /b 1
)

echo.
echo ========================================
echo Build completed successfully!
echo Debug build:   build/debug
echo Release build: build/release
echo ========================================

endlocal

