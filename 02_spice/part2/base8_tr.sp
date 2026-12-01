* Karthik-2025102038 II.3 baseline 8-bit block (schematic): transition-delay deck of the combinational 8-bit block
* Every input source is a PULSE whose two levels are set by "alter" from tr8.ngs: the first
* level is the DC start state, the inputs change at 1 ns (50 ps edges at the source) and pass
* through the standard driver. Every output (s0..s7, cout0, cout1) drives one
* 20/10 lambda inverter on its own supply (II.3). Instance order: drivers, adder, loads (kept fixed, ngspice size cache).
.include ../../01_tech/TSMC_180nm.txt
.include ../lib/common.sp
.include ../lib/gates.sp
.include ../lib/pg.sp
.include ../lib/cla.sp
.include ../lib/sum.sp
.include ../lib/cla4.sp
.include base8.sp
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Va0 a0_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Va1 a1_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Va2 a2_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Va3 a3_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Va4 a4_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Va5 a5_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Va6 a6_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Va7 a7_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Vb0 b0_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Vb1 b1_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Vb2 b2_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Vb3 b3_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Vb4 b4_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Vb5 b5_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Vb6 b6_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Vb7 b7_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Vcin0 cin0_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Vmode mode_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
XDa0 a0_src a0 vdd_drv 0 drv
XDa1 a1_src a1 vdd_drv 0 drv
XDa2 a2_src a2 vdd_drv 0 drv
XDa3 a3_src a3 vdd_drv 0 drv
XDa4 a4_src a4 vdd_drv 0 drv
XDa5 a5_src a5 vdd_drv 0 drv
XDa6 a6_src a6 vdd_drv 0 drv
XDa7 a7_src a7 vdd_drv 0 drv
XDb0 b0_src b0 vdd_drv 0 drv
XDb1 b1_src b1 vdd_drv 0 drv
XDb2 b2_src b2 vdd_drv 0 drv
XDb3 b3_src b3 vdd_drv 0 drv
XDb4 b4_src b4 vdd_drv 0 drv
XDb5 b5_src b5 vdd_drv 0 drv
XDb6 b6_src b6 vdd_drv 0 drv
XDb7 b7_src b7 vdd_drv 0 drv
XDcin0 cin0_src cin0 vdd_drv 0 drv
XDmode mode_src mode vdd_drv 0 drv
* the mode input has a driver too (same driver set as simd8_tr.sp) but nothing to drive
XA a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd_core 0 base8
XL0 s0 l0 vdd_load 0 inv_load
XL1 s1 l1 vdd_load 0 inv_load
XL2 s2 l2 vdd_load 0 inv_load
XL3 s3 l3 vdd_load 0 inv_load
XL4 s4 l4 vdd_load 0 inv_load
XL5 s5 l5 vdd_load 0 inv_load
XL6 s6 l6 vdd_load 0 inv_load
XL7 s7 l7 vdd_load 0 inv_load
XL8 cout0 l8 vdd_load 0 inv_load
XL9 cout1 l9 vdd_load 0 inv_load
.tran 1p 4n 0 2p
.end
