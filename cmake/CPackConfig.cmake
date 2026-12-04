set(CPACK_PACKAGE_NAME ${PROJECT_NAME})

set(CPACK_PACKAGE_DESCRIPTION "CPack exercise package"
    CACHE STRING "Small application for the SSE CPack exercise")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "SSE CPack exercise package")

set(CPACK_PACKAGE_VENDOR "SSE Organizers")
set(CPACK_PACKAGE_CONTACT "Samuel <samuel@samuel42.de>")
set(CPACK_PACKAGE_MAINTAINERS "Samuel <samuel@samuel42.de>")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/samuel-42/cpack-exercise")

set(CPACK_GENERATOR "TGZ;DEB")

set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS YES)

set(CPACK_STRIP_FILES TRUE)

include(CPack)
