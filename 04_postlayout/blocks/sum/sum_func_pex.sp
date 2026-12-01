* Karthik-2025102038 I.5c post-layout (extracted 03_magic/blocks/sum.mag) of I.3d sum block: functional simulation, all 256 (p, c) combinations
* p[3:0] and c[3:0] count through 0..255 (state n held for T = 1 ns, p = n mod 16, c = n div 16);
* pb_i comes from its own source, always the complement of p_i (as the P/G block delivers it).
* Inputs through the standard driver; every sum output drives one 20/10 lambda inverter.
.include ../../../01_tech/TSMC_180nm.txt
.include ../../../02_spice/lib/common.sp
.include ../../../03_magic/blocks/sum_pex.sp
.param T=1n
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Vp0  p0_s  0 PULSE(0 1.8 {T*1-25p} 50p 50p {T*1-50p} {T*2})
Vp1  p1_s  0 PULSE(0 1.8 {T*2-25p} 50p 50p {T*2-50p} {T*4})
Vp2  p2_s  0 PULSE(0 1.8 {T*4-25p} 50p 50p {T*4-50p} {T*8})
Vp3  p3_s  0 PULSE(0 1.8 {T*8-25p} 50p 50p {T*8-50p} {T*16})
Vq0  pb0_s 0 PULSE(1.8 0 {T*1-25p} 50p 50p {T*1-50p} {T*2})
Vq1  pb1_s 0 PULSE(1.8 0 {T*2-25p} 50p 50p {T*2-50p} {T*4})
Vq2  pb2_s 0 PULSE(1.8 0 {T*4-25p} 50p 50p {T*4-50p} {T*8})
Vq3  pb3_s 0 PULSE(1.8 0 {T*8-25p} 50p 50p {T*8-50p} {T*16})
Vc0  c0_s  0 PULSE(0 1.8 {T*16-25p} 50p 50p {T*16-50p} {T*32})
Vc1  c1_s  0 PULSE(0 1.8 {T*32-25p} 50p 50p {T*32-50p} {T*64})
Vc2  c2_s  0 PULSE(0 1.8 {T*64-25p} 50p 50p {T*64-50p} {T*128})
Vc3  c3_s  0 PULSE(0 1.8 {T*128-25p} 50p 50p {T*128-50p} {T*256})
XDp0 p0_s p0 vdd_drv 0 drv
XDp1 p1_s p1 vdd_drv 0 drv
XDp2 p2_s p2 vdd_drv 0 drv
XDp3 p3_s p3 vdd_drv 0 drv
XDq0 pb0_s pb0 vdd_drv 0 drv
XDq1 pb1_s pb1 vdd_drv 0 drv
XDq2 pb2_s pb2 vdd_drv 0 drv
XDq3 pb3_s pb3 vdd_drv 0 drv
XDc0 c0_s c0 vdd_drv 0 drv
XDc1 c1_s c1 vdd_drv 0 drv
XDc2 c2_s c2 vdd_drv 0 drv
XDc3 c3_s c3 vdd_drv 0 drv
XSUM p0 p1 p2 p3 pb0 pb1 pb2 pb3 c0 c1 c2 c3 s0 s1 s2 s3 vdd_core 0 sum_pex
XL0 s0 l0 vdd_load 0 inv_load
XL1 s1 l1 vdd_load 0 inv_load
XL2 s2 l2 vdd_load 0 inv_load
XL3 s3 l3 vdd_load 0 inv_load
.tran 2p {T*256} 0 10p
.end
