set(CPACK_PACKAGE_NAME "${PROJECT_NAME}")
set(CPACK_PACKAGE_VENDOR "IlliaKhaitul")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "CPack example")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/illiakhaitul/cpack-exercise")

set(CPACK_PACKAGE_CONTACT "IlliaKhaitul <st196820@stud.uni-stuttgart.de>")

set(CPACK_GENERATOR "TGZ;DEB")

set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)

set(CPACK_STRIP_FILES TRUE)

include(CPack)