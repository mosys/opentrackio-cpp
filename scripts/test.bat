@echo off

@REM SPDX-License-Identifier: Apache-2.0
@REM Copyright 2026 Mo-Sys Solutions

setlocal

set SCRIPT_DIR=%~dp0
set PROJECT_ROOT=%SCRIPT_DIR%..

cd /d "%PROJECT_ROOT%"

echo ========================================
echo Building OpenTrackIO C++ Tests
echo ========================================
echo.
echo.
echo Configuring CMake with tests enabled (building as static library)...
cmake -B build -G "Visual Studio 17 2022" -A x64 -DOPENTRACKIO_BUILD_TESTS=ON -DBUILD_STATIC_LIBS=ON
if errorlevel 1 (
    echo Error: CMake configuration failed
    exit /b 1
)

echo.
echo Building tests in Debug mode...
cmake --build build --config Debug --target tests
if errorlevel 1 (
    echo Error: Build failed
    exit /b 1
)

echo.
echo ========================================
echo Running Tests
echo ========================================
echo.

REM Run the tests executable
build\tests\Debug\tests.exe
if errorlevel 1 (
    echo.
    echo Tests FAILED
    exit /b 1
)

echo.
echo ========================================
echo All tests passed successfully!
echo ========================================

endlocal

