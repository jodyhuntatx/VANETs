ARG IMAGE_VERSION="ubuntu:24.04"
FROM $IMAGE_VERSION

# Build arguments can override defaults above
ARG IMAGE_VERSION

# Label docker image
LABEL maintainer="Jody Hunt <jodyhuntatx@gmail.com>"
LABEL build_version="Image version:- ${IMAGE_VERSION}"

# Set the locale
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US.UTF-8

WORKDIR /ros2_jazzy

# Install
RUN apt-get update  \
	&& apt-get -y upgrade \
	&& apt-get install -y openssh-server \
	&& apt-get install -y mc htop iotop ncdu tar zip nano vim bash sed \
	&& apt-get install -y iputils-ping traceroute telnet dnsutils iperf nmap

# Copy archive into workdir and unpack
COPY ros2-jazzy-20260128-linux-noble-arm64.tar.bz2 .
RUN tar xjf ros2-jazzy-20260128-linux-noble-arm64.tar.bz2

# Add the ROS 2 apt repository w/ GPG key
RUN apt-get update \
    && apt-get install -y curl gnupg2 lsb-release \
    && curl -s https://raw.githubusercontent.com/ros/rosdistro/master/ros.asc | apt-key add -  \
    && sh -c 'echo "deb [arch=$(dpkg --print-architecture)] http://packages.ros.org/ros2/ubuntu $(lsb_release -cs) main" > /etc/apt/sources.list.d/ros2-latest.list'

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
			    python3-rosdep \
			    python3-colcon-common-extensions \
			    build-essential

# Install uv and update path
RUN curl -LsSf https://astral.sh/uv/install.sh | sh
ENV PATH="/root/.local/bin:$PATH"

RUN uv init \
    && uv python install 3.10 

RUN uv run rosdep init
RUN uv run rosdep update

ENV CHOOSE_ROS_DISTRO=jazzy
RUN uv run rosdep install --from-paths ros2-linux/share --ignore-src --rosdistro $CHOOSE_ROS_DISTRO -y --skip-keys "console_bridge fastcdr fastrtps libopensplice67 libopensplice69 osrf_testing_tools_cpp poco_vendor rmw_connext_cpp rosidl_typesupport_connext_c rosidl_typesupport_connext_cpp rti-connext-dds-5.3.1 tinyxml_vendor tinyxml2_vendor urdfdom urdfdom_headers etsi_its_msgs"

# Stuff for Ros2 V2X apps
COPY run-ros2-app.sh .


# Cleaning
RUN apt-get clean autoclean -y \
	&& apt-get autoremove -y \
	&& rm -rf /var/lib/{apt,dpkg,cache,log}/ \
	&& rm -rf /var/lib/apt/lists/*.lz4 \
	&& rm -rf /var/log/* \
	&& rm -rf /tmp/* \
	&& rm -rf /var/tmp/* \
	&& rm -rf /usr/share/doc/ \
	&& rm -rf /usr/share/man/ \
	&& rm -rf $HOME/.cache
