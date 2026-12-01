#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

gptokeyb 1 touchhle-sa &
start_touchhle.sh
killall gptokeyb 2>/dev/null
