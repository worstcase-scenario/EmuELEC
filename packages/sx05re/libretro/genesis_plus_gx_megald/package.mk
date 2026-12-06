# SPDX-License-Identifier: GPL-2.0-or-later
# Genesis Plus GX with Pioneer LaserActive Mega LD (SEGA PAC) support, ported from ares

PKG_NAME="genesis_plus_gx_megald"
PKG_VERSION="51348f65738b0c75f4b8b4488fbc67645e3769af"
PKG_ARCH="any"
PKG_LICENSE="Non-commercial"
PKG_SITE="https://github.com/libretro/Genesis-Plus-GX"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Genesis Plus GX libretro core with LaserActive Mega LD support"
PKG_TOOLCHAIN="make"

make_target() {
  make -f Makefile.libretro
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
  cp genesis_plus_gx_libretro.so ${INSTALL}/usr/lib/libretro/${PKG_NAME}_libretro.so
}
