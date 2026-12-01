* Karthik-2025102038 I.6c full circuit of Fig. 1(i): single-input-change delay deck
* Clock edges (source) at 0.2 ns and 1.5 ns. Every input source is a PULSE whose two levels are
* set by "alter" from the sweep script: the first level is loaded at the 0.2 ns edge (start
* state), the toggled input changes at 0.85 ns and is launched by the 1.5 ns edge. Delays are
* taken at the adder pins: from the 50% crossing of the toggled input DFF's Q to the last 50%
* crossing of each adder output S0..S3, C4. Sizes and order as fig1i_func.sp.
.include ../../01_tech/TSMC_180nm.txt
.include ../lib/common.sp
.include ../lib/dff.sp
.include ../lib/gates.sp
.include ../lib/pg.sp
.include ../lib/cla.sp
.include ../lib/sum.sp
.include ../lib/cla4.sp
Vff vdd_ff 0 1.8
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Vclk clk_src 0 PULSE(0 1.8 0.2n 50p 50p 0.6n 1.3n)
Vc0 c0_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Va0 a0_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Va1 a1_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Va2 a2_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Va3 a3_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vb0 b0_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vb1 b1_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vb2 b2_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vb3 b3_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
.include fig1i_core.sp
.tran 1p 2.7n 0 2p
.end
