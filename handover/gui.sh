#!/bin/bash
# gui.sh start NAME | gui.sh NAME 'xdotool args;...' ; always screenshots to t/shot_NAME.png
S=/tmp/claude-0/s/882481090479/scratchpad
if [ "$1" = start ]; then n=$2; docker run -d --rm --init --name $n --network none --shm-size 1g -v $S/t:/t -v $S/wt:/wt -e LANG=C.UTF-8 --entrypoint sleep lvlunit infinity >/dev/null
docker exec $n bash -c 'sed -i "s/unattended=True/unattended=False/" /root/natinst/.config/LabVIEW-2026/*.conf; for f in /root/natinst/.config/LabVIEW-2026/*.conf; do printf "SuperSecretPrivateSpecialStuff=True\nautoerr=3\nExternalNodesEnabled=True\n" >> $f; done'
docker exec -d $n bash -c 'Xvfb :99 -screen 0 1900x1200x24 >/tmp/x.log 2>&1 & sleep 1; export DISPLAY=:99; openbox & cd /tmp; /usr/local/natinst/LabVIEW-2026-64/labviewprofull >/tmp/lv.log 2>&1'; exit; fi
n=$1; shift; docker exec -e DISPLAY=:99 $n bash -c "$*"; sleep ${W:-1}; docker exec -e DISPLAY=:99 $n import -window root /t/shot_$n.png
