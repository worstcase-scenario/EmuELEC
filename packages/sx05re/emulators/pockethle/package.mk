# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present Team EmuELEC (https://github.com/EmuELEC)

PKG_NAME="pockethle"
PKG_VERSION="4218a66c5d588edfa7dbb53974841ecdbc0f299a"
PKG_SHA256=""
PKG_LICENSE="Apache-2.0 OR MIT"
PKG_SITE="https://github.com/guizmox/PocketHLE"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_ARCH="aarch64"
PKG_DEPENDS_TARGET="toolchain rust:host cargo:host llvm:host SDL2 alsa-lib"
PKG_LONGDESC="PocketHLE-Reborn: high-level emulator for Pocket PC / Windows Mobile and Gizmondo games"
PKG_TOOLCHAIN="manual"

make_target() {
  unset CMAKE

  # Static decoder-only FFmpeg for in-game videos, from the tarball Reborn ships
  # (same component list as tools/build-ffmpeg.sh, without the desktop recorder)
  FFMPEG_DIR="${PKG_BUILD}/.ffmpeg"
  mkdir -p "${FFMPEG_DIR}/src"
  tar -xf "${PKG_BUILD}/third-party/ffmpeg/ffmpeg-8.0.1.tar.xz" -C "${FFMPEG_DIR}/src" --strip-components=1
  (
    cd "${FFMPEG_DIR}/src"
    ./configure --prefix="${FFMPEG_DIR}/install" \
      --arch="${TARGET_ARCH}" --target-os="linux" \
      --enable-cross-compile --cross-prefix="${TARGET_PREFIX}" --sysroot="${SYSROOT_PREFIX}" \
      --cc="${CC}" --ar="${AR}" --nm="${NM}" --host-cc="${HOST_CC}" \
      --extra-cflags="${CFLAGS}" --extra-ldflags="${LDFLAGS}" \
      --disable-programs --disable-doc --disable-debug --disable-shared --enable-static \
      --disable-autodetect --disable-network --disable-asm --disable-everything \
      --disable-avfilter --disable-avdevice --enable-avformat --enable-avcodec \
      --enable-avutil --enable-swscale --enable-swresample --enable-protocol=file \
      --enable-demuxer=asf,avi,mov,mpegps,mpegts,matroska,ogg,wav,mp3 \
      --enable-decoder=wmv1,wmv2,wmv3,vc1,mpeg4,msmpeg4v1,msmpeg4v2,msmpeg4v3,mpeg1video,mpeg2video,h263,h264,mjpeg,wmav1,wmav2,mp3float,mp2,aac,vorbis,pcm_s16le,pcm_u8,adpcm_ms,adpcm_ima_wav \
      --enable-parsers --enable-pic
    make -j${CONCURRENCY_MAKE_LEVEL}
    make install
  )
  export POCKETHLE_FFMPEG_STATIC_DIR="${FFMPEG_DIR}/install"

  export PKG_CONFIG_ALLOW_CROSS=1
  # unicorn-engine-sys runs bindgen at build time
  export LIBCLANG_PATH="${TOOLCHAIN}/lib"
  export BINDGEN_EXTRA_CLANG_ARGS="--sysroot=${SYSROOT_PREFIX}"
  cargo build --release --target ${TARGET_NAME} -p pocket-cli \
    --no-default-features --features unicorn,audio-cpal,sdl,video-static
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/bin
  cp -f ${PKG_BUILD}/.${TARGET_NAME}/target/${TARGET_NAME}/release/pockethle ${INSTALL}/usr/bin/
  cp -f ${PKG_DIR}/scripts/pockethlestart.sh ${INSTALL}/usr/bin/
  chmod +x ${INSTALL}/usr/bin/pockethle*
}
