#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

gptokeyb 1 Vita3K &
echo MENU > /tmp/menu.psvita
vita3kstart.sh /tmp/menu.psvita
killall gptokeyb 2>/dev/null
