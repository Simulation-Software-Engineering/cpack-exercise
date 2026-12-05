# CPack configuration for the cpackexample project.
# Included from the top-level CMakeLists.txt.

set(CPACK_PACKAGE_NAME "cpackexample")
set(CPACK_PACKAGE_VERSION "${PROJECT_VERSION}")

set(CPACK_PACKAGE_DESCRIPTION_SUMMARY
  "Small example combining deal.II, Boost and yaml-cpp")
set(CPACK_PACKAGE_DESCRIPTION
  "cpackexample is a small demonstration project used in a course exercise on
building and packaging scientific software. It solves a Poisson problem with
the finite element method using deal.II, modifies a flat set with Boost
containers, inspects the current directory with Boost filesystem and parses
a YAML configuration file with yaml-cpp.")

set(CPACK_PACKAGE_VENDOR "dogukangundemir")
set(CPACK_PACKAGE_CONTACT
  "dogukangundemir <94188210+dogukangundemir@users.noreply.github.com>")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/dogukangundemir/cpack-exercise")

# Only create a .tar.gz and a .deb package
set(CPACK_GENERATOR "TGZ;DEB")

# Everything in the packages is installed below /usr
set(CPACK_PACKAGING_INSTALL_PREFIX "/usr")

# Strip binaries before packaging
set(CPACK_STRIP_FILES ON)

# Debian specific settings
set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
set(CPACK_DEBIAN_PACKAGE_SECTION "science")
set(CPACK_DEBIAN_PACKAGE_PRIORITY "optional")
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)

include(CPack)
