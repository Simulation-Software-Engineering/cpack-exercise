
# General package information

set(CPACK_PACKAGE_NAME "cpackexample")
set(CPACK_PACKAGE_VENDOR "Simulation Software Engineering")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY
    "Example application for the CPack exercise"
)

set(CPACK_PACKAGE_VERSION "${PROJECT_VERSION}")

set(CPACK_PACKAGE_CONTACT "kaushik110902@gmail.com")
set(CPACK_PACKAGE_HOMEPAGE_URL
    "https://github.com/kaushik1109/cpack-exercise.git"
)

# Package formats
set(CPACK_GENERATOR "TGZ;DEB")

# Debian package information
set(CPACK_DEBIAN_PACKAGE_MAINTAINER
    "KAUSHIK SAHASRANAMAN <kaushik110902@gmail.com>"
)

# Use Debian package naming convention
set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)

# Strip debugging symbols from binaries
set(CPACK_STRIP_FILES TRUE)

# Include automatically detected shared-library dependencies
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)

set(CPACK_PACKAGING_INSTALL_PREFIX "/usr")
set(CPACK_DEBIAN_PACKAGE_DESCRIPTION
    "Example application demonstrating installation and packaging with CMake.
 This package includes a finite element application using deal.II,
 a supporting library, and its public header files."
)
set(CPACK_DEBIAN_PACKAGE_DESCRIPTION
    "Example application demonstrating installation and packaging with CMake.
 Includes a finite element application using deal.II, a supporting library,
 and public header files."
)
# Enable CPack
include(CPack)
