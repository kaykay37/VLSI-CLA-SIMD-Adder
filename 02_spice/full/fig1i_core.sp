* ============================================================================
* fig1i_core.sp : the full circuit of Fig. 1(i), schematic level (I.6a)
* Karthik Karanam, 2025102038, VLSI Design course project, Monsoon 2026
*
*   a[3:0], b[3:0], c0 --> 9 input DFFs --> 4-bit CLA --> 5 output DFFs --> s[3:0], cout
* C0 is registered like a and b. The adder outputs (S0..S3, C4) are loaded only by
* the output DFF D inputs; each output DFF Q drives one 20/10 lambda inverter.
* Every data and clock pin comes through its own standard driver, so each flop
* sees the same edges as in the DFF characterisation (I.4).
* Supplies: vdd_ff (14 DFFs), vdd_core (adder), vdd_drv (drivers), vdd_load (load inverters).
* Instance order is fixed (drivers, input DFFs, adder, output DFFs, loads): with this model
* version the ngspice BSIM3 size cache makes the results depend on it.
*
* Include this file in a testbench that defines the sources a0_src..a3_src, b0_src..b3_src,
* c0_src, clk_src and the four supplies, after the model file, common.sp, dff.sp, gates.sp,
* pg.sp, cla.sp, sum.sp and cla4.sp.
* Node names: input DFF D pins da0..dc0, Q pins (adder inputs) a0..a3, b0..b3, c0;
* adder outputs s0..s3, c4; output DFF Q pins so0..so3, cout; clock pins ck_*.
* ============================================================================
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
* ---- clock drivers, one per flip-flop
XKa0 clk_src ck_a0 vdd_drv 0 drv
XKa1 clk_src ck_a1 vdd_drv 0 drv
XKa2 clk_src ck_a2 vdd_drv 0 drv
XKa3 clk_src ck_a3 vdd_drv 0 drv
XKb0 clk_src ck_b0 vdd_drv 0 drv
XKb1 clk_src ck_b1 vdd_drv 0 drv
XKb2 clk_src ck_b2 vdd_drv 0 drv
XKb3 clk_src ck_b3 vdd_drv 0 drv
XKc0 clk_src ck_c0 vdd_drv 0 drv
XKs0 clk_src ck_s0 vdd_drv 0 drv
XKs1 clk_src ck_s1 vdd_drv 0 drv
XKs2 clk_src ck_s2 vdd_drv 0 drv
XKs3 clk_src ck_s3 vdd_drv 0 drv
XKc4 clk_src ck_c4 vdd_drv 0 drv
* ---- input register (9 DFFs)
XFa0 da0 ck_a0 a0 vdd_ff 0 dff
XFa1 da1 ck_a1 a1 vdd_ff 0 dff
XFa2 da2 ck_a2 a2 vdd_ff 0 dff
XFa3 da3 ck_a3 a3 vdd_ff 0 dff
XFb0 db0 ck_b0 b0 vdd_ff 0 dff
XFb1 db1 ck_b1 b1 vdd_ff 0 dff
XFb2 db2 ck_b2 b2 vdd_ff 0 dff
XFb3 db3 ck_b3 b3 vdd_ff 0 dff
XFc0 dc0 ck_c0 c0 vdd_ff 0 dff
* ---- 4-bit carry lookahead adder
XADD a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd_core 0 cla4
* ---- output register (5 DFFs)
XFs0 s0 ck_s0 so0 vdd_ff 0 dff
XFs1 s1 ck_s1 so1 vdd_ff 0 dff
XFs2 s2 ck_s2 so2 vdd_ff 0 dff
XFs3 s3 ck_s3 so3 vdd_ff 0 dff
XFc4 c4 ck_c4 cout vdd_ff 0 dff
* ---- load inverters on the registered outputs (handout)
XLs0 so0 ls0 vdd_load 0 inv_load
XLs1 so1 ls1 vdd_load 0 inv_load
XLs2 so2 ls2 vdd_load 0 inv_load
XLs3 so3 ls3 vdd_load 0 inv_load
XLc4 cout lc4 vdd_load 0 inv_load
