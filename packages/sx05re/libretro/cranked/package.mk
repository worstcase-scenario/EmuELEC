# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026-present Team EmuELEC (https://github.com/EmuELEC)

PKG_NAME="cranked"
PKG_VERSION="6d29957733641e43cd789b1b1a31f17a0852ac54"
PKG_LICENSE="MIT"
PKG_SITE="https://github.com/TheLogicMaster/Cranked"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain zlib libfmt"
PKG_LONGDESC="Cranked - Playdate emulator, libretro core"
PKG_TOOLCHAIN="cmake"
GET_HANDLER_SUPPORT="git"
PKG_CMAKE_OPTS_TARGET="-DSKIP_JAVA=ON \
                       -DSKIP_TESTING=ON \
                       -DSKIP_DESKTOP=ON \
                       -DUSE_CAPSTONE=OFF \
                       -DUNICORN_ARCH=arm \
                       -DUNICORN_BUILD_TESTS=OFF \
                       -DCMAKE_POSITION_INDEPENDENT_CODE=ON \
                       -DCMAKE_POLICY_VERSION_MINIMUM=3.5"

make_target() {
  ninja ${NINJA_OPTS} cranked_libretro
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
  cp libretro/libcranked_libretro.so ${INSTALL}/usr/lib/libretro/cranked_libretro.so
}
