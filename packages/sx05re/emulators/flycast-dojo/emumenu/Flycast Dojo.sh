#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

gptokeyb 1 flycastdojo &
flycastdojo.sh /dev/null
killall gptokeyb 2>/dev/null
