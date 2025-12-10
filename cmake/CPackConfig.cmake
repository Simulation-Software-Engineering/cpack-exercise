set(CPACK_PACKAGE_NAME "${PROJECT_NAME}")
set(CPACK_PACKAGE_VERSION "${PROJECT_VERSION}")
set(CPACK_PACKAGE_VENDOR "Henry Cai")
set(CPACK_PACKAGE_CONTACT "st166080@stud.uni-stuttgart.de")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "Exercise for packaging with Cpack, which is a tool
	combined with CMake to create installation packages (tar or deb).")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/HenryCai-st/cpack-exercise-wt2526")
set(CPACK_GENERATOR "TGZ;DEB")

set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
set(CPACK_DEBIAN_PACKAGE_MAINTAINER "Henry Cai <st166080@stud.uni-stuttgart.de>")
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)
set(CPACK_DEBIAN_PACKAGE_PRIORITY "optional")
set(CPACK_STRIP_FILES ON)

include(CPack)