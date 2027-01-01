#!/bin/bash
/tmp/claude-0/s/882481090479/scratchpad/gui.sh $1 "[ -n \"$3\" ] || xdotool key ctrl+o; sleep 1.5; w=\$(xdotool search --onlyvisible --name 'Select a File to Open'); xdotool windowmove \$w 700 260; sleep .5; xdotool mousemove 890 610 click --repeat 3 1; sleep .3; xdotool type --delay 25 \"$2\"; sleep .4; xdotool key Return"
