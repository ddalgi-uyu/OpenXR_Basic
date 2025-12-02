# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file LICENSE.rst or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "/home/pegaai/Desktop/workspace/build/Chapter2/openxr")
  file(MAKE_DIRECTORY "/home/pegaai/Desktop/workspace/build/Chapter2/openxr")
endif()
file(MAKE_DIRECTORY
  "/home/pegaai/Desktop/workspace/build/_deps/openxr-build"
  "/home/pegaai/Desktop/workspace/build/_deps/openxr-subbuild/openxr-populate-prefix"
  "/home/pegaai/Desktop/workspace/build/_deps/openxr-subbuild/openxr-populate-prefix/tmp"
  "/home/pegaai/Desktop/workspace/build/_deps/openxr-subbuild/openxr-populate-prefix/src/openxr-populate-stamp"
  "/home/pegaai/Desktop/workspace/build/_deps/openxr-subbuild/openxr-populate-prefix/src"
  "/home/pegaai/Desktop/workspace/build/_deps/openxr-subbuild/openxr-populate-prefix/src/openxr-populate-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/home/pegaai/Desktop/workspace/build/_deps/openxr-subbuild/openxr-populate-prefix/src/openxr-populate-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/home/pegaai/Desktop/workspace/build/_deps/openxr-subbuild/openxr-populate-prefix/src/openxr-populate-stamp${cfgdir}") # cfgdir has leading slash
endif()
