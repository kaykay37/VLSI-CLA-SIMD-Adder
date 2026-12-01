* ============================================================================
* fig1i_cut.sp : the circuit under test of Fig. 1(i) as one subckt, for the post-layout comparison
* Karthik Karanam, 2025102038, VLSI Design course project, Monsoon 2026
*
* The same 9 input DFFs, 4-bit CLA and 5 output DFFs as fig1i_core.sp, with the same node
* names, but without the drivers and load inverters and with ONE clock net, as in the full
* layout (03_magic/top/fig1i.tcl). This is the schematic the full layout is LVS-checked
* against, and the schematic reference for the I.8 comparison (fig1i_core.sp gives every
* flip-flop its own clock driver and clock node; in the post-layout testbenches the 14 identical
* clock drivers drive the one clk pin in parallel, as the layout has one clock net).
* Needs: model file, common.sp, dff.sp, gates.sp, pg.sp, cla.sp, sum.sp, cla4.sp.
* Instance order: input DFFs, adder, output DFFs (kept fixed, ngspice size cache).
* ============================================================================
.subckt fig1i_cut da0 da1 da2 da3 db0 db1 db2 db3 dc0 clk so0 so1 so2 so3 cout vdd_ff vdd_core gnd
* ---- input register (9 DFFs)
XFa0 da0 clk a0 vdd_ff gnd dff
XFa1 da1 clk a1 vdd_ff gnd dff
XFa2 da2 clk a2 vdd_ff gnd dff
XFa3 da3 clk a3 vdd_ff gnd dff
XFb0 db0 clk b0 vdd_ff gnd dff
XFb1 db1 clk b1 vdd_ff gnd dff
XFb2 db2 clk b2 vdd_ff gnd dff
XFb3 db3 clk b3 vdd_ff gnd dff
XFc0 dc0 clk c0 vdd_ff gnd dff
* ---- 4-bit carry lookahead adder
XADD a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd_core gnd cla4
* ---- output register (5 DFFs)
XFs0 s0 clk so0 vdd_ff gnd dff
XFs1 s1 clk so1 vdd_ff gnd dff
XFs2 s2 clk so2 vdd_ff gnd dff
XFs3 s3 clk so3 vdd_ff gnd dff
XFc4 c4 clk cout vdd_ff gnd dff
.ends fig1i_cut
