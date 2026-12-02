set(CPACK_PACKAGE_NAME ${PROJECT_NAME})

set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "example package the code from the CMake exercise with CPack"
  CACHE STRING "Extended summary.")

set(CPACK_PACKAGE_VENDOR "SSE Lecturers")
set(CPACK_PACKAGE_CONTACT "lourtnd@gmail.com")
set(CPACK_PACKAGE_MAINTAINERS "lourtnd ${CPACK_PACKAGE_CONTACT}")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/lourtnd/cpack-exercise-fork.git")

set(CPACK_GENERATOR "TGZ;DEB")

# Debian packaging section
set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS YES)

set(CPACK_STRIP_FILES TRUE)

include(CPack)