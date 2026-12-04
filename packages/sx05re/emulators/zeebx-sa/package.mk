# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present EmuELEC (https://github.com/EmuELEC/EmuELEC)

PKG_NAME="zeebx-sa"
PKG_VERSION="4989b6c8f1b5879179e4f0bb363aaff0fd032801"
PKG_ARCH="aarch64"
PKG_LICENSE="GPL-2.0-or-later"
PKG_SITE="https://github.com/ZeebxTeam/zeebx-emu"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain cargo:host cmake:host ninja:host libdrm alsa-lib systemd"
PKG_LONGDESC="Zeebx standalone (zeebx-headless with an SDL2 window)"
PKG_TOOLCHAIN="manual"

make_target() {
  # dynarmic builds its C++ part through the cmake crate
  # the cmake crate takes $CMAKE as the binary path; EmuELEC's $CMAKE carries arguments
  export CMAKE_TOOLCHAIN_FILE="${CMAKE_CONF}"
  unset CMAKE
  # target linker for cargo
  export CARGO_TARGET_$(echo ${TARGET_NAME} | tr a-z- A-Z_)_LINKER="${CC}"
  # pkg-config for alsa-sys / libudev-sys
  export PKG_CONFIG_ALLOW_CROSS=1
  # built-in SDL2: KMSDRM only (sdl2-sys takes no CMake options, only a toolchain file)
  cat > ${PKG_BUILD}/sdl2-toolchain.cmake <<EOF
include(${CMAKE_CONF})
set(SDL_X11 OFF CACHE BOOL "" FORCE)
set(SDL_WAYLAND OFF CACHE BOOL "" FORCE)
set(SDL_KMSDRM ON CACHE BOOL "" FORCE)
EOF
  export SDL2_TOOLCHAIN=${PKG_BUILD}/sdl2-toolchain.cmake
  cargo build --release --locked -p zeebx-headless --features sdl --target ${TARGET_NAME}
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/bin ${INSTALL}/usr/config/emuelec/configs/zeebx
  cp ${PKG_BUILD}/.${TARGET_NAME}/target/${TARGET_NAME}/release/zeebx-headless ${INSTALL}/usr/bin/
  cp ${PKG_DIR}/scripts/zeebxstart.sh ${INSTALL}/usr/bin/
  chmod +x ${INSTALL}/usr/bin/zeebx-headless ${INSTALL}/usr/bin/zeebxstart.sh
  cp ${PKG_DIR}/config/config.ini ${INSTALL}/usr/config/emuelec/configs/zeebx/
}
