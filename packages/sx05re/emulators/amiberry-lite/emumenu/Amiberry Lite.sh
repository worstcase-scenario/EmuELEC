#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

gptokeyb 1 amiberry-lite &
. /etc/profile
export SDL_AUDIODRIVER=alsa
cd /storage/.config/amiberry-lite || exit 1
amiberry-lite --log >> /emuelec/logs/amiberry-lite.log 2>&1
killall gptokeyb 2>/dev/null
