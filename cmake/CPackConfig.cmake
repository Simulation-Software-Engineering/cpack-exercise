set(CPACK_PACKAGE_NAME "${PROJECT_NAME}")
set(CPACK_PACKAGE_VENDOR "Hatim-Merchant")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "CPack example")
set(CPACK_PACKAGE_DESCRIPTION "A C++ example application using deal.II, Boost, and yaml-cpp.")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/Hatim-Merchant/cpack-exercise")
set(CPACK_PACKAGE_CONTACT "Hatim-Merchant <merchant.hatimz@gmail.com>")

set(CPACK_GENERATOR "TGZ;DEB")
set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
set(CPACK_STRIP_FILES TRUE)

set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)
include(CPack)