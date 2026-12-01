#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

gptokeyb 1 duckstation-nogui &
duckstation.sh duckstation_gui.pbp
killall gptokeyb 2>/dev/null
