cmake_minimum_required(VERSION "3.28")

project("cpackexample" VERSION 0.1.0)

# --- Find Dependencies ---
FIND_PACKAGE(deal.II 9.5 REQUIRED
  HINTS ${DEAL_II_DIR} ../ ../../ $ENV{DEAL_II_DIR}
  )
DEAL_II_INITIALIZE_CACHED_VARIABLES()

# Uses the FindBoost module of CMake
find_package(Boost 1.83 COMPONENTS filesystem REQUIRED)

find_package(yaml-cpp 0.6 REQUIRED)

# --- Define Targets ---
add_library(cpackexamplelib filesystem/filesystem.cpp fem/fem.cpp flatset/flatset.cpp yamlParser/yamlParser.cpp)
add_executable("${PROJECT_NAME}" main.cpp)

# --- Link Libraries ---
target_link_libraries("${PROJECT_NAME}" cpackexamplelib)
target_link_libraries(cpackexamplelib Boost::filesystem ${YAML_CPP_LIBRARIES})

# --- Configure Deal.II ---
DEAL_II_SETUP_TARGET("${PROJECT_NAME}")
DEAL_II_SETUP_TARGET(cpackexamplelib)

# --- 1. Add Install Target to CMake Configuration ---

# Install the executable to <prefix>/bin
install(TARGETS "${PROJECT_NAME}" RUNTIME DESTINATION bin)

# Install the library to <prefix>/lib
# We specify both ARCHIVE (static libs) and LIBRARY (shared libs) to be safe
install(TARGETS cpackexamplelib 
    LIBRARY DESTINATION lib 
    ARCHIVE DESTINATION lib
)

# Install header files to <prefix>/include/cpackexamplelib
install(FILES 
    fem/fem.hpp
    filesystem/filesystem.hpp
    flatset/flatset.hpp
    yamlParser/yamlParser.hpp
    DESTINATION include/cpackexamplelib
)

# --- 2. Add CPack Configuration ---
include(cmake/CPackConfig.cmake)
include(CPack)