#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present EmuELEC (https://github.com/EmuELEC/EmuELEC)

. /etc/profile

CONF="/storage/.config/emuelec/configs/zeebx/config.ini"
RUNCONF="/tmp/zeebx.ini"

if [ ! -f "${CONF}" ]; then
  mkdir -p "${CONF%/*}"
  cp /usr/config/emuelec/configs/zeebx/config.ini "${CONF}"
fi

# Without [port1] controller = ..., zeebx-headless leaves port 1 on the keyboard
cp "${CONF}" "${RUNCONF}"
if ! grep -q '^\[port1\]' "${CONF}"; then
  PAD="$(zeebx-headless --controllers | sed -n 's/^  0: //p')"
  [ -n "${PAD}" ] && printf '\n[port1]\ncontroller = "%s"\n' "${PAD}" >> "${RUNCONF}"
fi

SDL_VIDEODRIVER=kmsdrm zeebx-headless --config="${RUNCONF}" "$1"
