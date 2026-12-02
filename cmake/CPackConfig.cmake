set(CPACK_PACKAGE_NAME "${PROJECT_NAME}")
set(CPACK_PACKAGE_VERSION "${PROJECT_VERSION}")

set(CPACK_PACKAGE_VENDOR "Simulation Software Engineering")
set(CPACK_PACKAGE_CONTACT "hazalkantr@gmail.com")

set(CPACK_PACKAGE_DESCRIPTION_SUMMARY
    "C++ example for the Simulation Software Engineering course"
)

set(CPACK_PACKAGE_DESCRIPTION
    "A demonstration of finite element methods, Boost containers, Boost filesystem, and YAML parsing."
)

set(CPACK_PACKAGE_HOMEPAGE_URL
    "https://github.com/hazalkntr/cpack-exercise"
)

set(CPACK_GENERATOR "TGZ;DEB")

set(CPACK_PACKAGING_INSTALL_PREFIX "/usr")

set(CPACK_DEBIAN_PACKAGE_MAINTAINER
    "Hazal Kantar <${CPACK_PACKAGE_CONTACT}>"
)

set(CPACK_DEBIAN_PACKAGE_HOMEPAGE
    "${CPACK_PACKAGE_HOMEPAGE_URL}"
)

set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
set(CPACK_DEBIAN_PACKAGE_SECTION "science")
set(CPACK_DEBIAN_PACKAGE_PRIORITY "optional")

set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)

set(CPACK_STRIP_FILES ON)

include(CPack)