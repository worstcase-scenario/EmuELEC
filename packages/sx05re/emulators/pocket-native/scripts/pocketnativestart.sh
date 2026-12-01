#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later
# pocketnativestart.sh <rom>: plays a game built with the Pocket Native kit,
# found by the ROM's title id in /storage/roms/3ds/pocket-native/<id>

. /etc/profile

ROM="${1}"
ID=$(od -An -tx8 -j 264 -N 8 "${ROM}" | tr -d ' ' | tr a-f A-F)
G=/storage/roms/3ds/pocket-native/${ID}
LOG=/emuelec/logs/pocket-native.log

if [ ! -f "${G}/title.so" ]; then
  echo "no Pocket Native build for ${ID} in ${G}" > ${LOG}
  exit 1
fi
# the kit's copy is decrypted, the ROM may not be
[ -f "${G}/game.3ds" ] && ROM="${G}/game.3ds"

mkdir -p "${G}/data" /storage/.config/pocket-native
export ZAKURO_FAST=1 ZAKURO_KMS=1 ZAKURO_DATA="${G}/data" ZAKURO_RECOMPILED="${G}/title.so" ZAKURO_SHADER_MANIFEST="${G}/data/shaders.txt" ZAKURO_VERTEX_LIST="${G}/vertex/vertex.txt"
export POCKET_NATIVE_TITLES=/usr/share/pocket-native/titles POCKET_NATIVE_CONFIG=/storage/.config/pocket-native

cd "${G}"
# exit status 3: the menu's reset
while true; do
  pocket-native "${ROM}" > "${G}/data/log.txt" 2>&1
  [ $? -eq 3 ] || break
done
