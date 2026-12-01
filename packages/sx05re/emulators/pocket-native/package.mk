# SPDX-License-Identifier: GPL-2.0-or-later
PKG_NAME="pocket-native"
PKG_VERSION="39b1661cfc82b41a9ce2635dbde834823c7930ec"
PKG_SITE="https://github.com/whovian64/pocket-native"
PKG_URL="${PKG_SITE}.git"
PKG_LICENSE="MIT"
PKG_ARCH="aarch64"
PKG_TOOLCHAIN="manual"
PKG_DEPENDS_TARGET="toolchain rust:host cargo:host"
PKG_LONGDESC="Pocket Native: runtime for recompiled Nintendo 3DS games"

make_target() {
  cargo build --release --locked --target ${TARGET_NAME} -p pocket-native
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/bin
  cp -f ${CARGO_TARGET_DIR}/${TARGET_NAME}/release/pocket-native ${INSTALL}/usr/bin/
  cp -f ${PKG_DIR}/scripts/pocketnativestart.sh ${INSTALL}/usr/bin/
  chmod +x ${INSTALL}/usr/bin/pocketnativestart.sh
  # per-game profiles, only what the runtime reads
  for f in ${PKG_BUILD}/titles/*/profile.toml; do
    d=${INSTALL}/usr/share/pocket-native/titles/$(basename $(dirname ${f}))
    mkdir -p ${d}
    cp -f ${f} ${d}/
  done
}
