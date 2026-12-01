* Karthik-2025102038 I.5 post-layout (extracted 03_magic/cells/dff.mag) of I.4c DFF clock-to-Q delay
* Source clock edges at 1, 3, 5 ns. Edge 1 captures 0, D rises at 2 ns, edge 3 ns makes Q rise,
* D falls at 4 ns, edge 5 ns makes Q fall, so D is settled 1 ns before each test edge.
.include ../../../01_tech/TSMC_180nm.txt
.include ../../../02_spice/lib/common.sp
.include ../../../03_magic/cells/dff_pex.sp
Vff vdd_ff 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
XDd d_src d vdd_drv 0 drv
XDc clk_src clk vdd_drv 0 drv
XFF d clk q vdd_ff 0 dff_pex
XL0 q qb0 vdd_load 0 inv_load
Vclk clk_src 0 PULSE(0 1.8 1n 50p 50p 0.95n 2n)
Vd d_src 0 PWL(0n 0 2n 0 2.05n 1.8 4n 1.8 4.05n 0)
.tran 1p 6n 0 2p
.meas tran tcq_lh trig v(clk) val=0.9 td=2.5n rise=1 targ v(q) val=0.9 td=2.5n rise=1
.meas tran tcq_hl trig v(clk) val=0.9 td=4.5n rise=1 targ v(q) val=0.9 td=4.5n fall=1
* local clock phases at the test edge (they explain the hold times)
.meas tran clkb_fall trig v(clk) val=0.9 td=2.5n rise=1 targ v(xff.clkb) val=0.9 td=2.5n fall=1
.meas tran clki_rise trig v(clk) val=0.9 td=2.5n rise=1 targ v(xff.clki) val=0.9 td=2.5n rise=1
.end
