cmake_minimum_required(VERSION 3.28.3)
set(PROJECT_NAME OpenXRTutorialChapter3)
project("${PROJECT_NAME}")

list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/../cmake")

# --- Use system-installed OpenXR ---
find_package(OpenXR REQUIRED)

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

add_executable(${PROJECT_NAME} ${SOURCES} ${HEADERS})

target_include_directories(${PROJECT_NAME} PRIVATE
    ../Common/
    ${OPENXR_INCLUDE_DIR}
)

target_link_libraries(${PROJECT_NAME} OpenXR::openxr_loader)

target_compile_definitions(${PROJECT_NAME} PUBLIC XR_TUTORIAL_USE_LINUX_XLIB)

include(../thirdparty/glwrapper/CMakeLists.txt)
if (TARGET tutorial_glwrapper)
    target_link_libraries(${PROJECT_NAME} tutorial_glwrapper)
    target_compile_definitions(${PROJECT_NAME} PUBLIC XR_TUTORIAL_USE_OPENGL)
endif()
