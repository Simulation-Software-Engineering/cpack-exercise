set(CPACK_PACKAGE_NAME ${PROJECT_NAME})

set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "CPack demo exercise for SSE"
  CACHE STRING "Putting in practice packaging with CPack")

set(CPACK_PACKAGE_VENDOR "ACME Corporation S.A. de C.V.")
set(CPACK_PACKAGE_CONTACT "st199010@stud.uni-stuttgart.de")
set(CPACK_PACKAGE_MAINTAINERS "Jonatan E. Salinas ${CPACK_PACKAGE_CONTACT}")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/JonaSalinas18/cpack-exercise")

set(CPACK_GENERATOR "TGZ;DEB")

set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS YES)

# strip really all Debug symbols
set(CPACK_STRIP_FILES TRUE)

include(CPack)