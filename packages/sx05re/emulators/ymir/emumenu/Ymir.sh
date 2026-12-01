#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

# Select opens the Ymir settings (F10); from there the menus work with the gamepad
printf 'back = f10\n' > /tmp/ymir_menu.gptk
gptokeyb 1 ymir-sdl3 -c /tmp/ymir_menu.gptk &
ymirstart.sh
killall gptokeyb 2>/dev/null
