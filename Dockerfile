# Dockerfile (minimal for development)
FROM osrf/ros:humble-desktop

USER root
RUN apt-get update && apt-get install -y python3-pip python3-colcon-common-extensions
RUN apt-get clean && rm -rf /var/lib/apt/lists/*

# create dev user (optional)
ARG USERNAME=devuser
RUN useradd -ms /bin/bash $USERNAME
USER $USERNAME
WORKDIR /home/$USERNAME

# create workspace skeleton
RUN mkdir -p /home/$USERNAME/ros2_ws/src
ENV ROS_WS=/home/$USERNAME/ros2_ws

# default: open bash
CMD ["/bin/bash"]
