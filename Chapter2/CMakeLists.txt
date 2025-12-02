cmake_minimum_required(VERSION 3.28.3)
set(PROJECT_NAME OpenXRTutorialChapter2)
project("${PROJECT_NAME}")

# Additional Directories for find_package() to search within.
list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/../cmake")

# Disable system JsonCpp to avoid Ubuntu conflict
set(CMAKE_DISABLE_FIND_PACKAGE_JsonCpp ON)

# For FetchContent_Declare() and FetchContent_MakeAvailable()
include(FetchContent)

# --- Fetch OpenXR-SDK-Source ---
set(BUILD_API_LAYERS
        ON
        CACHE INTERNAL "Use OpenXR layers"
)
set(BUILD_TESTS
        OFF
        CACHE INTERNAL "Build tests"
)

FetchContent_Declare(
    OpenXR
    EXCLUDE_FROM_ALL
    DOWNLOAD_EXTRACT_TIMESTAMP
    URL_HASH MD5=f52248ef83da9134bec2b2d8e0970677
    URL https://github.com/KhronosGroup/OpenXR-SDK-Source/archive/refs/tags/release-1.1.49.tar.gz
    SOURCE_DIR openxr
)

FetchContent_MakeAvailable(OpenXR)

# --- Files ---
set(SOURCES
        "main.cpp"
        "../Common/GraphicsAPI.cpp"
        "../Common/GraphicsAPI_OpenGL.cpp"
        "../Common/OpenXRDebugUtils.cpp"
)

set(HEADERS
        "../Common/DebugOutput.h"
        "../Common/GraphicsAPI.h"
        "../Common/GraphicsAPI_OpenGL.h"
        "../Common/HelperFunctions.h"
        "../Common/OpenXRDebugUtils.h"
        "../Common/OpenXRHelper.h"
)

# --- Build executable ---
add_executable(${PROJECT_NAME} ${SOURCES} ${HEADERS})
add_dependencies(${PROJECT_NAME} XrApiLayer_core_validation)

# Windows debugger env block (skipped on Linux)
if(NOT "${XR_RUNTIME_JSON}" STREQUAL "")
    set_target_properties(
        ${PROJECT_NAME} PROPERTIES VS_DEBUGGER_ENVIRONMENT
                                   "XR_RUNTIME_JSON=${XR_RUNTIME_JSON}"
    )
endif()

# --- Include directories ---
target_include_directories(
    ${PROJECT_NAME}
    PRIVATE
        ../Common/
        "${openxr_SOURCE_DIR}/src/common"
        "${openxr_SOURCE_DIR}/external/include"
)

# --- Link loader ---
target_link_libraries(${PROJECT_NAME} openxr_loader)

# --- Linux windowing option ---
target_compile_definitions(
        ${PROJECT_NAME} PUBLIC XR_TUTORIAL_USE_LINUX_XLIB
)

# --- OpenGL wrapper ---
include(../thirdparty/glwrapper/CMakeLists.txt)
if(TARGET tutorial_glwrapper)
    target_link_libraries(${PROJECT_NAME} tutorial_glwrapper)
    target_compile_definitions(
            ${PROJECT_NAME} PUBLIC XR_TUTORIAL_USE_OPENGL
    )
endif()
