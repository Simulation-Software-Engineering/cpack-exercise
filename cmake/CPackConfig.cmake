# cmake/CPackConfig.cmake
set(CPACK_PACKAGE_VENDOR "Vincent Rein")
set(CPACK_PACKAGE_CONTACT "st188087@stud.uni-stuttgart.de")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "cpackexample — small demo to show packaging with CPack")
set(CPACK_URL "https://github.com/vincentrein/cpack-exercise-wt2526")
set(CPACK_GENERATOR "TGZ;DEB")

set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)

set(CPACK_DEBIAN_FILE_NAME "DEB-DEFAULT")

set(CPACK_STRIP_FILES ON)
# Finally include CPack
include(CPack)
