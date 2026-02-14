if [[ "$1" == "" ]]; then
  echo "Usage: $0 [ cam_listener | btp_sender | cpm_provider | vam_provider | btp_listener | denm_node ]"
  exit 1
fi
ros2 run v2x_apps $1
