pkill -f headless; pkill -f labviewprofull; sleep 1; rm -rf /root/.astemes/lunit/index /root/.astemes/lunit/config.ini
for i in 1 2; do N=3 timeout 200 /t/rv.sh d_$1_$i "/wt/$1/sandbox/Benchmark/Run Benchmark.vi" "$2" 1 | grep -A1 "output" | tail -1 | sed "s#^#$1 run $i: #"; done
