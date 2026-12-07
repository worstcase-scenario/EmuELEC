#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later

. /etc/profile

CONF=/storage/.config/vpinball
if [ ! -f "${CONF}/VPinballX.ini" ]; then
  mkdir -p "${CONF}"
  cp /usr/config/vpinball/VPinballX.ini "${CONF}/"
fi

export SDL_VIDEODRIVER=kmsdrm
/usr/lib/vpinball/VPinballX_GL -PrefPath "${CONF}/" -Play "${1}"
