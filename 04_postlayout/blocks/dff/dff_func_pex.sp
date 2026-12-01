* Karthik-2025102038 I.5 post-layout (extracted 03_magic/cells/dff.mag) of I.3a DFF functional test
* Clock 500 MHz, source rising edges at 0.5, 2.5, 4.5 ... 16.5 ns (high 1 ns, low 1 ns).
* D goes through all four Q cases and changes in both clock phases, including short
* pulses, none of which may reach Q. Checker: dff_func.ngs.
.include ../../../01_tech/TSMC_180nm.txt
.include ../../../02_spice/lib/common.sp
.include ../../../03_magic/cells/dff_pex.sp
* separate supplies: flip-flop, drivers, load
Vff vdd_ff 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
* D and CLK come through the standard driver, Q drives the handout load inverter
* (keep this instance order in every DFF testbench: the ngspice size cache makes results order-dependent)
XDd d_src d vdd_drv 0 drv
XDc clk_src clk vdd_drv 0 drv
XFF d clk q vdd_ff 0 dff_pex
XL0 q qb0 vdd_load 0 inv_load
Vclk clk_src 0 PULSE(0 1.8 0.5n 50p 50p 0.95n 2n)
* edge 1 (0.5 ns) captures 0
* 1.9 ns  D rises in the low phase           -> edge 2 (2.5)  captures 1, Q 0->1
* 2.9 ns  D falls while CLK is high           : Q must stay 1
* 3.8 ns  D back to 1 in the low phase        -> edge 3 (4.5)  captures 1, Q 1->1
* 5.0 ns  D falls while CLK is high           -> edge 4 (6.5)  captures 0, Q 1->0
* 7.0-7.3 ns  pulse on D while CLK is high    -> edge 5 (8.5)  captures 0, Q 0->0
* 9.6-10.1 ns D toggles in the low phase (master follows, Q holds 0)
*                                             -> edge 6 (10.5) captures 1, Q 0->1
* 11.7 ns D falls in the low phase            -> edge 7 (12.5) captures 0, Q 1->0
* 13.0-14.15 ns several toggles, final 1      -> edge 8 (14.5) captures 1, Q 0->1
* D stays 1                                   -> edge 9 (16.5) captures 1, Q 1->1
Vd d_src 0 PWL(0n 0  1.9n 0  1.95n 1.8  2.9n 1.8  2.95n 0  3.8n 0  3.85n 1.8
+ 5n 1.8  5.05n 0  7n 0  7.05n 1.8  7.3n 1.8  7.35n 0
+ 9.6n 0  9.65n 1.8  9.85n 1.8  9.9n 0  10.1n 0  10.15n 1.8
+ 11.7n 1.8  11.75n 0  13n 0  13.05n 1.8  13.3n 1.8  13.35n 0
+ 13.6n 0  13.65n 1.8  13.9n 1.8  13.95n 0  14.15n 0  14.2n 1.8)
.tran 1p 17.5n
.end
