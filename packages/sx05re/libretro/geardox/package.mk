# SPDX-License-Identifier: GPL-2.0-or-later

PKG_NAME="geardox"
PKG_VERSION="c8f243d84f01ef596352e4f1b523c5ead62e68ca" # 0.0.8
PKG_LICENSE="GPLv3"
PKG_SITE="https://github.com/drhelius/Geardox"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Geardox - MS-DOS PC emulator (libretro core)"
PKG_TOOLCHAIN="make"

make_target() {
  make -C platforms/libretro platform=unix
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
  cp platforms/libretro/geardox_libretro.so ${INSTALL}/usr/lib/libretro/
}
