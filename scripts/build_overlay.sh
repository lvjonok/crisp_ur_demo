#!/usr/bin/env bash

set -euo pipefail

if [[ -z "${ROS_DISTRO:-}" ]]; then
  echo "ROS_DISTRO is not set. Make sure the container environment is initialized." >&2
  exit 1
fi

set +u
source "/opt/ros/${ROS_DISTRO}/setup.bash"
source "/home/ros/ros2_ws/install/setup.bash"
set -u

sudo chown -R ros:ros /home/ros/ros2_ws/overlay_build /home/ros/ros2_ws/overlay_install

colcon --log-base /home/ros/ros2_ws/overlay_build/log build --symlink-install \
  --packages-select crisp_ur_demos \
  --build-base /home/ros/ros2_ws/overlay_build \
  --install-base /home/ros/ros2_ws/overlay_install
