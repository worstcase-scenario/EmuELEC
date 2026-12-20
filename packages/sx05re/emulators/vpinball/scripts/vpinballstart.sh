#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later

. /etc/profile

CONF=/storage/.config/vpinball
if [ ! -f "${CONF}/VPinballX.ini" ]; then
  mkdir -p "${CONF}"
  cp /usr/config/vpinball/VPinballX.ini "${CONF}/"
fi

# ES options: only the ones set in ES are written, the rest keep the in-game setting
ROM="${1##*/}"
opt() { get_ee_setting "vpinball_${1}" vpinball "${ROM}"; }
set_player() {
  sed -i -e "/^\[Player\]/,/^\[/{/^${1} *=/d}" -e "/^\[Player\]/a ${1} = ${2}" "${CONF}/VPinballX.ini"
}
grep -q '^\[Player\]' "${CONF}/VPinballX.ini" || printf '[Player]\n' >> "${CONF}/VPinballX.ini"

V=$(opt render); [ -n "${V}" ] && set_player AAFactor "${V}"
case "$(opt reflections)" in
  none) set_player PFReflection 0 ;; balls) set_player PFReflection 1 ;; static) set_player PFReflection 2 ;;
  staticballs) set_player PFReflection 3 ;; unsynced) set_player PFReflection 4 ;; dynamic) set_player PFReflection 5 ;;
esac
case "$(opt aa)" in
  off) set_player FXAA 0 ;; fxaa_fast) set_player FXAA 1 ;; fxaa) set_player FXAA 2 ;; fxaa_quality) set_player FXAA 3 ;;
  nfaa) set_player FXAA 4 ;; dlaa) set_player FXAA 5 ;; smaa) set_player FXAA 6 ;; faaa) set_player FXAA 7 ;;
esac
case "$(opt ao)" in
  off) set_player DisableAO 1 ;;
  static) set_player DisableAO 0; set_player DynamicAO 0 ;;
  dynamic) set_player DisableAO 0; set_player DynamicAO 1 ;;
esac
case "$(opt aniso)" in
  on) set_player ForceAnisotropicFiltering 1 ;; off) set_player ForceAnisotropicFiltering 0 ;;
esac
V=$(opt prerender); [ -n "${V}" ] && set_player MaxPrerenderedFrames "${V}"
case "$(opt ssr)" in
  on) set_player SSRefl 1 ;; off) set_player SSRefl 0 ;;
esac
case "$(opt bloom)" in
  on) set_player ForceBloomOff 0 ;; off) set_player ForceBloomOff 1 ;;
esac
case "$(opt blur)" in
  on) set_player ForceMotionBlurOff 0 ;; off) set_player ForceMotionBlurOff 1 ;;
esac
case "$(opt fps)" in
  off) set_player ShowFPS 0 ;; fps) set_player ShowFPS 1 ;; full) set_player ShowFPS 2 ;;
esac

# PinMAME falls back to ~/.pinmame for tables without a pinmame folder next to them
mkdir -p /storage/roms/vpinball/pinmame
[ -e /storage/.pinmame ] || ln -s /storage/roms/vpinball/pinmame /storage/.pinmame

export SDL_VIDEODRIVER=kmsdrm
/usr/lib/vpinball/VPinballX_BGFX -PrefPath "${CONF}/" ${1:+-Play "${1}"}
