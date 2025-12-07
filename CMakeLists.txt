cmake_minimum_required(VERSION "3.28")

project("cpackexample" VERSION 0.1.0)

include(GNUInstallDirs)

FIND_PACKAGE(deal.II 9.5 REQUIRED
  HINTS ${DEAL_II_DIR} ../ ../../ $ENV{DEAL_II_DIR}
  )
DEAL_II_INITIALIZE_CACHED_VARIABLES()

# Uses the FindBoost module of CMake
find_package(Boost 1.83 COMPONENTS filesystem REQUIRED)

find_package(yaml-cpp 0.6 REQUIRED)

add_library(cpackexamplelib filesystem/filesystem.cpp fem/fem.cpp flatset/flatset.cpp yamlParser/yamlParser.cpp)
add_executable("${PROJECT_NAME}" main.cpp)

target_link_libraries("${PROJECT_NAME}" cpackexamplelib)
target_link_libraries(cpackexamplelib Boost::filesystem ${YAML_CPP_LIBRARIES})

target_include_directories(cpackexamplelib
  PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
    $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/cpackexamplelib>
  )

install(TARGETS "${PROJECT_NAME}" cpackexamplelib
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
  )

install(DIRECTORY fem filesystem flatset yamlParser
  DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/cpackexamplelib
  FILES_MATCHING PATTERN "*.hpp"
  )

install(FILES README.md
  DESTINATION ${CMAKE_INSTALL_DOCDIR}
  )

install(FILES LICENSE
  DESTINATION ${CMAKE_INSTALL_DOCDIR}
  RENAME copyright
  )

install(FILES debian/changelog.Debian.gz
  DESTINATION ${CMAKE_INSTALL_DOCDIR}
  RENAME changelog.Debian.gz
  )

install(FILES docs/cpackexample.1.gz
  DESTINATION ${CMAKE_INSTALL_MANDIR}/man1
  )

DEAL_II_SETUP_TARGET("${PROJECT_NAME}")
DEAL_II_SETUP_TARGET(cpackexamplelib)

include(cmake/CPackConfig.cmake)
