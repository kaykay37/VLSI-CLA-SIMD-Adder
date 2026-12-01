* Karthik-2025102038 I.5c post-layout (extracted 03_magic/blocks/pg.mag) of I.3b P/G block: functional simulation, all 256 (a, b) combinations
* a[3:0] and b[3:0] count through 0..255 (state n held for T = 1 ns, a = n mod 16, b = n div 16),
* so every slice sees all four (a_i, b_i) combinations and all transitions between them.
* Inputs through the standard driver; every output drives one 20/10 lambda inverter.
.include ../../../01_tech/TSMC_180nm.txt
.include ../../../02_spice/lib/common.sp
.include ../../../03_magic/blocks/pg_pex.sp
.param T=1n
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Va0 a0_s 0 PULSE(0 1.8 {T*1-25p} 50p 50p {T*1-50p} {T*2})
Va1 a1_s 0 PULSE(0 1.8 {T*2-25p} 50p 50p {T*2-50p} {T*4})
Va2 a2_s 0 PULSE(0 1.8 {T*4-25p} 50p 50p {T*4-50p} {T*8})
Va3 a3_s 0 PULSE(0 1.8 {T*8-25p} 50p 50p {T*8-50p} {T*16})
Vb0 b0_s 0 PULSE(0 1.8 {T*16-25p} 50p 50p {T*16-50p} {T*32})
Vb1 b1_s 0 PULSE(0 1.8 {T*32-25p} 50p 50p {T*32-50p} {T*64})
Vb2 b2_s 0 PULSE(0 1.8 {T*64-25p} 50p 50p {T*64-50p} {T*128})
Vb3 b3_s 0 PULSE(0 1.8 {T*128-25p} 50p 50p {T*128-50p} {T*256})
XDa0 a0_s a0 vdd_drv 0 drv
XDa1 a1_s a1 vdd_drv 0 drv
XDa2 a2_s a2 vdd_drv 0 drv
XDa3 a3_s a3 vdd_drv 0 drv
XDb0 b0_s b0 vdd_drv 0 drv
XDb1 b1_s b1 vdd_drv 0 drv
XDb2 b2_s b2 vdd_drv 0 drv
XDb3 b3_s b3 vdd_drv 0 drv
XPG a0 a1 a2 a3 b0 b1 b2 b3 gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 p0 p1 p2 p3 pb0 pb1 pb2 pb3 vdd_core 0 pg_pex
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
.tran 2p {T*256} 0 10p
.end
