* Karthik-2025102038 II.4 registered baseline 8-bit block, post-layout: two-edge transition deck
* Clock (source) edges at 0.2 ns and 1.5 ns (period 1.3 ns; reg8.ngs "set tclk" changes the period, then the
* launching edge is at 0.2 ns + tclk and the run ends 2.4 ns after it). Every input source is a
* PULSE whose two levels are set by "alter" from reg8.ngs: the first level is loaded at the 0.2 ns edge
* (start state), the inputs change at 0.85 ns and are launched by the 1.5 ns edge. Delays are taken at
* the block pins: from the 50% crossing of the earliest changing input-DFF Q to the last 50% crossing of
* each block output (output-DFF D pins as load).
.include ../../01_tech/TSMC_180nm.txt
.include ../../02_spice/lib/common.sp
.include ../../03_magic/cells/dff_pex.sp
.include ../../03_magic/part2/base8_pex.sp
Vff vdd_ff 0 1.8
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Vclk clk_src 0 PULSE(0 1.8 0.2n 50p 50p 0.6n 1.3n)
Va0 a0_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Va1 a1_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Va2 a2_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Va3 a3_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Va4 a4_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Va5 a5_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Va6 a6_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Va7 a7_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vb0 b0_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vb1 b1_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vb2 b2_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vb3 b3_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vb4 b4_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vb5 b5_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vb6 b6_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vb7 b7_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vcin0 cin0_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
Vmode mode_src 0 PULSE(0 0 0.85n 50p 50p 10n 20n)
.include reg8_base8_core.sp
.tran 1p 4n 0 2p
.end
