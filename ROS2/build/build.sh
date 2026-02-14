#!/bin/bash

set -a
source ../local.env

if [ ! -f ros2-jazzy-20260128-linux-noble-arm64.tar.bz2 ]; then
  curl -s -L -O https://github.com/ros2/ros2/releases/download/release-jazzy-20260128/ros2-jazzy-20260128-linux-noble-arm64.tar.bz2
fi

docker build            \
  -t $ROS_IMAGE         \
  .
