#!/bin/bash
set -a
source local.env
$DOCKER exec -it $ROS_CONTAINER bash
