* ============================================================================
* cla.sp : carry lookahead block of the 4-bit CLA (Fig. 1(ii), I.2c)
* Karthik Karanam, 2025102038, VLSI Design course project, Monsoon 2026
*
* Inputs: gb_i = !g_i, tb_i = !t_i (from pg.sp) and c0. Outputs c1..c3 (true
* polarity) for the sum block and c4 = cout.
* Two-level lookahead, every carry is one complex gate from the P/G signals:
*   c0b = !c0
*   c1  = g0 + t0.c0                          = oaic2(gb0, tb0, c0b)
*   c2  = g1 + t1.g0 + t1.t0.c0               = oaic3(gb1, tb1, gb0, tb0, c0b)
*   c3  = g2 + t2.g1 + t2.t1.g0 + t2.t1.t0.c0 = oaic4(gb2, tb2, gb1, tb1, gb0, tb0, c0b)
* c4 written the same way would need 5 transistors in series, so it is split
* into the group generate/transmit of bits 3..0 (computed from a, b only, in
* parallel with c0) and one AOI21 that merges c0:
*   G30 = g3 + t3.g2 + t3.t2.g1 + t3.t2.t1.g0 = oaic4(gb3, tb3, gb2, tb2, gb1, tb1, gb0)
*   T30 = t3.t2.t1.t0                         = nor4(tb0, tb1, tb2, tb3)
*   c4b = !(T30.c0 + G30)                     = aoi21(T30, c0, G30)
*   c4  = !c4b
* Max stack: 4 (oaic4 and nor4). Needs gates.sp. Scale factor SC_C0B for the
* c0 inverter, which drives the innermost input of three carry gates.
* ============================================================================
* final sizes from the sizing study (final critical-path sizing)
.param SC_C0B=2.5 SC_C1=1 SC_C2=1 SC_C3=1.5 SC_G30=1 SC_T30=1 SC_C4B=1 SC_C4=2

.subckt cla gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 c0 c1 c2 c3 c4 vdd gnd
XC0B c0 c0b vdd gnd inv SC={SC_C0B}
XC1 gb0 tb0 c0b c1 vdd gnd oaic2 SC={SC_C1}
XC2 gb1 tb1 gb0 tb0 c0b c2 vdd gnd oaic3 SC={SC_C2}
XC3 gb2 tb2 gb1 tb1 gb0 tb0 c0b c3 vdd gnd oaic4 SC={SC_C3}
XG30 gb3 tb3 gb2 tb2 gb1 tb1 gb0 g30 vdd gnd oaic4 SC={SC_G30}
XT30 tb0 tb1 tb2 tb3 t30 vdd gnd nor4 SC={SC_T30}
XC4B t30 c0 g30 c4b vdd gnd aoi21 SC={SC_C4B}
XC4 c4b c4 vdd gnd inv SC={SC_C4}
.ends cla
