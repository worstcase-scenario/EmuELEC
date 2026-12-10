# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026-present Team EmuELEC (https://github.com/EmuELEC)

PKG_NAME="ardens"
PKG_VERSION="5653e15d75e61ce748699bd8f3283deac52c829f"
PKG_LICENSE="MIT"
PKG_SITE="https://github.com/tiberiusbrown/ardens"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain"
PKG_DEPENDS_UNPACK="ardens-miniz"
PKG_LONGDESC="Ardens - Arduboy emulator, libretro core"
PKG_TOOLCHAIN="cmake"
PKG_CMAKE_OPTS_TARGET="-DARDENS_LIBRETRO=ON -DARDENS_SDL=OFF"

post_unpack() {
  # miniz is a git submodule and missing from the release tarball
  mkdir -p ${PKG_BUILD}/deps/miniz
  cp -r $(get_build_dir ardens-miniz)/. ${PKG_BUILD}/deps/miniz/
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
  cp ardens_libretro.so ${INSTALL}/usr/lib/libretro/
  cp ${PKG_BUILD}/src/libretro_core/ardens_libretro.info ${INSTALL}/usr/lib/libretro/
}
