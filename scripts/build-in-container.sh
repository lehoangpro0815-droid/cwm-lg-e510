#!/bin/bash
set -exo pipefail

export DEBIAN_FRONTEND=noninteractive
export LC_ALL=C

cat > /etc/apt/sources.list <<'SOURCES'
deb [trusted=yes] http://old-releases.ubuntu.com/ubuntu precise main universe restricted multiverse
deb [trusted=yes] http://old-releases.ubuntu.com/ubuntu precise-updates main universe restricted multiverse
deb [trusted=yes] http://old-releases.ubuntu.com/ubuntu precise-security main universe restricted multiverse
SOURCES

apt-get update
apt-get install -y --no-install-recommends \
  bison \
  build-essential \
  curl \
  flex \
  g++-4.4 \
  g++-4.4-multilib \
  g++-multilib \
  gcc-4.4 \
  gcc-4.4-multilib \
  gcc-multilib \
  git-core \
  gnupg \
  gperf \
  lib32ncurses5-dev \
  lib32readline-gplv2-dev \
  lib32z1-dev \
  libc6-dev-i386 \
  libesd0-dev \
  libncurses5-dev \
  libsdl1.2-dev \
  libssl-dev \
  libwxgtk2.8-dev \
  libxml2-utils \
  openjdk-6-jdk \
  pngcrush \
  schedtool \
  squashfs-tools \
  xsltproc \
  zip \
  zlib1g-dev

ln -sf /usr/bin/gcc-4.4 /usr/local/bin/gcc
ln -sf /usr/bin/g++-4.4 /usr/local/bin/g++
ln -sf /usr/bin/cpp-4.4 /usr/local/bin/cpp

export JAVA_HOME=/usr/lib/jvm/java-6-openjdk-amd64
export PATH="$JAVA_HOME/bin:/usr/local/bin:$PATH"

java -version
javac -version
gcc --version | head -n 1
g++ --version | head -n 1

cd /cm7
source build/envsetup.sh
lunch cyanogen_e510-eng
make -j4 recoveryimage utility_flash_image zergRush dirtycow dirtycow-run-as updater putuser putuser_pipe

test -s out/target/product/e510/recovery.img
ls -lh out/target/product/e510/recovery.img
