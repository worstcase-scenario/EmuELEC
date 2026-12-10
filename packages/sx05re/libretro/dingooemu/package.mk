# SPDX-License-Identifier: GPL-2.0-or-later

PKG_NAME="dingooemu"
PKG_VERSION="806795fe1bb236280bf8f34f99678f45fc80a538"
PKG_ARCH="aarch64"
PKG_LICENSE="BSD-3-Clause"
PKG_SITE="https://github.com/AloysHF/DingooEmu"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain cargo:host"
PKG_LONGDESC="Dingoo A320 and Gemei A330 libretro core"
PKG_TOOLCHAIN="manual"

make_target() {
  cd ${PKG_BUILD}
  export RUSTC_LINKER=${CC}
  cargo build --target ${TARGET_NAME} --release --locked -p dingooemu-libretro
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
    cp ${PKG_BUILD}/.${TARGET_NAME}/target/${TARGET_NAME}/release/libdingooemu.so ${INSTALL}/usr/lib/libretro/dingooemu_libretro.so
    cp ${PKG_BUILD}/crates/dingooemu-libretro/dingooemu_libretro.info ${INSTALL}/usr/lib/libretro
}
