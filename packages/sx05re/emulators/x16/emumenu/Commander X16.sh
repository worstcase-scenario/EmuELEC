#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

gptokeyb 1 x16emu &
x16emustart.sh
killall gptokeyb 2>/dev/null
