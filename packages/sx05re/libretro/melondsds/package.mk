# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026-present Team EmuELEC (https://github.com/EmuELEC)

PKG_NAME="melondsds"
PKG_VERSION="f394adbacb5722ee97c1b37c8064da9a25818310"
PKG_LICENSE="GPLv3"
PKG_SITE="https://github.com/JesseTG/melonds-ds"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="melonDS DS - Nintendo DS/DSi libretro core based on melonDS"
PKG_TOOLCHAIN="cmake"
PKG_CMAKE_OPTS_TARGET="-DENABLE_OPENGL=OFF -DCMAKE_BUILD_TYPE=Release"

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
  cp src/libretro/melondsds_libretro.so ${INSTALL}/usr/lib/libretro/
  cp melondsds_libretro.info ${INSTALL}/usr/lib/libretro/
}
