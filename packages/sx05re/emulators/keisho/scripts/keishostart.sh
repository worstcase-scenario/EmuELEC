#!/bin/bash

. /etc/profile

# gptokeyb (kill hotkey) sends Esc for Select, which is Keisho's exit key:
# unbind it, quitting stays on Guide + Start and the EmuELEC hotkey
INI="/storage/.config/keisho/keisho.ini"
mkdir -p "${INI%/*}"
[ -f "${INI}" ] || echo "key_exit =" > "${INI}"
sed -i 's/^key_exit = Escape$/key_exit =/' "${INI}"

# ES options, only for this start: the old values are restored on exit (no old value = key removed)
setkey() { sed -i "/^$1 *=/d" "${INI}"; [ -n "$2" ] && echo "$1 = $2" >> "${INI}"; }
OLD=()
ovr() { [ -n "$2" ] || return; OLD+=("$1" "$(sed -n "s/^$1 *= *//p" "${INI}")"); setkey "$@"; }
ovr aspect_mode "${EE_ASPECT}"
ovr show_fps "${EE_FPS}"

# GLES/SW: without a fixed fullscreen mode the GL window switches the display mode under
# KMSDRM and leaves it behind (small exit splash), so pin it to the current resolution
read -r W H <<< "$(get_resolution)"
setkey fullscreen_resolution "${W}x${H}"

# Mali output has alpha < 1 -> make osd0 opaque (2 = None), restore after
if [ -n "${1}" ]; then
  GAME=("${1}")
else
  GAME=(--model1-rom-dir /storage/roms/model1 --model2-rom-dir /storage/roms/model2 --model3-rom-dir /storage/roms/model3)
fi
modetest -M meson -w 31:"pixel blend mode":2 >/dev/null 2>&1
cd /usr/share/keisho && ./keisho --fullscreen --graphics-backend "${2:-vulkan}" ${EE_IRES:+--render-scale ${EE_IRES}} "${GAME[@]}"
RC=$?
for ((i = 0; i < ${#OLD[@]}; i += 2)); do setkey "${OLD[@]:i:2}"; done
modetest -M meson -w 31:"pixel blend mode":0 >/dev/null 2>&1
exit $RC
