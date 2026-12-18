#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later

. /etc/profile

CONF=/storage/.config/vpinball-bgfx
if [ ! -f "${CONF}/VPinballX.ini" ]; then
  mkdir -p "${CONF}"
  cp /usr/config/vpinball-bgfx/VPinballX.ini "${CONF}/"
fi

# PinMAME falls back to ~/.pinmame for tables without a pinmame folder next to them
mkdir -p /storage/roms/vpinball/pinmame
[ -e /storage/.pinmame ] || ln -s /storage/roms/vpinball/pinmame /storage/.pinmame

export SDL_VIDEODRIVER=kmsdrm

# Mali VK_KHR_display outputs alpha=0 -> make osd0 opaque (2 = None)
modetest -M meson -w 31:"pixel blend mode":2 >/dev/null 2>&1

/usr/lib/vpinball-bgfx/VPinballX_BGFX -PrefPath "${CONF}/" ${1:+-Play "${1}"}

# Restore default (0 = Pre-multiplied)
modetest -M meson -w 31:"pixel blend mode":0 >/dev/null 2>&1
