#!/bin/bash

set -e

rm -rf tupitube-server-1.0
rm -f *.xz \
      *.gz \
      *.dsc \
      *.buildinfo \
      *.changes \
      *.deb

BASE_PATH=".."
BUILD_DIR="./tupitube-server-1.0"

cp -a "${BASE_PATH}/sources/tupitube.server" "${BUILD_DIR}"

tar -czf tupitube-server_1.0.orig.tar.gz tupitube-server-1.0
cd "${BUILD_DIR}"

dpkg-buildpackage -us -uc
