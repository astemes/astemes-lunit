#!/bin/bash
# suite.sh tree parallel
rm -f /root/.astemes/lunit/config.ini; /t/run.sh suite_$1_$2 "/wt/$1/tests" TRUE $2; pkill -f headless
