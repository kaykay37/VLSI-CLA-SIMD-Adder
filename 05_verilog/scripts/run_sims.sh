#!/usr/bin/env bash
# run_sims.sh : compile and run every Part III testbench with Icarus Verilog.
# Karthik Karanam (2025102038). Run from anywhere: bash 05_verilog/scripts/run_sims.sh
# Logs go to 05_verilog/logs/, VCDs to 05_verilog/logs/vcd/. Exit code 1 if any TB reports
# errors or does not print its RESULT line.
set -u
cd "$(dirname "$0")/.."
RTL="rtl/cla4.v rtl/carry_gate.v rtl/simd_adder8.v rtl/cla4_top.v rtl/simd8_top.v"
mkdir -p logs/vcd build
fail=0
{ echo "date: $(date -u +%Y-%m-%dT%H:%M:%SZ)"; iverilog -V 2>&1 | head -1; } > logs/sim_env.txt
for tb in tb_cla4_exh tb_simd8_exh tb_cla4_dir tb_simd8_dir tb_cla4_top tb_simd8_top; do
    log=logs/${tb}.log
    if ! iverilog -g2005 -Wall -o build/${tb}.vvp $RTL tb/${tb}.v > logs/${tb}.compile.txt 2>&1; then
        echo "COMPILE FAILED: $tb"; cat logs/${tb}.compile.txt; fail=1; continue
    fi
    (cd logs/vcd && vvp -n ../../build/${tb}.vvp) > $log 2>&1
    res=$(grep "^RESULT" $log | tail -1)
    echo "$res"
    if [ -z "$res" ] || ! echo "$res" | grep -q " 0 errors"; then fail=1; fi
done
exit $fail
