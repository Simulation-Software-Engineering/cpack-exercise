# Package information
set(CPACK_PACKAGE_NAME "cpackexample")
set(CPACK_PACKAGE_VERSION "${PROJECT_VERSION}")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY
    "Example application for CPack exercise"
)

set(CPACK_PACKAGE_VENDOR "Simulation Software Engineering")
set(CPACK_PACKAGE_CONTACT "sohamkakade2@gmail.com")
set(CPACK_PACKAGE_MAINTAINERS "kakadesm ${CPACK_PACKAGE_CONTACT}")
set(CPACK_PACKAGE_HOMEPAGE_URL
    "https://github.com/Soham-S-Kakade/cpack-exercise"
)

# Generate TAR.GZ and DEB packages
set(CPACK_GENERATOR "TGZ;DEB")

set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)

set(CPACK_STRIP_FILES TRUE)