* ============================================================================
* core_pex.sp : Fig. 1(i) with the EXTRACTED full layout (03_magic/top/fig1i_pex.sp, I.8)
* Karthik Karanam, 2025102038, VLSI Design course project, Monsoon 2026
*
* Same drivers and load inverters as 02_spice/full/fig1i_core.sp; the circuit
* under test is one instance XCUT, so internal nets are probed as xcut.<net> (a0..b3, c0, s0..s3,
* c4; the clock pin is node ck). Supplies: vdd_ff (DFFs), vdd_core (adder), vdd_drv, vdd_load.
* Instance order: drivers, circuit under test, loads (kept fixed, ngspice size cache).
* ============================================================================
* Needs: model file, 02_spice/lib/common.sp, 03_magic/top/fig1i_pex.sp
* ---- data drivers
XDa0 a0_src da0 vdd_drv 0 drv
XDa1 a1_src da1 vdd_drv 0 drv
XDa2 a2_src da2 vdd_drv 0 drv
XDa3 a3_src da3 vdd_drv 0 drv
XDb0 b0_src db0 vdd_drv 0 drv
XDb1 b1_src db1 vdd_drv 0 drv
XDb2 b2_src db2 vdd_drv 0 drv
XDb3 b3_src db3 vdd_drv 0 drv
XDc0 c0_src dc0 vdd_drv 0 drv
* ---- clock drivers: the same 14 drivers as fig1i_core.sp, all on the one clock pin "ck"
* (the layout has one clock net), so each flip-flop gets the same drive as in the schematic testbench
XKa0 clk_src ck vdd_drv 0 drv
XKa1 clk_src ck vdd_drv 0 drv
XKa2 clk_src ck vdd_drv 0 drv
XKa3 clk_src ck vdd_drv 0 drv
XKb0 clk_src ck vdd_drv 0 drv
XKb1 clk_src ck vdd_drv 0 drv
XKb2 clk_src ck vdd_drv 0 drv
XKb3 clk_src ck vdd_drv 0 drv
XKc0 clk_src ck vdd_drv 0 drv
XKs0 clk_src ck vdd_drv 0 drv
XKs1 clk_src ck vdd_drv 0 drv
XKs2 clk_src ck vdd_drv 0 drv
XKs3 clk_src ck vdd_drv 0 drv
XKc4 clk_src ck vdd_drv 0 drv
* ---- circuit under test: extracted layout (9 + 5 DFFs, 4-bit CLA, wiring parasitics)
XCUT da0 da1 da2 da3 db0 db1 db2 db3 dc0 ck so0 so1 so2 so3 cout vdd_ff vdd_core 0 fig1i_pex
* ---- load inverters on the registered outputs (handout)
XLs0 so0 ls0 vdd_load 0 inv_load
XLs1 so1 ls1 vdd_load 0 inv_load
XLs2 so2 ls2 vdd_load 0 inv_load
XLs3 so3 ls3 vdd_load 0 inv_load
XLc4 cout lc4 vdd_load 0 inv_load
