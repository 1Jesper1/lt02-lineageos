#!/bin/bash
# Builds libshim_gps.so (needs the clang from your LineageOS tree, or any clang with the Android ARM target).
# usage: CLANG=<tree>/prebuilts/clang/host/linux-x86/clang-r596125/bin/clang ./build-shim.sh
cd "$(dirname "$0")"
${CLANG:-clang} --target=armv7a-linux-androideabi21 -nostdlib -shared -fPIC -O1 -o libshim_gps.so gps_shim_mrvl.c -fuse-ld=lld && echo built
