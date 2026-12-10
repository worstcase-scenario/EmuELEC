# SPDX-License-Identifier: GPL-2.0-or-later

PKG_NAME="pokket"
PKG_VERSION="4bf542953909c4efee926b9a344831f331b7de45"
PKG_LICENSE="GPL-3.0-or-later"
PKG_SITE="https://github.com/mentalfoundry/Pokket"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain"
PKG_DEPENDS_UNPACK="libretro-common"
PKG_LONGDESC="Sony PocketStation libretro core"
PKG_TOOLCHAIN="cmake"
PKG_MAKE_OPTS_TARGET="pokket_libretro"

pre_configure_target() {
  # use the packaged libretro.h instead of cloning libretro-common
  PKG_CMAKE_OPTS_TARGET="-DPSEMU_BUILD_DESKTOP=OFF \
                         -DPSEMU_BUILD_TESTS=OFF \
                         -DFETCHCONTENT_SOURCE_DIR_LIBRETRO-COMMON=$(get_build_dir libretro-common)"
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
    cp pokket_libretro.so ${INSTALL}/usr/lib/libretro
}
