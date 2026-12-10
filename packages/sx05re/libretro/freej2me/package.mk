# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2021-present Shanti Gilbert (https://github.com/shantigilbert)

PKG_NAME="freej2me"
PKG_VERSION="2f5df9e0354864a140c80f637a86d058eac70bfe"
PKG_ARCH="any"
PKG_SITE="https://github.com/TASEmulators/freej2me-plus"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain apache-ant:host"
PKG_DEPENDS_UNPACK="jdk-x86_64-zulu"
PKG_SHORTDESC="FreeJ2ME-Plus, a J2ME emulator (libretro)"
PKG_TOOLCHAIN="make"

make_target() {
  # the jar targets Java 5 and needs JDK 8 to build
  JAVA_HOME="$(get_build_dir jdk-x86_64-zulu)" ${TOOLCHAIN}/bin/ant -f ${PKG_BUILD}/build.xml jar-libretro
  make -C ${PKG_BUILD}/src/libretro
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
    cp ${PKG_BUILD}/src/libretro/freej2me_plus_libretro.so ${INSTALL}/usr/lib/libretro/freej2me_libretro.so
    cp ${PKG_BUILD}/build/freej2me_plus-lr.jar ${INSTALL}/usr/lib/libretro

  mkdir -p ${INSTALL}/usr/bin
    cp ${PKG_DIR}/scripts/*.sh ${INSTALL}/usr/bin
}
