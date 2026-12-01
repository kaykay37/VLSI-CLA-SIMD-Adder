* ============================================================================
* pg.sp : propagate/generate block of the 4-bit CLA (Fig. 1(ii), I.2b)
* Karthik Karanam, 2025102038, VLSI Design course project, Monsoon 2026
*
* One slice per bit i:
*   gb_i = !(a_i . b_i)          NAND2   (generate, inverted)   -> carry block
*   tb_i = !(a_i + b_i)          NOR2    (transmit t = a + b, inverted) -> carry block
*   p_i  = !(a_i . b_i + tb_i)   AOI21   = a_i XOR b_i (half-sum)  -> sum block
*   pb_i = !p_i                  INV                               -> sum block
* The carry block uses t = a + b instead of p = a XOR b: c(i+1) = g + t.c(i)
* gives the same carries (when a = b = 1, g = 1 covers it) and t comes one
* gate earlier than the XOR. The XOR p is still needed for the sum.
* Needs gates.sp. Scale factors: SC_G (NAND2), SC_T (NOR2), SC_P (AOI21).
* ============================================================================
* final sizes from the sizing study
.param SC_G=1.5 SC_T=3 SC_P=1 SC_PB=1

.subckt pg_slice a b gb tb p pb vdd gnd
XG a b gb vdd gnd nand2 SC={SC_G}
XT a b tb vdd gnd nor2 SC={SC_T}
XP a b tb p vdd gnd aoi21 SC={SC_P}
XPB p pb vdd gnd inv SC={SC_PB}
.ends pg_slice

.subckt pg a0 a1 a2 a3 b0 b1 b2 b3 gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 p0 p1 p2 p3 pb0 pb1 pb2 pb3 vdd gnd
X0 a0 b0 gb0 tb0 p0 pb0 vdd gnd pg_slice
X1 a1 b1 gb1 tb1 p1 pb1 vdd gnd pg_slice
X2 a2 b2 gb2 tb2 p2 pb2 vdd gnd pg_slice
X3 a3 b3 gb3 tb3 p3 pb3 vdd gnd pg_slice
.ends pg
