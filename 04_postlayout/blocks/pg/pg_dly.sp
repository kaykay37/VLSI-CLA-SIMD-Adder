* Karthik-2025102038 I.5c P/G block delays, schematic (02_spice/lib/pg.sp)
* a0 rises at 1 ns and falls at 3 ns (source times); b0 is held at B0V, all other inputs at 0.
* B0V = 0: a0 rise -> tb0 fall, p0 rise, pb0 fall.  B0V = 1.8: a0 rise -> gb0 fall, p0 fall, pb0 rise.
* Inputs through the standard driver, every output drives one 20/10 lambda inverter.
* The schematic deck pg_dly.sp and the post-layout deck pg_dly_pex.sp differ only in the block line.
.include ../../../01_tech/TSMC_180nm.txt
.include ../../../02_spice/lib/common.sp
.include ../../../02_spice/lib/gates.sp
.include ../../../02_spice/lib/pg.sp
.param B0V=0
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Va0 a0_s 0 PULSE(0 1.8 1n 50p 50p 2n 10n)
Vb0 b0_s 0 {B0V}
Vz  z_s  0 0
XDa0 a0_s a0 vdd_drv 0 drv
XDa1 z_s a1 vdd_drv 0 drv
XDa2 z_s a2 vdd_drv 0 drv
XDa3 z_s a3 vdd_drv 0 drv
XDb0 b0_s b0 vdd_drv 0 drv
XDb1 z_s b1 vdd_drv 0 drv
XDb2 z_s b2 vdd_drv 0 drv
XDb3 z_s b3 vdd_drv 0 drv
XPG a0 a1 a2 a3 b0 b1 b2 b3 gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 p0 p1 p2 p3 pb0 pb1 pb2 pb3 vdd_core 0 pg
XLg0 gb0 lg0 vdd_load 0 inv_load
XLg1 gb1 lg1 vdd_load 0 inv_load
XLg2 gb2 lg2 vdd_load 0 inv_load
XLg3 gb3 lg3 vdd_load 0 inv_load
XLt0 tb0 lt0 vdd_load 0 inv_load
XLt1 tb1 lt1 vdd_load 0 inv_load
XLt2 tb2 lt2 vdd_load 0 inv_load
XLt3 tb3 lt3 vdd_load 0 inv_load
XLp0 p0 lp0 vdd_load 0 inv_load
XLp1 p1 lp1 vdd_load 0 inv_load
XLp2 p2 lp2 vdd_load 0 inv_load
XLp3 p3 lp3 vdd_load 0 inv_load
XLq0 pb0 lq0 vdd_load 0 inv_load
XLq1 pb1 lq1 vdd_load 0 inv_load
XLq2 pb2 lq2 vdd_load 0 inv_load
XLq3 pb3 lq3 vdd_load 0 inv_load
.tran 1p 5n 0 2p
.end
