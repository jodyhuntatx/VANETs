#!/bin/bash
set -a
source local.env
$DOCKER exec -it $ROS_CONTAINER bash -c "./run-v2x-app.sh cam_listener"
