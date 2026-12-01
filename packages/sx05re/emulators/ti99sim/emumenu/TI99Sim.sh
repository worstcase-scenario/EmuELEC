#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

gptokeyb 1 ti99sim-sdl &
ti99sdlstart.sh
killall gptokeyb 2>/dev/null
