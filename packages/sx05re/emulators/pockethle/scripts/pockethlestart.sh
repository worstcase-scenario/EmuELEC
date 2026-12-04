#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present Team EmuELEC (https://github.com/EmuELEC)

. /etc/profile

[ "${EE_DEVICE}" = "Amlogic-no" ] && export SDL_VIDEODRIVER=kmsdrm

# Save data of CAB installs lives below the library root
export POCKETHLE_LIBRARY="/storage/.config/pockethle"
mkdir -p "${POCKETHLE_LIBRARY}"

# Per-game ES option for games drawn for another screen size
SCREEN="$(get_ee_setting pockethle_screen pocketpc "$(basename "$1")")"

# --message-budget 0: the CLI otherwise posts WM_QUIT after 240 messages
/usr/bin/pockethle run --display --max-slices 0 --message-budget 0 ${SCREEN:+--screen "${SCREEN}"} "$1"
