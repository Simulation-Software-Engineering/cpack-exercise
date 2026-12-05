cmake_minimum_required(VERSION "3.28")

project("cpackexample" VERSION 0.1.0)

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

DEAL_II_SETUP_TARGET("${PROJECT_NAME}")
DEAL_II_SETUP_TARGET(cpackexamplelib)

# Install targets (Task 1)
install(TARGETS "${PROJECT_NAME}" cpackexamplelib
  RUNTIME DESTINATION bin
  LIBRARY DESTINATION lib
  ARCHIVE DESTINATION lib
)

install(FILES
  ${CMAKE_CURRENT_SOURCE_DIR}/fem/fem.hpp
  ${CMAKE_CURRENT_SOURCE_DIR}/filesystem/filesystem.hpp
  ${CMAKE_CURRENT_SOURCE_DIR}/flatset/flatset.hpp
  ${CMAKE_CURRENT_SOURCE_DIR}/yamlParser/yamlParser.hpp
  DESTINATION include/cpackexamplelib
)

# Packaging configuration (Task 2 & 3)
install(FILES LICENSE
  DESTINATION share/doc/cpackexample
  RENAME copyright)
include(cmake/CPackConfig.cmake)
