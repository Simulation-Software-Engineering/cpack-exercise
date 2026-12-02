set(CPACK_PACKAGE_NAME ${PROJECT_NAME})

set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "SSE cpack exercise example"
  CACHE STRING "Extended summary.")

set(CPACK_PACKAGE_VENDOR "SSE Exercise Vendor")
set(CPACK_PACKAGE_CONTACT "t.schnaible@madebytimo.de")
set(CPACK_PACKAGE_MAINTAINERS "madebyTimo ${CPACK_PACKAGE_CONTACT}")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/madebyTimo/simulation-software-engineering-cpack-exercise")

set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)

set(CPACK_STRIP_FILES TRUE)

set(CPACK_GENERATOR "TGZ;DEB")

include(CPack)
