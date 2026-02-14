#!/bin/bash

set -a
source local.env
$DOCKER stop $ROS_CONTAINER && $DOCKER rm $ROS_CONTAINER
