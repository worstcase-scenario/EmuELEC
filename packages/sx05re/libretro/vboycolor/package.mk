PKG_NAME="vboycolor"
PKG_VERSION="9d1e5178a913d7244cd8d9ae0c3054f79915fc62"
PKG_LICENSE="GPLv3"
PKG_SITE="https://github.com/yuk27/VBoyColor"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Virtual Boy in color (Beetle VB + color packs), libretro core"
PKG_TOOLCHAIN="cmake"
PKG_CMAKE_OPTS_TARGET="-DVBC_STATIC_RUNTIME=OFF"

pre_configure_target() {
  PKG_CMAKE_SCRIPT="${PKG_BUILD}/platform/libretro/CMakeLists.txt"
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
  cp vboycolor_libretro.so ${INSTALL}/usr/lib/libretro/
  cp ${PKG_BUILD}/platform/libretro/vboycolor_libretro.info ${INSTALL}/usr/lib/libretro/
}
