* ============================================================================
* reg8_base8_core.sp : registered context of the baseline 8-bit block (II.4b)
* Karthik Karanam, 2025102038, VLSI Design course project, Monsoon 2026
* Included by the Part II sequential decks after the model file, common.sp, dff_pex.sp,
* base8_pex.sp and the sources (<input>_src, clk_src) and supplies (vdd_ff, vdd_core, vdd_drv, vdd_load).
* 18 input flip-flops (a7..a0, b7..b0, cin0, SIMD_MODE), the extracted 8-bit block, 10 output
* flip-flops (s7..s0, cout0, cout1), one 20/10 lambda load inverter on each output flip-flop Q.
* The flip-flops are the extracted DFF cell (03_magic/cells/dff_pex.sp); the registers are at
* netlist level only, each flip-flop with its own clock driver as in fig1i_core.sp.
* In the baseline the SIMD_MODE flip-flop is kept (same registers and stimulus) but its Q drives nothing.
* Node names: input DFF D pins d_<in>, Q pins = block inputs <in>; block outputs s0..s7, cout0, cout1;
* output DFF Q pins q_<out>; clock pins ck_<flop>. Instance order: drivers, input DFFs, block,
* output DFFs, loads (kept fixed, ngspice size cache).
* ============================================================================
* ---- data drivers
XDa0 a0_src d_a0 vdd_drv 0 drv
XDa1 a1_src d_a1 vdd_drv 0 drv
XDa2 a2_src d_a2 vdd_drv 0 drv
XDa3 a3_src d_a3 vdd_drv 0 drv
XDa4 a4_src d_a4 vdd_drv 0 drv
XDa5 a5_src d_a5 vdd_drv 0 drv
XDa6 a6_src d_a6 vdd_drv 0 drv
XDa7 a7_src d_a7 vdd_drv 0 drv
XDb0 b0_src d_b0 vdd_drv 0 drv
XDb1 b1_src d_b1 vdd_drv 0 drv
XDb2 b2_src d_b2 vdd_drv 0 drv
XDb3 b3_src d_b3 vdd_drv 0 drv
XDb4 b4_src d_b4 vdd_drv 0 drv
XDb5 b5_src d_b5 vdd_drv 0 drv
XDb6 b6_src d_b6 vdd_drv 0 drv
XDb7 b7_src d_b7 vdd_drv 0 drv
XDcin0 cin0_src d_cin0 vdd_drv 0 drv
XDmode mode_src d_mode vdd_drv 0 drv
* ---- clock drivers, one per flip-flop
XKa0 clk_src ck_a0 vdd_drv 0 drv
XKa1 clk_src ck_a1 vdd_drv 0 drv
XKa2 clk_src ck_a2 vdd_drv 0 drv
XKa3 clk_src ck_a3 vdd_drv 0 drv
XKa4 clk_src ck_a4 vdd_drv 0 drv
XKa5 clk_src ck_a5 vdd_drv 0 drv
XKa6 clk_src ck_a6 vdd_drv 0 drv
XKa7 clk_src ck_a7 vdd_drv 0 drv
XKb0 clk_src ck_b0 vdd_drv 0 drv
XKb1 clk_src ck_b1 vdd_drv 0 drv
XKb2 clk_src ck_b2 vdd_drv 0 drv
XKb3 clk_src ck_b3 vdd_drv 0 drv
XKb4 clk_src ck_b4 vdd_drv 0 drv
XKb5 clk_src ck_b5 vdd_drv 0 drv
XKb6 clk_src ck_b6 vdd_drv 0 drv
XKb7 clk_src ck_b7 vdd_drv 0 drv
XKcin0 clk_src ck_cin0 vdd_drv 0 drv
XKmode clk_src ck_mode vdd_drv 0 drv
XKs0 clk_src ck_s0 vdd_drv 0 drv
XKs1 clk_src ck_s1 vdd_drv 0 drv
XKs2 clk_src ck_s2 vdd_drv 0 drv
XKs3 clk_src ck_s3 vdd_drv 0 drv
XKs4 clk_src ck_s4 vdd_drv 0 drv
XKs5 clk_src ck_s5 vdd_drv 0 drv
XKs6 clk_src ck_s6 vdd_drv 0 drv
XKs7 clk_src ck_s7 vdd_drv 0 drv
XKcout0 clk_src ck_cout0 vdd_drv 0 drv
XKcout1 clk_src ck_cout1 vdd_drv 0 drv
* ---- input register (18 DFFs)
XFa0 d_a0 ck_a0 a0 vdd_ff 0 dff_pex
XFa1 d_a1 ck_a1 a1 vdd_ff 0 dff_pex
XFa2 d_a2 ck_a2 a2 vdd_ff 0 dff_pex
XFa3 d_a3 ck_a3 a3 vdd_ff 0 dff_pex
XFa4 d_a4 ck_a4 a4 vdd_ff 0 dff_pex
XFa5 d_a5 ck_a5 a5 vdd_ff 0 dff_pex
XFa6 d_a6 ck_a6 a6 vdd_ff 0 dff_pex
XFa7 d_a7 ck_a7 a7 vdd_ff 0 dff_pex
XFb0 d_b0 ck_b0 b0 vdd_ff 0 dff_pex
XFb1 d_b1 ck_b1 b1 vdd_ff 0 dff_pex
XFb2 d_b2 ck_b2 b2 vdd_ff 0 dff_pex
XFb3 d_b3 ck_b3 b3 vdd_ff 0 dff_pex
XFb4 d_b4 ck_b4 b4 vdd_ff 0 dff_pex
XFb5 d_b5 ck_b5 b5 vdd_ff 0 dff_pex
XFb6 d_b6 ck_b6 b6 vdd_ff 0 dff_pex
XFb7 d_b7 ck_b7 b7 vdd_ff 0 dff_pex
XFcin0 d_cin0 ck_cin0 cin0 vdd_ff 0 dff_pex
XFmode d_mode ck_mode mode vdd_ff 0 dff_pex
* ---- 8-bit block (extracted layout)
XA a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd_core 0 base8_pex
* ---- output register (10 DFFs)
XFs0 s0 ck_s0 q_s0 vdd_ff 0 dff_pex
XFs1 s1 ck_s1 q_s1 vdd_ff 0 dff_pex
XFs2 s2 ck_s2 q_s2 vdd_ff 0 dff_pex
XFs3 s3 ck_s3 q_s3 vdd_ff 0 dff_pex
XFs4 s4 ck_s4 q_s4 vdd_ff 0 dff_pex
XFs5 s5 ck_s5 q_s5 vdd_ff 0 dff_pex
XFs6 s6 ck_s6 q_s6 vdd_ff 0 dff_pex
XFs7 s7 ck_s7 q_s7 vdd_ff 0 dff_pex
XFcout0 cout0 ck_cout0 q_cout0 vdd_ff 0 dff_pex
XFcout1 cout1 ck_cout1 q_cout1 vdd_ff 0 dff_pex
* ---- load inverters on the registered outputs
XL0 q_s0 l_s0 vdd_load 0 inv_load
XL1 q_s1 l_s1 vdd_load 0 inv_load
XL2 q_s2 l_s2 vdd_load 0 inv_load
XL3 q_s3 l_s3 vdd_load 0 inv_load
XL4 q_s4 l_s4 vdd_load 0 inv_load
XL5 q_s5 l_s5 vdd_load 0 inv_load
XL6 q_s6 l_s6 vdd_load 0 inv_load
XL7 q_s7 l_s7 vdd_load 0 inv_load
XL8 q_cout0 l_cout0 vdd_load 0 inv_load
XL9 q_cout1 l_cout1 vdd_load 0 inv_load
