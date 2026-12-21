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
getini() { sed -n "\%^\[$1\]%,\%^\[% s|^$2 *= *||p" "${INI}"; }
setini() {
    if [ -z "$3" ]; then sed -i "\%^\[$1\]%,\%^\[% {/^$2 *=/d}" "${INI}"
    elif sed -n "\%^\[$1\]%,\%^\[% {/^$2 *=/p}" "${INI}" | grep -q .; then sed -i "\%^\[$1\]%,\%^\[% s|^$2 *=.*|$2 = $3|" "${INI}"
    else sed -i "\%^\[$1\]%a $2 = $3" "${INI}"; fi
}
OLD=()
ovr() { [ -n "$3" ] || return; OLD+=("$1" "$2" "$(getini "$1" "$2")"); setini "$@"; }
GAME="${1##*/}"
ee() { get_ee_setting "$1" ps2 "${GAME}"; }
ovr EmuCore/GS upscale_multiplier "${EE_IRES}"
# Thread choices: 0 auto, 1 on, 2 off
case "$(ee armsx2_cores)" in
    3) ovr EmuCore/Speedhacks IOPThreadChoice 2; ovr EmuCore/GS GSSplitChoice 2 ;;
    4) ovr EmuCore/Speedhacks IOPThreadChoice 1; ovr EmuCore/GS GSSplitChoice 2 ;;
    5) ovr EmuCore/Speedhacks IOPThreadChoice 1; ovr EmuCore/GS GSSplitChoice 1 ;;
esac
ADV="OsdShowSpeed OsdShowFPS OsdShowVPS OsdShowCPU OsdShowGPU"
DBG="${ADV} OsdShowGPUDebug OsdShowGPUStats OsdShowResolution OsdShowGSStats OsdShowSettings OsdshowPatches OsdShowInputs OsdShowFrameTimes OsdShowVersion OsdShowHardwareInfo OsdShowTextureReplacements"
case "$(ee armsx2_fps)" in
    off)      for k in ${DBG}; do ovr EmuCore/GS ${k} false; done ;;
    on)       ovr EmuCore/GS OsdShowFPS true ;;
    advanced) for k in ${ADV}; do ovr EmuCore/GS ${k} true; done ;;
    debug)    for k in ${DBG}; do ovr EmuCore/GS ${k} true; done ;;
esac
ovr EmuCore/Speedhacks EECycleRate "$(ee armsx2_eecyclerate)"
ovr EmuCore/Speedhacks EECycleSkip "$(ee armsx2_eecycleskip)"
ovr EmuCore/Speedhacks fastCDVD "$(ee armsx2_fastcdvd)"
case "${EE_ASPECT}" in
    16:9)    ovr EmuCore/GS AspectRatio "16:9"; ovr EmuCore EnableWideScreenPatches true ;;
    4:3)     ovr EmuCore/GS AspectRatio "4:3"; ovr EmuCore EnableWideScreenPatches false ;;
    stretch) ovr EmuCore/GS AspectRatio "Stretch" ;;
esac

/usr/share/armsx2SA/armsx2-sdl "${ROM}"
RC=$?
for ((i = 0; i < ${#OLD[@]}; i += 3)); do setini "${OLD[@]:i:3}"; done
exit ${RC}
