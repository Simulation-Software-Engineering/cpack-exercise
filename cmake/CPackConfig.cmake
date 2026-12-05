set(CPACK_PACKAGE_NAME "cpackexample")
set(CPACK_PACKAGE_VERSION "${PROJECT_VERSION}")
set(CPACK_PACKAGE_VENDOR "Varun Aswathappa")
set(CPACK_PACKAGE_CONTACT "Varun Aswathappa <varun.aswathappa@gmail.com>")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/varun1006/cpack-exercise")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "Example FEM application used for a CPack exercise")
set(CPACK_PACKAGE_DESCRIPTION
  "Example application and library demonstrating packaging with CPack.
 It combines deal.II, Boost.Filesystem and yaml-cpp.")
set(CPACK_RESOURCE_FILE_LICENSE "${CMAKE_SOURCE_DIR}/LICENSE")

set(CPACK_GENERATOR "TGZ;DEB")
set(CPACK_SOURCE_GENERATOR "")
set(CPACK_STRIP_FILES ON)

set(CPACK_DEBIAN_PACKAGE_MAINTAINER "${CPACK_PACKAGE_CONTACT}")
set(CPACK_DEBIAN_PACKAGE_SECTION "science")
set(CPACK_DEBIAN_PACKAGE_PRIORITY "optional")
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)
set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)

include(CPack)