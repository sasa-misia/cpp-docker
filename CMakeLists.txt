# Builds one executable for every .cpp file directly inside scripts/ (scripts/foo.cpp -> foo).
cmake_minimum_required(VERSION 3.20...3.31)
project(cpp-dev LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
# GCC-only flags for modules would stop clang-tidy; turn it ON if you write C++ modules
set(CMAKE_CXX_SCAN_FOR_MODULES OFF)

find_package(Boost CONFIG QUIET)

file(GLOB SCRIPT_FILES CONFIGURE_DEPENDS "${CMAKE_SOURCE_DIR}/scripts/*.cpp")
if(NOT SCRIPT_FILES)
    message(STATUS "scripts/ has no .cpp files: building examples/ instead")
    file(GLOB SCRIPT_FILES CONFIGURE_DEPENDS "${CMAKE_SOURCE_DIR}/examples/*.cpp")
endif()

foreach(script ${SCRIPT_FILES})
    get_filename_component(name "${script}" NAME_WE)
    add_executable("${name}" "${script}")
    target_compile_options("${name}" PRIVATE -Wall -Wextra)
    if(Boost_FOUND)
        target_link_libraries("${name}" PRIVATE Boost::headers)
    endif()
endforeach()
