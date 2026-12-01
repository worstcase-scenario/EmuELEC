#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

gptokeyb 1 keisho &
# Vulkan flickers in the ROM-less game list, OpenGL does not
keishostart.sh "" opengl
killall gptokeyb 2>/dev/null
