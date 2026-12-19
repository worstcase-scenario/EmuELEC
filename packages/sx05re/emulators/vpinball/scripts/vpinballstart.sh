#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later

. /etc/profile

CONF=/storage/.config/vpinball
if [ ! -f "${CONF}/VPinballX.ini" ]; then
  mkdir -p "${CONF}"
  cp /usr/config/vpinball/VPinballX.ini "${CONF}/"
fi

# PinMAME falls back to ~/.pinmame for tables without a pinmame folder next to them
mkdir -p /storage/roms/vpinball/pinmame
[ -e /storage/.pinmame ] || ln -s /storage/roms/vpinball/pinmame /storage/.pinmame

export SDL_VIDEODRIVER=kmsdrm
/usr/lib/vpinball/VPinballX_GL -PrefPath "${CONF}/" ${1:+-Play "${1}"}
