#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

gptokeyb 1 biginstinct &
biginstinctstart.sh
killall gptokeyb 2>/dev/null
