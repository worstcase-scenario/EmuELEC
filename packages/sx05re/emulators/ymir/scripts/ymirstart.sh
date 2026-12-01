#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later
. /etc/profile
PROFILE="/storage/.config/ymir"
CFG="${PROFILE}/Ymir.toml"
mkdir -p "${PROFILE}/roms/ipl"
# Ymir identifies the IPL by content, so link every common Saturn BIOS name
for f in saturn_bios.bin sega_101.bin mpr-17933.bin; do
  [ -e "/storage/roms/bios/${f}" ] && ln -sf "/storage/roms/bios/${f}" "${PROFILE}/roms/ipl/${f}"
done

# Ymir.toml is global and rewritten on exit: set every ES option on each start, Ymir default if unset
[ -f "${CFG}" ] || echo "ConfigVersion = 6" > "${CFG}"
ymir_set() { # section key value
  awk -v s="[$1]" -v k="$2" -v v="$3" '
    { t = $0; sub(/^[ \t]+/, "", t) }
    t ~ /^\[/ { if (sec && !done) { print k " = " v; done = 1 } sec = (t == s); if (sec) found = 1 }
    sec && $1 == k && $2 == "=" { if (!done) print k " = " v; done = 1; next }
    { print }
    END { if (!done) { if (!found) print "[" substr(s, 2); print k " = " v } }' "${CFG}" > "${CFG}.tmp" && mv "${CFG}.tmp" "${CFG}"
}
ee() { get_ee_setting "$1" saturn "${ROMNAME}"; }
ROMNAME="$(basename "${1}")"

ymir_set Video.FullScreenMode Borderless true

A="$(ee ymir_aspect)"
case "${A}" in
  auto) ymir_set Video ForceAspectRatio false ;;
  4:3|3:2|16:10|16:9) ymir_set Video ForceAspectRatio true; ymir_set Video ForcedAspect "\"${A}\"" ;;
  *) ;;
esac

R="$(ee ymir_rotation)"
ymir_set Video Rotation "\"${R:-Normal}\""

[ "$(ee ymir_integer)" = "true" ] && V=true || V=false
ymir_set Video ForceIntegerScaling ${V}
[ "$(ee ymir_deinterlace)" = "true" ] && V=true || V=false
ymir_set Video.Enhancements Deinterlace ${V}
[ "$(ee ymir_meshes)" = "true" ] && V=true || V=false
ymir_set Video.Enhancements TransparentMeshes ${V}

ymir-sdl3 -p "${PROFILE}" -f ${1:+"${1}"}
