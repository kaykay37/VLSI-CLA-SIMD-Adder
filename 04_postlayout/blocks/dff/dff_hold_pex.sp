* Karthik-2025102038 I.5 post-layout (extracted 03_magic/cells/dff.mag) of I.4b DFF hold test, one point
* D sits at VI from t = 0, so the 1 ns edge and the 3 ns test edge both capture VI and Q already
* holds that value. D moves to VF, OFF after the test edge (source times); any movement of Q after
* the edge is corruption. The sweep is sweep_hold.ngs.
.param VI=0 VF=1.8 OFF=300p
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
Vd d_src 0 PWL(0 {VI} {3n+OFF} {VI} {3n+OFF+50p} {VF} 4n {VF})
.tran 1p 3.95n 0 2p
.end
