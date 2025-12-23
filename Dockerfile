# ベースイメージ
FROM ros:jazzy-ros-base

# 環境設定
ENV DEBIAN_FRONTEND=noninteractive
ENV LC_ALL=C.UTF-8
ENV LANG=C.UTF-8

SHELL ["/bin/bash", "-c"]

# 修正箇所: libgl1-mesa-glx -> libgl1 に変更
RUN apt-get update && apt-get install -y \
    git \
    vim \
    nano \
    wget \
    python3-colcon-common-extensions \
    python3-rosdep \
    mesa-utils \
    libgl1 \
    libgl1-mesa-dri \
    ros-jazzy-desktop \
    ros-jazzy-ros-gz \
    && rm -rf /var/lib/apt/lists/*

# rosdep設定
RUN if [ ! -f /etc/ros/rosdep/sources.list.d/20-default.list ]; then rosdep init; fi && \
    rosdep update

# ワークスペース作成
WORKDIR /root/ros2_ws
RUN mkdir -p src

# ビルド環境セットアップ
RUN source /opt/ros/jazzy/setup.bash && \
    colcon build --symlink-install

# .bashrc への追記
RUN echo "source /opt/ros/jazzy/setup.bash" >> ~/.bashrc && \
    echo "source /root/ros2_ws/install/setup.bash" >> ~/.bashrc && \
    echo "export NVIDIA_VISIBLE_DEVICES=all" >> ~/.bashrc && \
    echo "export NVIDIA_DRIVER_CAPABILITIES=all" >> ~/.bashrc

CMD ["bash"]