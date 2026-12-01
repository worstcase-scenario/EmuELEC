#!/bin/bash

. /etc/profile

CONF_DIR="/storage/.config/ARMSX2"
DEF_DIR="/usr/config/emuelec/configs/armsx2"
BIOS_DIR="/storage/roms/bios/pcsx2/bios"

# BIOS is shared with the libretro core
mkdir -p "${CONF_DIR}/inis" "${BIOS_DIR}"
[ -L "${CONF_DIR}/bios" ] || ln -s "${BIOS_DIR}" "${CONF_DIR}/bios"

# Full default INI on first start (a partial one would be reset by the emulator)
[ -f "${CONF_DIR}/inis/PCSX2.ini" ] || cp "${DEF_DIR}/PCSX2.ini" "${CONF_DIR}/inis/"

# Find a PS2 BIOS (4 MB with a ROMDIR table, other 4 MB ROMs like 64DD_IPL.bin
# don't have one) in BIOS_DIR, else copy one from /storage/roms/bios
is_ps2bios() { [ -f "$1" ] && [ "$(wc -c < "$1")" -eq 4194304 ] && head -c 16384 "$1" | grep -q ROMDIR; }
BIOS=""
for f in "${BIOS_DIR}"/*; do is_ps2bios "$f" && { BIOS="$f"; break; }; done
if [ -z "${BIOS}" ]; then
    for f in /storage/roms/bios/*; do
        is_ps2bios "$f" && { cp "$f" "${BIOS_DIR}/"; BIOS="$f"; break; }
    done
fi

# Set BIOS in INI if not configured
[ -n "${BIOS}" ] && sed -i "s|^BIOS =[[:space:]]*$|BIOS = ${BIOS##*/}|" "${CONF_DIR}/inis/PCSX2.ini"

# CUE sheets are not supported, pass the first BIN instead
ROM="${1}"
if [ "${ROM##*.}" = "cue" ]; then
    BIN=$(sed -n 's/^FILE "\(.*\)".*/\1/p' "${ROM}" | head -n1 | tr -d '\r')
    [ -n "${BIN}" ] && ROM="$(dirname "${ROM}")/${BIN}"
fi

# Controller bindings from the connected pads (disable with armsx2_auto_gamepad=0)
[ "$(get_ee_setting armsx2_auto_gamepad)" != "0" ] && set_armsx2_joy.sh

# ES options, only for this start: the old values are restored on exit
INI="${CONF_DIR}/inis/PCSX2.ini"
setini() { sed -i "\%^\[$1\]%,\%^\[% s|^$2 *=.*|$2 = $3|" "${INI}"; }
OLD=()
ovr() { [ -n "$3" ] || return; OLD+=("$1" "$2" "$(sed -n "\%^\[$1\]%,\%^\[% s|^$2 *= *||p" "${INI}")"); setini "$@"; }
ovr EmuCore/GS upscale_multiplier "${EE_IRES}"
ovr EmuCore/GS OsdShowFPS "${EE_FPS}"
case "${EE_ASPECT}" in
    16:9)    ovr EmuCore/GS AspectRatio "16:9"; ovr EmuCore EnableWideScreenPatches true ;;
    4:3)     ovr EmuCore/GS AspectRatio "4:3"; ovr EmuCore EnableWideScreenPatches false ;;
    stretch) ovr EmuCore/GS AspectRatio "Stretch" ;;
esac

/usr/share/armsx2SA/armsx2-sdl "${ROM}"
RC=$?
for ((i = 0; i < ${#OLD[@]}; i += 3)); do [ -n "${OLD[i+2]}" ] && setini "${OLD[@]:i:3}"; done
exit ${RC}
