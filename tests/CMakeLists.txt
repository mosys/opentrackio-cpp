# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Mo-Sys Solutions

cmake_minimum_required(VERSION 3.25)
project(opentrackio-cpp-tests VERSION 1.0.1 LANGUAGES CXX)
Include(FetchContent)

# Catch 2 test framework
FetchContent_Declare(
  Catch2
  GIT_REPOSITORY https://github.com/catchorg/Catch2.git
  GIT_TAG        v3.5.0
)
set(BUILD_SHARED_LIBS OFF CACHE BOOL "Build libraries as static" FORCE)
FetchContent_MakeAvailable(Catch2)

# OpenSSL - for Curl
FetchContent_Declare(
    ssl_content
    URL "https://github.com/janbar/openssl-cmake/archive/refs/tags/1.1.1w-20250419.tar.gz"
    OVERRIDE_FIND_PACKAGE
)
FetchContent_MakeAvailable(ssl_content)

# Curl - to get the latest examples from OpenTrackIO.org
FetchContent_Declare(
        curl
        URL "https://github.com/curl/curl/archive/refs/tags/curl-8_7_1.tar.gz"
        OVERRIDE_FIND_PACKAGE
)
set(BUILD_SHARED_LIBS OFF CACHE BOOL "Build libraries as static" FORCE)
set(CURL_USE_OPENSSL ON CACHE INTERNAL "Use OpenSSL backend" FORCE)
set(BUILD_CURL_EXE OFF CACHE BOOL "Don't build curl executable" FORCE)
set(BUILD_TESTING OFF CACHE BOOL "Don't build curl tests" FORCE)
option(CMAKE_USE_SCHANNEL "Set to ON to use WINSSL for windows." ON)
FetchContent_MakeAvailable(curl)
find_package(CURL REQUIRED)

# Json
list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_LIST_DIR}/../cmake")
find_package(nlohmann_json REQUIRED)

# Json validator
FetchContent_Declare(nlohmann_json_schema_validator
        GIT_REPOSITORY https://github.com/pboettch/json-schema-validator
        GIT_PROGRESS TRUE
        GIT_SHALLOW TRUE
        GIT_TAG 2.3.0
)
set(nlohmann_json_schema_validator_SHARED_LIBS OFF CACHE BOOL "Build nlohmann_json_schema_validator as a static library" FORCE)
FetchContent_MakeAvailable(nlohmann_json_schema_validator)

# Compile
add_executable(tests
    test.cpp
)
target_compile_features(tests PUBLIC cxx_std_20)
target_include_directories(tests
    PRIVATE
        "${CMAKE_CURRENT_LIST_DIR}/../include"
        "${CMAKE_CURRENT_LIST_DIR}/../external"
)

# IDE
target_sources(tests
    PRIVATE
        test.cpp
        ../include/opentrackio-cpp/OpenTrackIOHelper.h
        ../include/opentrackio-cpp/OpenTrackIOProperties.h
        ../include/opentrackio-cpp/OpenTrackIOSample.h
        ../include/opentrackio-cpp/OpenTrackIOTypes.h
        ../src/OpenTrackIOProperties.cpp
        ../src/OpenTrackIOSample.cpp
)

# Linkage
target_link_libraries(tests
    PRIVATE
        opentrackio-cpp
        Catch2::Catch2WithMain
        ssl
        crypto
        CURL::libcurl
        nlohmann_json_schema_validator
)

if (WIN32)
    # For Windows, we need to link against ws2_32
    target_link_libraries(tests PRIVATE ws2_32.lib)
endif()
