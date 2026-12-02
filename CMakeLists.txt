cmake_minimum_required(VERSION 4.1.2)
project(ArcadeGames
        VERSION 0.1.0
        LANGUAGES C CXX
)

Set(CMAKE_CXX_STANDARD          17)
Set(CMAKE_CXX_STANDARD_REQUIRED ON)
Set(CMAKE_CXX_EXTENSIONS        OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Put exe file in build/bin
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)

find_package(raylib CONFIG QUIET)
if(NOT raylib_FOUND)
    include(FetchContent)

    set(RAYLIB_DIR "${CMAKE_CURRENT_SOURCE_DIR}/_raylib_cache/raylib-src")
    if(EXISTS "${RAYLIB_DIR}/CMakeLists.txt")
        set(FETCHCONTENT_SOURCE_DIR_RAYLIB "${RAYLIB_DIR}")
    endif()

    FetchContent_Declare(
        raylib
        GIT_REPOSITORY https://github.com/raysan5/raylib.git
        GIT_TAG 6.2
        GIT_SHALLOW TRUE
        SOURCE_DIR "${RAYLIB_DIR}"
    )
    FetchContent_MakeAvailable(raylib)
endif()


add_executable(${PROJECT_NAME} EntryPoint.cpp)
target_link_libraries(${PROJECT_NAME} PRIVATE raylib)

