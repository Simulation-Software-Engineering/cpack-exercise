# General CPack settings
set(CPACK_PACKAGE_NAME "${PROJECT_NAME}")
set(CPACK_PACKAGE_VERSION "${PROJECT_VERSION}")
set(CPACK_PACKAGE_VERSION_MAJOR "${PROJECT_VERSION_MAJOR}")
set(CPACK_PACKAGE_VERSION_MINOR "${PROJECT_VERSION_MINOR}")
set(CPACK_PACKAGE_VERSION_PATCH "${PROJECT_VERSION_PATCH}")

# Package metadata
set(CPACK_PACKAGE_VENDOR "manojpv")
set(CPACK_PACKAGE_CONTACT "Pranav Manoj <bossbeagle1509@gmail.com>")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "CPack Example - CMake Packaging Demo")
set(CPACK_PACKAGE_DESCRIPTION "CMake & CPack Packaging example with deal.II, Boost, and yaml-cpp.")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/bossbeagle1509/cpack-exercise-wt2526")

# Debian-specific maintainer (must have Name <email> format)
set(CPACK_DEBIAN_PACKAGE_MAINTAINER "Pranav Manoj <bossbeagle1509@gmail.com>")

# License and documentation
set(CPACK_RESOURCE_FILE_LICENSE "${CMAKE_SOURCE_DIR}/LICENSE")
set(CPACK_RESOURCE_FILE_README "${CMAKE_SOURCE_DIR}/README.md")

# Strip binaries to reduce size
set(CPACK_STRIP_FILES TRUE)

# Only generate TGZ and DEB packages
set(CPACK_GENERATOR "TGZ;DEB")

# Use Debian naming spec: <PackageName>_<VersionNumber>-<DebianRevisionNumber>_<DebianArchitecture>.deb
set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)

# Priority of the package
set(CPACK_DEBIAN_PACKAGE_PRIORITY "optional")

# Section for the package (optional categorization)
set(CPACK_DEBIAN_PACKAGE_SECTION "devel")

# Package architecture
set(CPACK_DEBIAN_PACKAGE_ARCHITECTURE "amd64")

# Required Dependencies
# Computes shared lib dependencies using shlibdeps
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)

# Manually specify dependencies that may not be auto-detected
set(CPACK_DEBIAN_PACKAGE_DEPENDS "libdeal.ii-dev, libboost-filesystem1.83.0")

# Include CPack module
include(CPack)