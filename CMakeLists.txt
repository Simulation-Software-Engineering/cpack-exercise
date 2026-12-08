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


# Install executable and library
install(
    TARGETS cpackexample cpackexamplelib
    RUNTIME DESTINATION bin
    LIBRARY DESTINATION lib
    ARCHIVE DESTINATION lib
)

# Install header files
install(
    FILES
        fem/fem.hpp
        filesystem/filesystem.hpp
        flatset/flatset.hpp
        yamlParser/yamlParser.hpp
    DESTINATION include/cpackexamplelib
)

# Install Debian package documentation
install(
    FILES debian/copyright
    DESTINATION share/doc/${PROJECT_NAME}
)

install(
    FILES debian/changelog.gz
    DESTINATION share/doc/${PROJECT_NAME}
)
install(
    FILES man/cpackexample.1.gz
    DESTINATION share/man/man1
)

# Configure packaging
include(cmake/CPackConfig.cmake)