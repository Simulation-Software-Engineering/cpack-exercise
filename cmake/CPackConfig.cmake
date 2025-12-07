set(CPACK_PACKAGE_NAME "${PROJECT_NAME}")
set(CPACK_PACKAGE_VENDOR "gufarui")
set(CPACK_PACKAGE_CONTACT "gufarui <st196511@stud.uni-stuttgart.de>")
set(CPACK_PACKAGE_MAINTAINER "gufarui <st196511@stud.uni-stuttgart.de>")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "Example FEM/Boost/yaml-cpp project packaged for the SSE exercise")
set(CPACK_PACKAGE_DESCRIPTION "Exercises the deal.II FEM solver, Boost containers/filesystem, and yaml-cpp parser.")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/gufarui/cpack-exercise-wt2526")
set(CPACK_PACKAGE_VERSION "${PROJECT_VERSION}")

set(CPACK_GENERATOR "TGZ;DEB")
set(CPACK_STRIP_FILES TRUE)
set(CPACK_DEBIAN_PACKAGE_RELEASE 1)

set(CPACK_DEBIAN_PACKAGE_SECTION "science")
set(CPACK_DEBIAN_PACKAGE_DESCRIPTION
  "Example code for the Simulation Software Engineering course.")
set(CPACK_DEBIAN_PACKAGE_MAINTAINER "gufarui <st196511@stud.uni-stuttgart.de>")
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)
set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
set(CPACK_DEBIAN_PACKAGE_HOMEPAGE "${CPACK_PACKAGE_HOMEPAGE_URL}")

include(CPack)
