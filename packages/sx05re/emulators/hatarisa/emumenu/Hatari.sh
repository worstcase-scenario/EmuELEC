#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later

# Select opens the Hatari options via Pause (gptokeyb has no F12)
sed -e 's/^kOptions = F12$/kOptions = Pause/' -e 's/^kPause = Pause$/kPause =/' /storage/.config/hatari/conf/Atari-ST-default.cfg > /tmp/hatari_menu.cfg
printf 'back = pause\nup = up\ndown = down\nleft = left\nright = right\na = enter\nb = esc\n' > /tmp/hatari_menu.gptk
gptokeyb 1 hatari -c /tmp/hatari_menu.gptk &
hatari.start /tmp/hatari_menu.cfg
killall gptokeyb 2>/dev/null
