#!/bin/bash
# c.sh NAME tokens... : "x,y" left click; "r:x,y" right; "d:x1,y1:x2,y2" drag; "s:x1,y1:x2,y2" shift-click? ; "k:keys"; "t:text"; "w:sec"; "m:x,y" move; "2:x,y" dblclick
n=$1; shift; o=""
for t in "$@"; do case "$t" in
 r:*) p=${t#r:}; o+="xdotool mousemove ${p/,/ }; sleep .3; xdotool click 3; sleep .6;";;
 2:*) p=${t#2:}; o+="xdotool mousemove ${p/,/ }; sleep .3; xdotool click --repeat 2 --delay 80 1; sleep .5;";;
 S:*) p=${t#S:}; o+="xdotool mousemove ${p/,/ }; sleep .3; xdotool keydown shift; sleep .1; xdotool click 1; sleep .1; xdotool keyup shift; sleep .4;";;
 m:*) p=${t#m:}; o+="xdotool mousemove ${p/,/ }; sleep .4;";;
 d:*) p=${t#d:}; a=${p%%:*}; b=${p##*:}; o+="xdotool mousemove ${a/,/ }; sleep .3; xdotool mousedown 1; sleep .2; xdotool mousemove_relative 4 2; sleep .1; xdotool mousemove ${b/,/ }; sleep .3; xdotool mouseup 1; sleep .5;";;
 k:*) o+="xdotool key ${t#k:}; sleep .4;";;
 t:*) o+="xdotool type --delay 30 $(printf %q "${t#t:}"); sleep .5;";;
 C:*) p=${t#C:}; a=${p%%:*}; b=${p##*:}; m=$(( (${a%%,*}+${b%%,*})/2 )),$(( (${a##*,}+${b##*,})/2 )); o+="xdotool mousemove ${a/,/ }; sleep .2; xdotool keydown ctrl; sleep .2; xdotool mousedown 1; sleep .2; xdotool mousemove ${m/,/ }; sleep .2; xdotool mousemove ${b/,/ }; sleep .3; xdotool mouseup 1; sleep .2; xdotool keyup ctrl; sleep .6;";;
 W:*) p=${t#W:}; for q in ${p//:/ }; do o+="xdotool mousemove ${q/,/ }; sleep .35; xdotool click 1; sleep .35;"; done; o+="xdotool key Escape; sleep .3;";;
 w:*) o+="sleep ${t#w:};";;
 *) o+="xdotool mousemove ${t/,/ }; sleep .3; xdotool click 1; sleep .5;";;
esac; done
W=${W:-.7} /tmp/claude-0/s/882481090479/scratchpad/gui.sh $n "$o"
