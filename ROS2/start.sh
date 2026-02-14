#!/bin/bash

set -a
source local.env

#################
main() {
  if [ ! -d ros_v2x_apps ]; then
     git clone git@github.com:cubesys-GmbH/ros_v2x_apps.git
     cp cube-config/* ros_v2x_apps
  fi
  ./stop.sh
  build_image_from_ros
  start_container
  ./exec-into-ros.sh
}

build_image_from_ros() {
  pushd ros_v2x_apps >/dev/null 2>&1
    docker build -t $ROS_IMAGE .
  popd
}

build_image_from_base() {
  pushd build >/dev/null 2>&1
    # Download archive if not already
    if [ ! -f ros2-jazzy-20260128-linux-noble-arm64.tar.bz2 ]; then
      curl -s -L -O https://github.com/ros2/ros2/releases/download/release-jazzy-20260128/ros2-jazzy-20260128-linux-noble-arm64.tar.bz2
    fi
    docker build            \
      -t $ROS_IMAGE         \
      .
  popd
}

start_container() {
  $DOCKER run -itd --privileged \
    --platform linux/arm64      \
    --name=ros2			\
    --hostname=ros2		\
    --restart unless-stopped    \
    -v $PWD/ros_v2x_apps:/ros2_jazzy/ros_v2x_apps \
    $ROS_IMAGE
}

main "$@"

