ARG WORKSPACE_VERSION="jazzy-develop"
FROM ghcr.io/cubesys-gmbh/workspace:${WORKSPACE_VERSION}

RUN apt-get update \
    && apt-get install -y tar zip unzip vim bash sudo sed curl \
    && apt-get clean autoclean -y

USER cube
COPY --chown=cube dev_ws/src /home/cube/dev_ws/src
WORKDIR /home/cube/dev_ws

COPY run-v2x-app.sh /home/cube/dev_ws

RUN source /opt/cube/*/setup.bash && colcon build
COPY --chmod=755 <<EOF entrypoint.bash
#!/bin/bash
source /home/cube/dev_ws/install/setup.bash
exec "\$@"
EOF
ENTRYPOINT ["/home/cube/dev_ws/entrypoint.bash"]
CMD [ "sleep", "infinity" ]
