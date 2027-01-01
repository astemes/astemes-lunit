#!/bin/bash
# print2.sh container prefix file...   renders in place (deps resolved) to png/<prefix>_<name>.N.png
S=/tmp/claude-0/s/882481090479/scratchpad; c=$1; p=$2; shift 2
for f in "$@"; do o=${p}_$(basename "$f" | tr ' ' '_').html; rm -f $S/w/out/$o
docker exec $c timeout -k 5 90 LabVIEWCLI -OperationName PrintToSingleFileHtml -AdditionalOperationDirectory /vidiff/tools -VI "$f" -OutputPath "/vidiff/out/$o" -c -o -LogToConsole TRUE -LabVIEWPath /usr/local/natinst/LabVIEW-2026-64/labviewprofull -Headless > $S/w/out/$o.log 2>&1; ls -la $S/w/out/$o | cut -c20-; done
