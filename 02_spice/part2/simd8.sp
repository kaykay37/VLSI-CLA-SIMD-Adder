* ============================================================================
* simd8.sp : SIMD-reconfigurable 8-bit adder (II.1)
* Karthik Karanam, 2025102038, VLSI Design course project, Monsoon 2026
*
* Two instances of the 4-bit CLA of Part I (cla4.sp, unchanged) and the carry-gating cell.
* Purely combinational (TA answer): no flip-flop on the carry between the halves.
*   SIMD_MODE = 0: cin1 = cout0, one 8-bit add, s7..s0 + cout1
*   SIMD_MODE = 1: cin1 = 0, two 4-bit adds: lane 0 s3..s0 + cout0, lane 1 s7..s4 + cout1
* cout0 (the lane-0 carry) is an output in both modes.
* Needs gates.sp, pg.sp, cla.sp, sum.sp, cla4.sp, cgate.sp.
* ============================================================================
.subckt simd8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 mode
+ s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd gnd
XCLA0 a0 a1 a2 a3 b0 b1 b2 b3 cin0 s0 s1 s2 s3 cout0 vdd gnd cla4
XCG cout0 mode cin1 vdd gnd cgate
XCLA1 a4 a5 a6 a7 b4 b5 b6 b7 cin1 s4 s5 s6 s7 cout1 vdd gnd cla4
.ends simd8
