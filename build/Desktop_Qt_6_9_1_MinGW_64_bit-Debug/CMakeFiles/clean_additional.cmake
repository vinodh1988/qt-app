# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appDesktopApp_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appDesktopApp_autogen.dir\\ParseCache.txt"
  "appDesktopApp_autogen"
  )
endif()
