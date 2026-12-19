# SPDX-License-Identifier: GPL-3.0-or-later
PKG_NAME="vpinball"
PKG_VERSION="246c9ecb3dfcee2268534d04b43ee725d607a859"
PKG_ARCH="aarch64"
PKG_LICENSE="GPL-3.0-or-later"
PKG_SITE="https://github.com/vpinball/vpinball"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain SDL3 SDL3_image freetype harfbuzz zlib systemd libgpiod libfmt autoconf:host automake:host libtool:host"
PKG_SHORTDESC="Visual Pinball X standalone (BGFX, Vulkan through VK_KHR_display)"
PKG_TOOLCHAIN="manual"

make_target() {
  cd ${PKG_BUILD}
  # external.sh downloads ~20 archives: retry on network errors and show them
  mkdir -p .bin
  printf '#!/bin/sh\nexec %s -fS --retry 10 --retry-all-errors --retry-delay 10 "$@"\n' "$(command -v curl)" > .bin/curl
  chmod +x .bin/curl
  export PATH=${PKG_BUILD}/.bin:${PATH}
  export CMAKE_TOOLCHAIN_FILE=${CMAKE_CONF}
  export VPX_HOST=${TARGET_NAME}
  export VPX_HOST_CC=${HOST_CC} VPX_HOST_CXX=${HOST_CXX}
  export VPX_BGFX_PATCH=${PKG_DIR}/bgfx/0001-vk-khr-display-surface.patch
  export CXXFLAGS="${CXXFLAGS} -isystem ${PKG_DIR}/compat -include cstddef -include cstdint -D_Float16=__fp16"   # GCC 12: no <format>, no C++ _Float16, fewer implicit includes
  mkdir -p third-party/include third-party/build-libs/linux-aarch64 third-party/runtime-libs/linux-aarch64
  ./platforms/linux-aarch64/external.sh
  cp -a ${SYSROOT_PREFIX}/usr/lib/libSDL3{,_image}.so* third-party/runtime-libs/linux-aarch64/
  cmake -DCMAKE_TOOLCHAIN_FILE=${CMAKE_CONF} -DPLATFORM=linux -DARCH=aarch64 -DRENDERER=BGFX -DENABLE_XR=OFF \
        -DCMAKE_BUILD_TYPE=Release -B build
  cmake --build build -- -j${CONCURRENCY_MAKE_LEVEL}
}

makeinstall_target() {
  local d=${INSTALL}/usr/lib/vpinball
  mkdir -p ${d} ${INSTALL}/usr/bin
  cp -a ${PKG_BUILD}/build/{VPinballX_BGFX,assets,scripts,plugins,*.so*} ${d}/
  rm -rf ${d}/libSDL3.so* ${d}/libSDL3_image.so* ${d}/plugins/*/libSDL3.so* ${d}/plugins/*/libSDL3_image.so* ${d}/plugins/hello*
  find ${d} -type f \( -name "*.so*" -o -name VPinballX_BGFX \) -exec ${STRIP} --strip-unneeded {} \;
  cp ${PKG_DIR}/scripts/vpinballstart.sh ${INSTALL}/usr/bin/
  mkdir -p ${INSTALL}/usr/config/vpinball
  cp ${PKG_DIR}/config/VPinballX.ini ${INSTALL}/usr/config/vpinball/
  chmod +x ${INSTALL}/usr/bin/vpinballstart.sh
  mkdir -p ${INSTALL}/usr/bin/emumenus
  cp ${PKG_DIR}/emumenu/*.sh ${INSTALL}/usr/bin/emumenus/
}
