# cmake/CPackConfig.cmake

set(CPACK_PACKAGE_VENDOR "Aaron Schöne")
set(CPACK_PACKAGE_CONTACT "aaron.schoene@example.com")
set(CPACK_DEBIAN_PACKAGE_MAINTAINER "Aaron Schöne <aaron.schoene@example.com>")

set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "Beispielprojekt für CPack Packaging")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/aaronsch0/cpack-exercise-wt2526")

set(CPACK_GENERATOR "TGZ;DEB")

set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)

set(CPACK_DEBIAN_FILE_NAME "DEB-DEFAULT")

set(CPACK_STRIP_FILES ON)

include(CPack)