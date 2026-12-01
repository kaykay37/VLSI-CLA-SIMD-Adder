* ============================================================================
* cgate.sp : carry-gating cell of the SIMD-reconfigurable 8-bit adder (II.2)
* Karthik Karanam, 2025102038, VLSI Design course project, Monsoon 2026
*
*   ci1 = co0 AND (NOT mode)        static CMOS, three gates:
*     modeb = INV(mode)             mode is static during an add, so this inverter is off the carry path
*     nb    = NAND2(co0, modeb)     co0 on input a, next to the output node (fast input)
*     ci1   = INV(nb)               drives c0 of CLA1 (c0b inverter, c4b AOI21 and sum slice 0)
* mode = 0 (8-bit): ci1 = co0.  mode = 1 (dual 4-bit): ci1 = 0.
* Needs gates.sp. Sizes from the sizing study (logs/p5/sizing).
* ============================================================================
.param SC_GM=1 SC_GN=1.5 SC_GI=3

.subckt cgate co0 mode ci1 vdd gnd
XGM mode modeb vdd gnd inv SC={SC_GM}
XGN co0 modeb nb vdd gnd nand2 SC={SC_GN}
XGI nb ci1 vdd gnd inv SC={SC_GI}
.ends cgate
