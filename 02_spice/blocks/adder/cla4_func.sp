* Karthik-2025102038 I.3 4-bit CLA (P/G + carry + sum together): all 512 input combinations
* c0 = counter bit 0, a0..a3 = bits 1-4, b0..b3 = bits 5-8, state held for T = 2 ns.
* Inputs through the standard driver, every output drives one 20/10 lambda inverter.
.include ../../../01_tech/TSMC_180nm.txt
.include ../../lib/common.sp
.include ../../lib/gates.sp
.include ../../lib/pg.sp
.include ../../lib/cla.sp
.include ../../lib/sum.sp
.include ../../lib/cla4.sp
.param T=2n
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
* input bit k of the counter: c0 = bit0, a0..a3 = bits1..4, b0..b3 = bits 5..8
Vc0 c0_s 0 PULSE(0 1.8 {T*1-25p} 50p 50p {T*1-50p} {T*2})
Va0 a0_s 0 PULSE(0 1.8 {T*2-25p} 50p 50p {T*2-50p} {T*4})
Va1 a1_s 0 PULSE(0 1.8 {T*4-25p} 50p 50p {T*4-50p} {T*8})
Va2 a2_s 0 PULSE(0 1.8 {T*8-25p} 50p 50p {T*8-50p} {T*16})
Va3 a3_s 0 PULSE(0 1.8 {T*16-25p} 50p 50p {T*16-50p} {T*32})
Vb0 b0_s 0 PULSE(0 1.8 {T*32-25p} 50p 50p {T*32-50p} {T*64})
Vb1 b1_s 0 PULSE(0 1.8 {T*64-25p} 50p 50p {T*64-50p} {T*128})
Vb2 b2_s 0 PULSE(0 1.8 {T*128-25p} 50p 50p {T*128-50p} {T*256})
Vb3 b3_s 0 PULSE(0 1.8 {T*256-25p} 50p 50p {T*256-50p} {T*512})
XDc0 c0_s c0 vdd_drv 0 drv
XDa0 a0_s a0 vdd_drv 0 drv
XDa1 a1_s a1 vdd_drv 0 drv
XDa2 a2_s a2 vdd_drv 0 drv
XDa3 a3_s a3 vdd_drv 0 drv
XDb0 b0_s b0 vdd_drv 0 drv
XDb1 b1_s b1 vdd_drv 0 drv
XDb2 b2_s b2 vdd_drv 0 drv
XDb3 b3_s b3 vdd_drv 0 drv
XA a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd_core 0 cla4
XL0 s0 l0 vdd_load 0 inv_load
XL1 s1 l1 vdd_load 0 inv_load
XL2 s2 l2 vdd_load 0 inv_load
XL3 s3 l3 vdd_load 0 inv_load
XL4 c4 l4 vdd_load 0 inv_load
.tran 2p {T*512} 0 10p
.end
