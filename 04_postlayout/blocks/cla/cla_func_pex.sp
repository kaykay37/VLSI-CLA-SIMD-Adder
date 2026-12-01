* Karthik-2025102038 I.5c post-layout (extracted 03_magic/blocks/cla.mag) of I.3c carry lookahead block: functional simulation, all 512 input combinations
* The nine inputs count through 0..511 (state n held for T = 1 ns): c0 = bit 0,
* gb[3:0] = bits 1-4, tb[3:0] = bits 5-8. This includes the combinations g = 1, t = 0
* that the P/G block never produces; the carry equations are checked for them as well.
* Inputs through the standard driver; c1..c4 each drive one 20/10 lambda inverter.
.include ../../../01_tech/TSMC_180nm.txt
.include ../../../02_spice/lib/common.sp
.include ../../../03_magic/blocks/cla_pex.sp
.param T=1n
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Vc0  c0_s  0 PULSE(0 1.8 {T*1-25p} 50p 50p {T*1-50p} {T*2})
Vgb0 gb0_s 0 PULSE(0 1.8 {T*2-25p} 50p 50p {T*2-50p} {T*4})
Vgb1 gb1_s 0 PULSE(0 1.8 {T*4-25p} 50p 50p {T*4-50p} {T*8})
Vgb2 gb2_s 0 PULSE(0 1.8 {T*8-25p} 50p 50p {T*8-50p} {T*16})
Vgb3 gb3_s 0 PULSE(0 1.8 {T*16-25p} 50p 50p {T*16-50p} {T*32})
Vtb0 tb0_s 0 PULSE(0 1.8 {T*32-25p} 50p 50p {T*32-50p} {T*64})
Vtb1 tb1_s 0 PULSE(0 1.8 {T*64-25p} 50p 50p {T*64-50p} {T*128})
Vtb2 tb2_s 0 PULSE(0 1.8 {T*128-25p} 50p 50p {T*128-50p} {T*256})
Vtb3 tb3_s 0 PULSE(0 1.8 {T*256-25p} 50p 50p {T*256-50p} {T*512})
XDc0  c0_s  c0  vdd_drv 0 drv
XDgb0 gb0_s gb0 vdd_drv 0 drv
XDgb1 gb1_s gb1 vdd_drv 0 drv
XDgb2 gb2_s gb2 vdd_drv 0 drv
XDgb3 gb3_s gb3 vdd_drv 0 drv
XDtb0 tb0_s tb0 vdd_drv 0 drv
XDtb1 tb1_s tb1 vdd_drv 0 drv
XDtb2 tb2_s tb2 vdd_drv 0 drv
XDtb3 tb3_s tb3 vdd_drv 0 drv
XCLA gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 c0 c1 c2 c3 c4 vdd_core 0 cla_pex
XL1 c1 l1 vdd_load 0 inv_load
XL2 c2 l2 vdd_load 0 inv_load
XL3 c3 l3 vdd_load 0 inv_load
XL4 c4 l4 vdd_load 0 inv_load
.tran 2p {T*512} 0 10p
.end
