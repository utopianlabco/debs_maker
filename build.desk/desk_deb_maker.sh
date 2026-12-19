#!/bin/bash

rm -rf *.xz
rm -rf *.gz
rm -f *.dsc
rm -rf log.txt
rm -rf debug.log
rm -rf tupitube-0.2.24-1/
rm -f *.buildinfo
rm -f *.changes
rm -f *.deb
rm -rf debian/.debhelper
rm -f debian/*.substvars
rm -rf debian/tupitube debian/tupitube-data
rm -rf lintian*txt

BASE_PATH=".."
# Use a cleaner directory structure for building
BUILD_DIR="./tupitube-0.2.24-1"

# 2. Copy the source code (including your custom debian folder)
cp -rv "${BASE_PATH}/sources/tupitube.desk" "${BUILD_DIR}"

# 3. Change into the build directory
cd "${BUILD_DIR}"

# 4. Create the source tarball (dpkg-buildpackage needs this)
# Assuming version 0.2.24 (from the directory name)
cd ..
tar -czf tupitube_0.2.24.orig.tar.gz tupitube-0.2.24-1
cd tupitube-0.2.24-1

# 5. Build the package using your existing, correct rules and control files
dpkg-buildpackage -us -uc
