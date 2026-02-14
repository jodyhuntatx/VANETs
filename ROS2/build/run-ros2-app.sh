#!/bin/bash

set -x
source ros2-linux/setup.bash
cd ros_v2x_apps/dev_ws
colcon build --packages-select v2x_apps
source install/setup.bash
uv sync
ros2 run v2x_apps cam_listener
