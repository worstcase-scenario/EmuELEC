#!/bin/bash

# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2020-present Shanti Gilbert (https://github.com/shantigilbert)

. /etc/profile

CONFIG_DIR="/storage/.local/share/dolphin-emu"

if [ -d "${CONFIG_DIR}" ]; then
	rm -rf "${CONFIG_DIR}"
fi

mkdir -p /storage/.local/share/

if [ ! -L "${CONFIG_DIR}" ]; then
 ln -sf "/emuelec/configs/dolphin-emu" "${CONFIG_DIR}"
fi

mkdir -p /storage/roms/dolphin/dolphin-emu/StateSaves
mkdir -p /storage/roms/dolphin/dolphin-emu/Triforce
mkdir -p /storage/roms/dolphin/dolphin-emu/GameSettings
mkdir -p /storage/.cache/dolphin-emu

AUTOGP=$(get_ee_setting dolphin_auto_gamepad)
if [[ "${AUTOGP}" != "0" ]]; then
	DOLPHIN_WIIMOTE=$(get_ee_setting dolphin_wiimote wii "$(basename "${1}")") set_dolphin_joy.sh
fi

export XDG_CONFIG_HOME=/emuelec/configs
export XDG_DATA_HOME=/storage/roms/dolphin

# ES options, only for this start (command-line config layer)
OPTS=(${EE_IRES:+-C Graphics.Settings.InternalResolution=${EE_IRES}} ${EE_FPS:+-C Graphics.Settings.ShowFPS=${EE_FPS}})
case "${EE_ASPECT}" in
	16:9)    OPTS+=(-C Graphics.Settings.AspectRatio=1 -C Graphics.Settings.wideScreenHack=true) ;;
	4:3)     OPTS+=(-C Graphics.Settings.AspectRatio=2 -C Graphics.Settings.wideScreenHack=false) ;;
	stretch) OPTS+=(-C Graphics.Settings.AspectRatio=3 -C Graphics.Settings.wideScreenHack=true) ;;
esac

if [ "${EE_DEVICE}" == "Amlogic-no" ]; then
	 dolphin-emu-nogui -p drm "${OPTS[@]}" "${1}" 2>&1
else
	fbfix $( emuelec-utils getmainfb )
	dolphin-emu-nogui -p fbdev "${OPTS[@]}" "${1}"
fi