cd /tmp/claude-0/s/882481090479/scratchpad; docker kill g1 >/dev/null; sleep 1; ./gui.sh start g1; sleep 17; W=.1 ./c.sh g1 1060,719 w:.8; W=.1 ./open.sh g1 "$1" 1 >/dev/null 2>&1; sleep ${2:-3}
