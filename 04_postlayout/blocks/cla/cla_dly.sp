* Karthik-2025102038 I.5c carry block delays, schematic (02_spice/lib/cla.sp)
* Case A (propagate): c0 rises at 1 ns and falls at 3 ns (source times) with every t = 1 (tb = 0) and
*   every g = 0 (gb = 1), so c1..c4 all follow c0 through the whole lookahead.
* Case B (generate): gb0 falls at 1 ns and rises at 3 ns with c0 = 0, every t = 1, gb1..gb3 = 1,
*   so c1..c4 all follow g0.
* Inputs through the standard driver, c1..c4 each drive one 20/10 lambda inverter.
* The schematic deck cla_dly.sp and the post-layout deck cla_dly_pex.sp differ only in the block line.
.include ../../../01_tech/TSMC_180nm.txt
.include ../../../02_spice/lib/common.sp
.include ../../../02_spice/lib/gates.sp
.include ../../../02_spice/lib/cla.sp
.param c0l=0 c0h=1.8 g0l=1.8 g0h=1.8
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Vc0  c0_s  0 PULSE({c0l} {c0h} 1n 50p 50p 2n 10n)
Vgb0 gb0_s 0 PULSE({g0l} {g0h} 1n 50p 50p 2n 10n)
Vone one_s 0 1.8
Vz   z_s   0 0
XDc0  c0_s  c0  vdd_drv 0 drv
XDgb0 gb0_s gb0 vdd_drv 0 drv
XDgb1 one_s gb1 vdd_drv 0 drv
XDgb2 one_s gb2 vdd_drv 0 drv
XDgb3 one_s gb3 vdd_drv 0 drv
XDtb0 z_s tb0 vdd_drv 0 drv
XDtb1 z_s tb1 vdd_drv 0 drv
XDtb2 z_s tb2 vdd_drv 0 drv
XDtb3 z_s tb3 vdd_drv 0 drv
XCLA gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 c0 c1 c2 c3 c4 vdd_core 0 cla
XL1 c1 l1 vdd_load 0 inv_load
XL2 c2 l2 vdd_load 0 inv_load
XL3 c3 l3 vdd_load 0 inv_load
XL4 c4 l4 vdd_load 0 inv_load
.tran 1p 5n 0 2p
.end
