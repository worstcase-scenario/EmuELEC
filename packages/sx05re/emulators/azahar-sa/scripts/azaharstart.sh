#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

. /etc/profile

export SDL_VIDEODRIVER=kmsdrm
export XDG_CONFIG_HOME=/storage/.config
export XDG_DATA_HOME=/storage/.config

# ES options, only for this start: the old values are restored on exit
INI=/storage/.config/azahar-emu/sdl2-config.ini
setini() { sed -i "/^\[$1\]/,/^\[/ s/^$2 *=.*/$2 =${3:+ $3}/" "${INI}"; }
OLD=()
ovr() { [ -n "$3" ] && [ -f "${INI}" ] || return; OLD+=("$1" "$2" "$(sed -n "/^\[$1\]/,/^\[/ s/^$2 *= *//p" "${INI}")"); setini "$@"; }
ovr Renderer resolution_factor "${EE_IRES}"
ovr Layout layout_option "${EE_ASPECT}"
gptokeyb azahar -c /emuelec/configs/gptokeyb/azahar.gptk &
azahar --fullscreen "${1}" > /emuelec/logs/azahar.log 2>&1
for ((i = 0; i < ${#OLD[@]}; i += 3)); do setini "${OLD[@]:i:3}"; done
killall gptokeyb
