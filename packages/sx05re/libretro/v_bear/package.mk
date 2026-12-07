# SPDX-License-Identifier: GPL-3.0-or-later
PKG_NAME="v_bear"
PKG_VERSION="5ed1d9203aeb75e6227ebdc441ef3246c1a2acd9"
PKG_ARCH="aarch64"
PKG_LICENSE="GPL-3.0-or-later"
PKG_SITE="https://github.com/PSGM-Romhacking/v-bear"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain cargo:host"
PKG_SECTION="libretro"
PKG_SHORTDESC="Funtech Super A'Can libretro core"
PKG_TOOLCHAIN="manual"

make_target() {
  cd ${PKG_BUILD}
  export RUSTC_LINKER=${CC}
  cargo build --target ${TARGET_NAME} --release --locked -p v-bear-libretro
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
  cp ${PKG_BUILD}/.${TARGET_NAME}/target/${TARGET_NAME}/release/libv_bear_libretro.so \
     ${INSTALL}/usr/lib/libretro/v_bear_libretro.so
  ${STRIP} ${INSTALL}/usr/lib/libretro/v_bear_libretro.so
  cp ${PKG_BUILD}/crates/v-bear-libretro/v_bear_libretro.info ${INSTALL}/usr/lib/libretro/
}
