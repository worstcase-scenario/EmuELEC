#!/bin/bash

# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2025-present DiegroSan (https://github.com/Diegrosan)

. /etc/profile

# KMSDRM (Amlogic-no) allows only one program on the display: no on-screen keyboard there
if ! grep -q '^COREELEC_DEVICE="Amlogic-no"' /etc/os-release; then
    virtual_keyboard &
    VK_PID=$!
else
    # The host SDL picks its mali video driver there, which has no EGL/Vulkan for flycast-dojo
    export SDL_VIDEODRIVER=kmsdrm
    read -r W H <<< "$(get_resolution)"
    WIN=(-config window:width="${W:-1920}" -config window:height="${H:-1080}")
fi

LOCAL_DATA="/storage/roms/bios/dc_dojo"
LOCAL_HOME="/storage/.local/share/flycast-dojo"
MAP="/storage/.config/flycast-dojo/mappings"

mkdir -p "/storage/.local/share/"
mkdir -p "${LOCAL_DATA}"

if [ ! -d "/storage/.config/flycast-dojo" ]; then
    mkdir -p "/storage/.config/flycast-dojo"
    cp -r "/usr/config/flycast-dojo" "/storage/.config/"
fi

if [ ! -f "/storage/.config/flycast-dojo/emu.cfg" ]; then
    mkdir -p "/storage/.config/flycast-dojo"
    cp -f "/usr/config/flycast-dojo/emu.cfg" "/storage/.config/flycast-dojo/emu.cfg"
fi

if [ ! -L "${LOCAL_HOME}" ]; then
    rm -rf "${LOCAL_HOME}"
    ln -sf "${LOCAL_DATA}" "${LOCAL_HOME}"
fi

PLAYER=$(get_ee_setting global.netplay.nickname)
[ -z "${PLAYER}" ] && PLAYER="PLAYER"
PLAYER="${PLAYER// /_}"

#AUTOGP=$(get_ee_setting flycast_auto_gamepad)
#if [[ "${AUTOGP}" != "0" ]]; then
#    mkdir -p "${MAP}"
#    set_flycastdojo_joy.sh
#fi

#Here is a way I found to access the menu more easily without needing a specific file, being able to access any_name.iso
#The file must be smaller than 1 kb which can be a renamed clean text block
if [ -z "$1" ]; then
    flycastdojo "${WIN[@]}" -config dojo:PlayerName=${PLAYER}
elif [ "$(wc -c < "$1")" -lt $((1 * 1024)) ]; then
    flycastdojo "${WIN[@]}" -config dojo:PlayerName=${PLAYER} -config network:GGPO=yes ""
else
    flycastdojo "${WIN[@]}" -config network:GGPO=no -config dojo:PlayerName=${PLAYER} "$1"
fi
RET=$?

[ -n "$VK_PID" ] && kill $VK_PID 2>/dev/null
exit $RET

