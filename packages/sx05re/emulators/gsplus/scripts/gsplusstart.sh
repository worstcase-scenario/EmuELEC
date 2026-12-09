#!/bin/bash
# SPDX-License-Identifier: GPL-2.0
# Wrapper-script for GSplus (Apple IIgs)

. /etc/profile

ROM="$1"
ROMNAME="${ROM##*/}"
ROMBASE="${ROMNAME%.*}"

CONF_DIR="/storage/.config/emuelec/configs/gsplus"
BIOS_DIR="/storage/roms/bios"

IIGS_ROM=""
for r in ROM.03 ROM.01 ROM; do
  [ -f "${BIOS_DIR}/${r}" ] && IIGS_ROM="${BIOS_DIR}/${r}" && break
done
[ -z "${IIGS_ROM}" ] && { echo "ERROR: No IIgs ROM (ROM.03/ROM.01/ROM) in ${BIOS_DIR}"; exit 1; }

# Create gptk from default on first start
mkdir -p "${CONF_DIR}/gptk"
[ -f "${CONF_DIR}/gptk/gsplus.gptk" ] || cp /usr/config/emuelec/configs/gsplus/gptk/gsplus.gptk "${CONF_DIR}/gptk/"

GPTK_CONFIG="${CONF_DIR}/gptk/${ROMBASE}.gptk"
[ -f "${GPTK_CONFIG}" ] || GPTK_CONFIG="${CONF_DIR}/gptk/gsplus.gptk"

cd "${CONF_DIR}" || exit 1

ARGS=(-rom "${IIGS_ROM}" -fullscreen 1)

if [ -n "${ROM}" ]; then
  case "${ROM##*.}" in
    [dD][sS][kK]|[dD][oO]|[nN][iI][bB]|[wW][oO][zZ])
      ARGS+=(-s6d1 "${ROM}")
      ;;
    [hH][dD][vV])
      ARGS+=(-s7d1 "${ROM}")
      ;;
    *)
      # .2mg/.po by size: 140K -> 5.25", 800K -> 3.5", larger -> SmartPort HD
      SIZE=$(stat -c %s "${ROM}")
      if [ "${SIZE}" -le 150000 ]; then
        ARGS+=(-s6d1 "${ROM}")
      elif [ "${SIZE}" -le 820000 ]; then
        ARGS+=(-s5d1 "${ROM}")
      else
        ARGS+=(-s7d1 "${ROM}")
      fi
      ;;
  esac
fi

killall -9 gptokeyb 2>/dev/null
gptokeyb 1 gsplus -c "${GPTK_CONFIG}" &

/usr/bin/gsplus "${ARGS[@]}"

killall -9 gptokeyb 2>/dev/null
