cmake_minimum_required(VERSION "3.28")

project("cpackexample" VERSION 0.1.0)

FIND_PACKAGE(deal.II 9.5 REQUIRED
  HINTS ${DEAL_II_DIR} ../ ../../ $ENV{DEAL_II_DIR}
  )
DEAL_II_INITIALIZE_CACHED_VARIABLES()

# Uses the FindBoost module of CMake
find_package(Boost 1.83 COMPONENTS filesystem REQUIRED)

find_package(yaml-cpp 0.6 REQUIRED)

include(GNUInstallDirs)

add_library(cpackexamplelib filesystem/filesystem.cpp fem/fem.cpp flatset/flatset.cpp yamlParser/yamlParser.cpp)
add_executable("${PROJECT_NAME}" main.cpp)

target_link_libraries("${PROJECT_NAME}" cpackexamplelib)
target_link_libraries(cpackexamplelib Boost::filesystem ${YAML_CPP_LIBRARIES})

DEAL_II_SETUP_TARGET("${PROJECT_NAME}")
DEAL_II_SETUP_TARGET(cpackexamplelib)

# Installation rules
install(TARGETS "${PROJECT_NAME}" cpackexamplelib
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
  )
install(FILES
  fem/fem.hpp
  filesystem/filesystem.hpp
  flatset/flatset.hpp
  yamlParser/yamlParser.hpp
  DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/cpackexamplelib
  )

# Documentation files shipped with the packages (compressed at configure time)
find_program(GZIP_EXECUTABLE gzip REQUIRED)
execute_process(
  COMMAND ${GZIP_EXECUTABLE} -9 -n -c ${CMAKE_CURRENT_SOURCE_DIR}/debian/changelog
  OUTPUT_FILE ${CMAKE_CURRENT_BINARY_DIR}/changelog.gz
  )
execute_process(
  COMMAND ${GZIP_EXECUTABLE} -9 -n -c ${CMAKE_CURRENT_SOURCE_DIR}/man/cpackexample.1
  OUTPUT_FILE ${CMAKE_CURRENT_BINARY_DIR}/cpackexample.1.gz
  )
install(FILES
  LICENSE
  DESTINATION ${CMAKE_INSTALL_DOCDIR}
  RENAME copyright
  )
install(FILES
  ${CMAKE_CURRENT_BINARY_DIR}/changelog.gz
  DESTINATION ${CMAKE_INSTALL_DOCDIR}
  )
install(FILES
  ${CMAKE_CURRENT_BINARY_DIR}/cpackexample.1.gz
  DESTINATION ${CMAKE_INSTALL_MANDIR}/man1
  )

# Packaging configuration (tar.gz and Debian package)
include(cmake/CPackConfig.cmake)
