# SPDX-License-Identifier: GPL-2.0-or-later

PKG_NAME="SDL3_ttf"
PKG_VERSION="3.2.2"
PKG_SHA256="63547d58d0185c833213885b635a2c0548201cc8f301e6587c0be1a67e1e045d"
PKG_LICENSE="Zlib"
PKG_SITE="https://github.com/libsdl-org/SDL_ttf"
PKG_URL="${PKG_SITE}/releases/download/release-${PKG_VERSION}/SDL3_ttf-${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain SDL3 freetype"
PKG_LONGDESC="TrueType font library for SDL3"
PKG_TOOLCHAIN="cmake"

PKG_CMAKE_OPTS_TARGET="-DSDLTTF_VENDORED=OFF \
                       -DSDLTTF_SAMPLES=OFF \
                       -DSDLTTF_HARFBUZZ=OFF \
                       -DSDLTTF_PLUTOSVG=OFF"
