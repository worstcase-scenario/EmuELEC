#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2021-present Shanti Gilbert (https://github.com/shantigilbert)
# Source predefined functions and variables
. /etc/profile
mkdir -p "/storage/.local/share/"
if [ ! -L "/storage/.local/share/flycast" ]; then
    mkdir -p "/storage/roms/bios/dc"
    rm -rf "/storage/.local/share/flycast"
    ln -sf "/storage/roms/bios/dc" "/storage/.local/share/flycast"
fi
AUTOGP=$(get_ee_setting flycast_auto_gamepad)
if [[ "${AUTOGP}" != "0" ]]; then
  mkdir -p "/storage/.config/flycast/mappings"
  set_flycast_joy.sh
fi
flycastcheevos.sh
# Window size must match the display mode, otherwise kmsdrm shows a black screen
read -r W H <<< "$(get_resolution)"
# ES options, only for this start
OPTS=(${EE_IRES:+-config config:rend.Resolution=$((EE_IRES * 480))} ${EE_FPS:+-config config:rend.ShowFPS=${EE_FPS}})
case "${EE_ASPECT}" in
    16:9) OPTS+=(-config config:rend.WideScreen=yes -config config:rend.WidescreenGameHacks=yes) ;;
    4:3)  OPTS+=(-config config:rend.WideScreen=no -config config:rend.WidescreenGameHacks=no) ;;
esac
flycast -config window:fullscreen=yes -config window:width="${W:-1920}" -config window:height="${H:-1080}" "${OPTS[@]}" ${1:+"${1}"}
