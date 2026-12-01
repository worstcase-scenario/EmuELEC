#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

gptokeyb 1 amiberry &
. /etc/profile
export SDL_AUDIODRIVER=alsa
cd /storage/.config/amiberry || exit 1
amiberry --log >> /emuelec/logs/amiberry.log 2>&1
killall gptokeyb 2>/dev/null
