# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present EmuELEC

PKG_NAME="galaksija"
PKG_VERSION="185758296c17f59cba832511139381a197986474"
PKG_ARCH="any"
PKG_LICENSE="Public Domain"
PKG_SITE="https://github.com/libretro/galaxy-libretro"
PKG_URL="${PKG_SITE}.git"
GET_HANDLER_SUPPORT="git"
PKG_DEPENDS_TARGET="toolchain"
PKG_SECTION="emuelec/emulators"
PKG_SHORTDESC="Galaksija libretro core"
PKG_LONGDESC="Libretro core for the Galaksija, a Z80 build-it-yourself home computer from Yugoslavia (1983)."
PKG_TOOLCHAIN="manual"

make_target() {
  make -C ${PKG_BUILD} platform=unix CC="${CC}" AR="${AR}" DEBUG=0 -j${CONCURRENCY_MAKE_LEVEL}
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
  cp ${PKG_BUILD}/galaksija_libretro.so ${INSTALL}/usr/lib/libretro/
}
