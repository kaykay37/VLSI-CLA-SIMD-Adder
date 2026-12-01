* Karthik-2025102038 I.5c sum block delays, schematic (02_spice/lib/sum.sp)
* Bits 0 and 3 are measured, bits 1 and 2 are held at p = 0, c = 0.
* Case P1 / P0: p = 1 (pb = 0) / p = 0 (pb = 1); c0 and c3 rise at 1 ns and fall at 3 ns (source
*   times), so s follows !c / c.
* Case C0 / C1: c = 0 / c = 1; p rises at 1 ns and falls at 3 ns while pb does the opposite
*   (same driver, so the p and pb edges coincide), so s follows p / !p.
* Inputs through the standard driver, s0..s3 each drive one 20/10 lambda inverter.
* The schematic deck sum_dly.sp and the post-layout deck sum_dly_pex.sp differ only in the block line.
.include ../../../01_tech/TSMC_180nm.txt
.include ../../../02_spice/lib/common.sp
.include ../../../02_spice/lib/gates.sp
.include ../../../02_spice/lib/sum.sp
.param cl=0 ch=1.8 pl=1.8 ph=1.8
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Vc  c_s  0 PULSE({cl} {ch} 1n 50p 50p 2n 10n)
Vp  p_s  0 PULSE({pl} {ph} 1n 50p 50p 2n 10n)
Vq  q_s  0 PULSE({1.8-pl} {1.8-ph} 1n 50p 50p 2n 10n)
Vone one_s 0 1.8
Vz   z_s   0 0
XDc0  c_s  c0  vdd_drv 0 drv
XDc1  z_s  c1  vdd_drv 0 drv
XDc2  z_s  c2  vdd_drv 0 drv
XDc3  c_s  c3  vdd_drv 0 drv
XDp0  p_s  p0  vdd_drv 0 drv
XDp1  z_s  p1  vdd_drv 0 drv
XDp2  z_s  p2  vdd_drv 0 drv
XDp3  p_s  p3  vdd_drv 0 drv
XDq0  q_s  pb0 vdd_drv 0 drv
XDq1  one_s pb1 vdd_drv 0 drv
XDq2  one_s pb2 vdd_drv 0 drv
XDq3  q_s  pb3 vdd_drv 0 drv
XSUM p0 p1 p2 p3 pb0 pb1 pb2 pb3 c0 c1 c2 c3 s0 s1 s2 s3 vdd_core 0 sum
XL0 s0 l0 vdd_load 0 inv_load
XL1 s1 l1 vdd_load 0 inv_load
XL2 s2 l2 vdd_load 0 inv_load
XL3 s3 l3 vdd_load 0 inv_load
.tran 1p 5n 0 2p
.end
