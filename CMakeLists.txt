cmake_minimum_required(VERSION "3.28")

project("cpackexample" VERSION 0.1.0 LANGUAGES CXX)

FIND_PACKAGE(deal.II 9.5 REQUIRED
  HINTS ${DEAL_II_DIR} ../ ../../ $ENV{DEAL_II_DIR}
  )
DEAL_II_INITIALIZE_CACHED_VARIABLES()

# Uses the FindBoost module of CMake
find_package(Boost 1.83 REQUIRED COMPONENTS filesystem)

find_package(yaml-cpp 0.6 REQUIRED)

# Prefer standard install locations via GNUInstallDirs
include(GNUInstallDirs)

# Require modern C++ for all targets
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_library(cpackexamplelib
    filesystem/filesystem.cpp
    fem/fem.cpp
    flatset/flatset.cpp
    yamlParser/yamlParser.cpp
)
add_executable("${PROJECT_NAME}" main.cpp)

target_link_libraries("${PROJECT_NAME}" cpackexamplelib)
target_link_libraries(cpackexamplelib Boost::filesystem ${YAML_CPP_LIBRARIES})

# Public headers for the library (used by consumers)
target_include_directories(cpackexamplelib
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

DEAL_II_SETUP_TARGET("${PROJECT_NAME}")
DEAL_II_SETUP_TARGET(cpackexamplelib)

install(TARGETS "${PROJECT_NAME}"
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

install(TARGETS cpackexamplelib
    EXPORT cpackexampleTargets
    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
)

install(FILES
    fem/fem.hpp
    filesystem/filesystem.hpp
    flatset/flatset.hpp
    yamlParser/yamlParser.hpp
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/cpackexamplelib
)

install(FILES man/cpackexample.1.gz
    DESTINATION ${CMAKE_INSTALL_MANDIR}/man1)


# Separate CPack configuration
list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
include(CPackConfig)