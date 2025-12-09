# Basic Package Info
set(CPACK_PACKAGE_NAME "cpack-exercise")
set(CPACK_PACKAGE_VENDOR "Simulation Software Engineering")
set(CPACK_PACKAGE_CONTACT "RickySandi <rickysandis@gmail.com>")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "A sample project for learning CPack")
set(CPACK_PACKAGE_VERSION_MAJOR ${cpackexample_VERSION_MAJOR})
set(CPACK_PACKAGE_VERSION_MINOR ${cpackexample_VERSION_MINOR})
set(CPACK_PACKAGE_VERSION_PATCH ${cpackexample_VERSION_PATCH})

set(CPACK_RESOURCE_FILE_LICENSE "${CMAKE_CURRENT_SOURCE_DIR}/README.md")

# --- Generators ---
set(CPACK_GENERATOR "TGZ;DEB")

# --- Debian Specific Settings ---
set(CPACK_DEBIAN_PACKAGE_MAINTAINER "Ricky") # Required by Debian
set(CPACK_DEBIAN_FILE_NAME "DEB-DEFAULT")    # Use standard naming (name_version_arch.deb)

set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)

# --- Lintian / Optimization ---
set(CPACK_STRIP_FILES ON)