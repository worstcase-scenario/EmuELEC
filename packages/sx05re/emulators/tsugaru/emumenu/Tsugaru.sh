#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

gptokeyb 1 tsugaru &
tsugarustart.sh
killall gptokeyb 2>/dev/null
