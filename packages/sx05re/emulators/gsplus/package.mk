# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026-present Team EmuELEC (https://github.com/EmuELEC)

PKG_NAME="gsplus"
PKG_VERSION="41e71031debbde98e66ea5c5c67498e9b4726a6d"
PKG_SHA256="a2cb3cf1a6b37f0b1c712693944b9e75ee4e78862a2d27c0344d938775261dcf"
PKG_LICENSE="GPL-3.0"
PKG_SITE="https://github.com/digarok/gsplus"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain SDL3"
PKG_LONGDESC="GSplus - Apple IIgs emulator (KEGS-based, SDL3)"
PKG_TOOLCHAIN="cmake"

configure_package() {
  PKG_CMAKE_SCRIPT="${PKG_BUILD}/gsplus/src/CMakeLists.txt"
}

make_target() {
  ninja ${NINJA_OPTS} gsplus-sdl
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/bin
  install -m 0755 ${PKG_BUILD}/.${TARGET_NAME}/gsplus ${INSTALL}/usr/bin/
  install -m 0755 ${PKG_DIR}/scripts/gsplusstart.sh ${INSTALL}/usr/bin/
  mkdir -p ${INSTALL}/usr/config/emuelec/configs/gsplus/gptk
  install -m 0644 ${PKG_DIR}/config/gsplus.gptk ${INSTALL}/usr/config/emuelec/configs/gsplus/gptk/
}
