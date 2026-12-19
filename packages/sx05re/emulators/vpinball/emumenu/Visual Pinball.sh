#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

gptokeyb 1 VPinballX_BGFX &
vpinballstart.sh
killall gptokeyb 2>/dev/null
