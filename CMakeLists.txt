cmake_minimum_required(VERSION 3.8)
project(custom_interfaces)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

# find dependencies
find_package(ament_cmake REQUIRED)
# uncomment the following section in order to fill in
# further dependencies manually.
# find_package(<dependency> REQUIRED)

find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(builtin_interfaces REQUIRED)

# Add message files
set(msg_files
  "msg/TargetPosePolar.msg"
  "msg/WaterState.msg"
  "msg/AimError.msg"
  "msg/Pixels.msg"
  "msg/UiMessage.msg"
  "msg/DroneHealth.msg"
  "msg/PayloadState.msg"
  "msg/TargetImage.msg"
  "msg/GimbalState.msg"
  "msg/GimbalCommand.msg"
  "msg/GimbalTarget.msg"
  "msg/GimbalPing.msg"
  "msg/GotoRequest.msg"
  "msg/GotoStatus.msg"
  "msg/SceneFrame.msg"
  "msg/ServoControl.msg"
  "msg/MissionState.msg"
  "msg/Traffic.msg"
  "msg/TrafficArray.msg"
  "msg/CompTelemetryAck.msg"
  "msg/CompInfraction.msg"
  "msg/CompStatus.msg"
  "msg/DriveSubmit.msg"
  "msg/DriveStatus.msg"
  "msg/NavMode.msg"
  "msg/NavPoint.msg"
  "msg/NavGate.msg"
  "msg/NavIntent.msg"
  "msg/VelocityIntent.msg"
  "msg/PilotSticks.msg"
  "msg/GuidanceStatus.msg"
  "msg/GeoPolygon.msg"
  "msg/GeoCircle.msg"
  "msg/DroneStatus.msg"
  "msg/DronePosition.msg"
  "msg/MissionStatus.msg"
  "msg/MissionGeometry.msg"
  "msg/AircraftSummary.msg"
  "msg/TrafficSummary.msg"
  "msg/Deer.msg"
  "msg/DeerCluster.msg"
  "msg/DeerClusterArray.msg"
  "msg/DetectionOverlay.msg"
  "msg/ReportPart.msg"
  "msg/ReportStatus.msg"
)


set(srv_files
  "srv/ServoState.srv"
  "srv/ConvertGpsToLocal.srv"
  "srv/LocateTarget.srv"
  "srv/ConvertCamDistToLocalDist.srv"
  "srv/ReviewDeer.srv"
  "srv/EditReport.srv"
)

rosidl_generate_interfaces(${PROJECT_NAME}
  ${msg_files}
  ${srv_files}
  DEPENDENCIES builtin_interfaces std_msgs sensor_msgs geometry_msgs
)



ament_package()
