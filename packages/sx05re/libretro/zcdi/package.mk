# SPDX-License-Identifier: GPL-2.0-or-later

PKG_NAME="zcdi"
PKG_VERSION="dacbfc991973aa72589a09f192348583fae1b956"
PKG_LICENSE="GPL-3.0-or-later"
PKG_SITE="https://github.com/pastisme/zcdi"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Philips CD-i libretro core with Digital Video Cartridge support"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
    cp zcdi_libretro.so ${INSTALL}/usr/lib/libretro
    cp ${PKG_BUILD}/src/libretro/zcdi_libretro.info ${INSTALL}/usr/lib/libretro
}
