#!/usr/bin/env bash
set -eo pipefail

echo "=============================================="
echo " Installing all dependencies for wdissector"
echo " Ubuntu 22.04 (Jammy) compatible version"
echo "=============================================="

# Update system
sudo apt update
sudo apt upgrade -y

# =============================================
# Basic development tools
# =============================================
sudo apt install -y \
    build-essential \
    cmake \
    ninja-build \
    git \
    pkg-config \
    curl \
    wget \
    unzip \
    python3 \
    python3-pip \
    python3-dev \
    python3-venv \
    zstd \
    doxygen \
    graphviz \
    nodejs \
    npm \
    psmisc \
    bc \
    tcpdump \
    sshpass

# =============================================
# Clang / LLVM
# =============================================
sudo apt install -y clang-15 lldb-15 lld-15 libclang-15-dev

# =============================================
# GCC 9 for compatibility with Clang 15
# =============================================
sudo apt install -y gcc-9 g++-9 libstdc++-9-dev

# =============================================
# Folly dependencies
# =============================================
sudo apt install -y libgoogle-glog-dev libgflags-dev libdouble-conversion-dev libunwind-dev libevent-dev libzstd-dev

# =============================================
# Qt5 (system default, Ubuntu 22.04)
# =============================================
sudo apt install -y \
    qtbase5-dev \
    qttools5-dev \
    qttools5-dev-tools \
    libqt5svg5-dev \
    qt5-qmake \
    libgl1-mesa-dev

# =============================================
# Wireshark / network analysis
# =============================================
sudo apt install -y \
    libglib2.0-dev \
    libsnappy-dev \
    libsmi2-dev \
    liblua5.2-dev \
    libc-ares-dev \
    libnl-3-dev \
    libnl-genl-3-dev \
    libnl-route-3-dev \
    libnl-nf-3-dev \
    libcap-dev \
    libbrotli-dev \
    libgnutls28-dev \
    libnghttp2-dev \
    libkrb5-dev \
    libspandsp-dev \
    libxrandr-dev \
    libxinerama-dev \
    libxcursor-dev \
    libxi-dev \
    libasound2-dev \
    libpulse-dev \
    libxss1 \
    libnss3-dev \
    libtbb-dev \
    libopus-dev \
    libspeexdsp-dev \
    libmaxminddb-dev \
    libsbc-dev \
    libusb-1.0-0-dev \
    libfreetype6-dev \
    libatk-bridge2.0-dev \
    libxtst-dev \
    libwiretap-dev \
    libwireshark-dev \
    libwsutil-dev

# =============================================
# Python packages (pip)
# =============================================
sudo python3 -m pip install --upgrade pip
sudo python3 -m pip install \
    cmake==3.24.1 \
    ninja==1.11.1 \
    meson==0.53.0

# =============================================
# 3rd-party / misc libraries
# =============================================
# ModemManager, open5gs-core, libzmq, czmq, json-c, etc.
sudo apt install -y wget xxd libc-bin autoconf automake libtool pkg-config

# libssl1.1 (Ubuntu 22.04 需要舊版 libssl)
if ! dpkg -l | grep -q libssl1.1; then
    ARCH="$(uname -m)"
    if [ "$ARCH" == "x86_64" ]; then
        wget http://launchpadlibrarian.net/367327833/libssl1.1_1.1.0g-2ubuntu4_amd64.deb
        sudo apt install -y ./libssl1.1_1.1.0g-2ubuntu4_amd64.deb
        rm libssl1.1_1.1.0g-2ubuntu4_amd64.deb
    else
        wget http://launchpadlibrarian.net/367327970/libssl1.1_1.1.0g-2ubuntu4_arm64.deb
        sudo apt install -y ./libssl1.1_1.1.0g-2ubuntu4_arm64.deb
        rm libssl1.1_1.1.0g-2ubuntu4_arm64.deb
    fi
fi

echo "=============================================="
echo " ✅ All dependencies installed successfully!"
echo " You can now run: ./build.sh all or ./build.sh dev"
echo "=============================================="
