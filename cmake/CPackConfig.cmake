# --- CPack Configuration ---

# Package Information
set(CPACK_PACKAGE_VENDOR "Simulation Software Engineering")
set(CPACK_PACKAGE_CONTACT "AbdulRehman<GitLab username: @rehmanal>")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "A simple CPack exercise project")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/AbdulRehman-Fayyaz/cpack-exercise-wt2526")

# Generate both .tar.gz (TGZ) and Debian (.deb) packages
set(CPACK_GENERATOR "TGZ;DEB")

# Debian specific setting (Required for .deb creation)
set(CPACK_DEBIAN_PACKAGE_MAINTAINER "AbdulRehman(@rehmanal)")

# --- Debian Specific Configuration ---

# 1. Enable dependency auto-detection (shlibdeps)
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)

# 2. Use the default Debian naming scheme (package_version_arch.deb)
set(CPACK_DEBIAN_FILE_NAME "DEB-DEFAULT")

# Strip debug symbols to reduce package size and fix Lintian error
set(CPACK_STRIP_FILES TRUE)

# This must be the last command in this file
include(CPack)