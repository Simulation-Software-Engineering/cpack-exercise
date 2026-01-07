# CPack Configuration for cpackexample

set(CPACK_PACKAGE_NAME "${PROJECT_NAME}")
set(CPACK_PACKAGE_VENDOR "Junichi Nagasawa")
set(CPACK_PACKAGE_CONTACT "jnagasawa@acm.org")
set(CPACK_PACKAGE_MAINTAINER "Junichi Nagasawa <jnagasawa@acm.org>")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "CPack example project with deal.II, Boost, and yaml-cpp")
set(CPACK_PACKAGE_DESCRIPTION "This project allows to solve a differential equation using deal.II libraries. It demonstrates packaging with CPack, including dependencies.")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/jnagasawa/cpack-exercise-wt2526")

# Set generators to create only tar.gz and deb packages
set(CPACK_GENERATOR "TGZ;DEB")

# Debian-specific configuration
# Use Debian file naming scheme: NAME_VERSION-REVISION_ARCHITECTURE.deb
set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)

# Extract shared library dependencies via dpkg-shlibdeps
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS YES)

# Strip binaries to reduce package size
set(CPACK_STRIP_FILES YES)

# Debian Package Maintainer (must be Name <email>)
set(CPACK_DEBIAN_PACKAGE_MAINTAINER "Junichi Nagasawa <jnagasawa@acm.org>")

# Fix Lintian errors
set(CPACK_RESOURCE_FILE_LICENSE "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE")
set(CPACK_RESOURCE_FILE_README "${CMAKE_CURRENT_SOURCE_DIR}/README.md")
# Use CPACK_RESOURCE_FILE_LICENSE for copyright (do not set CPACK_DEBIAN_PACKAGE_COPYRIGHT manually)
set(CPACK_DEBIAN_PACKAGE_CHANGELOG "${CMAKE_CURRENT_SOURCE_DIR}/CHANGELOG")

# Include CPack module (must be last)
include(CPack)

