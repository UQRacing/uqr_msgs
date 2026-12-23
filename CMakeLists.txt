cmake_minimum_required(VERSION 3.5)

project(uqr_msgs)

# A plain colcon build passes no build type, which would compile without optimisation.
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

# Default to C++14
if(NOT CMAKE_CXX_STANDARD)
  set(CMAKE_CXX_STANDARD 14)
endif()
if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(ament_cmake REQUIRED)
find_package(builtin_interfaces REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(nav_msgs REQUIRED)
find_package(Python3 REQUIRED COMPONENTS Interpreter)

# Generate at configure time so rosidl sees the complete interfaces. Any source
# change reruns CMake, including when invoked through an incremental build.
set(enum_generator "${CMAKE_CURRENT_SOURCE_DIR}/scripts/generate_firmware_enums.py")
set(enum_project "${CMAKE_CURRENT_SOURCE_DIR}/firmware/Project.m1prj")
set(enum_source "${CMAKE_CURRENT_SOURCE_DIR}/firmware/source.json")
set(enum_template "${CMAKE_CURRENT_SOURCE_DIR}/msg/AVDebug.msg.in")
set(enum_output "${CMAKE_CURRENT_BINARY_DIR}/firmware_generated")
set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS
  "${enum_generator}" "${enum_project}" "${enum_source}" "${enum_template}")
execute_process(
  COMMAND "${Python3_EXECUTABLE}" "${enum_generator}"
    --project "${enum_project}" --source "${enum_source}"
    --template "${enum_template}" --output "${enum_output}"
  RESULT_VARIABLE enum_result
)
if(NOT enum_result EQUAL 0)
  message(FATAL_ERROR "M1 firmware enum generation failed")
endif()

set(msg_files
  "msg/KnownPathFailure.msg"
  "msg/KnownTrajectory.msg"
  "srv/PlanKnownPath.srv"
  "msg/CanFrame.msg"
  "msg/CanSourceStatus.msg"
  "msg/CanBusStatus.msg"
  "msg/C125Menu.msg"
  "msg/VamMotorCommand.msg"

  "${enum_output}:msg/AVDebug.msg"
  "${enum_output}:msg/FirmwareEnums.msg"
  "msg/FirmwareInfo.msg"
  "msg/AVStatus.msg"
  "msg/MissionAttempt.msg"
  "srv/FinishMission.srv"
  "msg/AccumulatorStatus.msg"
  "msg/AmkActualValues1.msg"
  "msg/AmkActualValues2.msg"
  "msg/AmkSetpoints.msg"
  "msg/AmkSetpointsPair.msg"
  "msg/C125Status.msg"
  "msg/CmuCells.msg"
  "msg/Cone3D.msg"
  "msg/DepthImage.msg"
  "msg/M1Status.msg"
  "msg/Map.msg"
  "msg/Command.msg"
  "msg/MotorCommand.msg"
  "msg/NNConeDetection.msg"
  "msg/NNConeDetections.msg"
  "msg/P14Output.msg"
  "msg/P14Status.msg"
  "msg/Pdm15Output.msg"
  "msg/Pdm15Status.msg"
  "msg/Perception.msg"
  "msg/Rect2D.msg"
  "msg/ResStatus.msg"
  "msg/Safety.msg"
  "msg/SteeringCommand.msg"
  "msg/VAMSoundRequest.msg"
  "msg/FollowerPreparedPath.msg"
  "msg/FollowerHandoverState.msg"
  "msg/FollowerStatus.msg"
  "msg/FollowerEvent.msg"
)

rosidl_generate_interfaces(${PROJECT_NAME}
  ${msg_files}
  DEPENDENCIES builtin_interfaces std_msgs geometry_msgs sensor_msgs nav_msgs
  ADD_LINTER_TESTS
)

ament_export_dependencies(rosidl_default_runtime)
install(DIRECTORY "${enum_output}/include/" DESTINATION include/${PROJECT_NAME})
ament_export_include_directories(include/${PROJECT_NAME})
install(FILES "${enum_output}/firmware_enums.json" DESTINATION share/${PROJECT_NAME}/firmware)
install(DIRECTORY firmware/ DESTINATION share/${PROJECT_NAME}/firmware)
install(PROGRAMS scripts/generate_firmware_enums.py DESTINATION lib/${PROJECT_NAME})

if(BUILD_TESTING)
  find_package(ament_cmake_pytest REQUIRED)
  ament_add_pytest_test(test_firmware_enums test/test_firmware_enums.py)
endif()

ament_package()
