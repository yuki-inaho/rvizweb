cmake_minimum_required(VERSION 2.8.3)
project(rvizweb)

find_package(catkin REQUIRED COMPONENTS
  rosbridge_server
  roswww
  tf2_web_republisher
)

catkin_package()

include_directories(
  ${catkin_INCLUDE_DIRS}
)

# Copy needed files to www build folder
file(MAKE_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/www)
configure_file(package.json www/package.json COPYONLY)
configure_file(index.html www/index.html COPYONLY)
configure_file(bower.json www/bower.json COPYONLY)

# Install webapp build tools
execute_process(
  WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/www
  COMMAND npm install
  RESULT_VARIABLE RVIZWEB_NPM_INSTALL_RESULT
)
if(NOT RVIZWEB_NPM_INSTALL_RESULT EQUAL 0)
  message(FATAL_ERROR "npm install failed with exit code ${RVIZWEB_NPM_INSTALL_RESULT}")
endif()

# Build the webapp with bower and polymer
execute_process(
  WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/www
  COMMAND npm run build
  RESULT_VARIABLE RVIZWEB_NPM_BUILD_RESULT
)
if(NOT RVIZWEB_NPM_BUILD_RESULT EQUAL 0)
  message(FATAL_ERROR "npm run build failed with exit code ${RVIZWEB_NPM_BUILD_RESULT}")
endif()

install(
  DIRECTORY
    launch
    ${CMAKE_CURRENT_BINARY_DIR}/www/build/www
  DESTINATION
    ${CATKIN_PACKAGE_SHARE_DESTINATION}
)

install(
  DIRECTORY
    config
  DESTINATION
    ${CATKIN_PACKAGE_SHARE_DESTINATION}
)
