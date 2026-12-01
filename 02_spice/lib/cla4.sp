* ============================================================================
* cla4.sp : 4-bit carry lookahead adder = P/G block + carry block + sum block
* (Fig. 1(ii)). Karthik Karanam, 2025102038, VLSI Design course project.
* Needs gates.sp, pg.sp, cla.sp, sum.sp. Purely combinational.
* ============================================================================
.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd
XPG a0 a1 a2 a3 b0 b1 b2 b3 gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 p0 p1 p2 p3 pb0 pb1 pb2 pb3 vdd gnd pg
XCLA gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 c0 c1 c2 c3 c4 vdd gnd cla
XSUM p0 p1 p2 p3 pb0 pb1 pb2 pb3 c0 c1 c2 c3 s0 s1 s2 s3 vdd gnd sum
.ends cla4
