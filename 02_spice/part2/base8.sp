* ============================================================================
* base8.sp : baseline direct 8-bit CLA for the Part II comparison (II.4)
* Karthik Karanam, 2025102038, VLSI Design course project, Monsoon 2026
*
* simd8.sp with the carry-gating cell replaced by a wire: cout0 of CLA0 is cin1 of CLA1.
* cout0 stays an output with the same load as in simd8, so the only difference between the
* two circuits is the gating cell.
* Needs gates.sp, pg.sp, cla.sp, sum.sp, cla4.sp.
* ============================================================================
.subckt base8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0
+ s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd gnd
XCLA0 a0 a1 a2 a3 b0 b1 b2 b3 cin0 s0 s1 s2 s3 cout0 vdd gnd cla4
XCLA1 a4 a5 a6 a7 b4 b5 b6 b7 cout0 s4 s5 s6 s7 cout1 vdd gnd cla4
.ends base8
