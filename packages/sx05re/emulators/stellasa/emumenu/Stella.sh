#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

# The launcher does not react to the gamepad: map it to arrows, Enter (A), Esc (B), Tab (X)
printf 'up = up\ndown = down\nleft = left\nright = right\na = enter\nb = esc\nx = tab\n' > /tmp/stella_menu.gptk
gptokeyb 1 stella -c /tmp/stella_menu.gptk &
stella.sh
killall gptokeyb 2>/dev/null
