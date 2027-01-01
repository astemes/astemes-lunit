#!/bin/bash
# rv.sh label vi args...
l=$1; v=$2; shift 2
timeout 90 LabVIEWCLI -OperationName RunVI -LabVIEWPath /usr/local/natinst/LabVIEW-2026-64/labviewprofull -LogToConsole TRUE -VIPath "$v" "$@" -Headless > /t/out/$l.log 2>&1; echo "$l exit=$?"; grep -v '^$' /t/out/$l.log | tail -${N:-15}
