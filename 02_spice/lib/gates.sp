* ============================================================================
* gates.sp : static CMOS gate library for the 4-bit CLA adder
* Karthik Karanam, 2025102038, VLSI Design course project, Monsoon 2026
*
* Every gate is sized "stack-equivalent": a transistor that sits on a path of
* k series devices gets k times the unit width, so the worst pull-up and the
* worst pull-down of every gate are as strong as a unit inverter (UN/UP).
* SC is a per-instance scale factor (multiples of 0.5, chosen so that all widths stay
* a whole number of lambda). L = 2 lambda everywhere.
* Diffusion area/perimeter as in the class tutorial (inverter.sp):
*   AS = AD = 5*W*LAMBDA, PS = PD = 10*LAMBDA + 2*W
*
* Gates (y is the output, all inverting):
*   inv    y = !a
*   nand2  y = !(a.b)
*   nor2   y = !(a+b)
*   nor4   y = !(a+b+c+d)
*   aoi21  y = !(a.b + c)
*   aoi22  y = !(a.b + c.d)
*   oaic2  y = !(x1.(y1 + x0))                          (= OAI21)
*   oaic3  y = !(x2.(y2 + x1.(y1 + x0)))
*   oaic4  y = !(x3.(y3 + x2.(y2 + x1.(y1 + x0))))
* The oaic gates are the carry gates: with x = g_bar, y = t_bar and the
* innermost x0 = c0_bar they give a true carry, e.g. oaic2 gives
* c1 = g0 + t0.c0. In every stack the innermost inputs (x0, y1) sit next to
* the output node, so the late carry input does not have to discharge or
* charge the whole stack.
* ============================================================================
.param LAMBDA=0.09u
* unit nMOS and pMOS widths in lambda (sizing study)
.param UN=6 UP=12

.subckt inv a y vdd gnd SC=1
.param wn={SC*UN*LAMBDA} wp={SC*UP*LAMBDA}
Mp y a vdd vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mn y a gnd gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
.ends inv

.subckt nand2 a b y vdd gnd SC=1
.param wn={2*SC*UN*LAMBDA} wp={SC*UP*LAMBDA}
Mpa y a vdd vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mpb y b vdd vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mna y a n1 gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
Mnb n1 b gnd gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
.ends nand2

.subckt nor2 a b y vdd gnd SC=1
.param wn={SC*UN*LAMBDA} wp={2*SC*UP*LAMBDA}
Mpa p1 a vdd vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mpb y b p1 vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mna y a gnd gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
Mnb y b gnd gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
.ends nor2

.subckt nor4 a b c d y vdd gnd SC=1
.param wn={SC*UN*LAMBDA} wp={4*SC*UP*LAMBDA}
Mpa p1 a vdd vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mpb p2 b p1 vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mpc p3 c p2 vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mpd y d p3 vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mna y a gnd gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
Mnb y b gnd gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
Mnc y c gnd gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
Mnd y d gnd gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
.ends nor4

* y = !(a.b + c)
.subckt aoi21 a b c y vdd gnd SC=1
.param wn2={2*SC*UN*LAMBDA} wn1={SC*UN*LAMBDA} wp={2*SC*UP*LAMBDA}
Mpa p1 a vdd vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mpb p1 b vdd vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mpc y c p1 vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mna y a n1 gnd CMOSN W={wn2} L={2*LAMBDA} AS={5*wn2*LAMBDA} PS={10*LAMBDA+2*wn2} AD={5*wn2*LAMBDA} PD={10*LAMBDA+2*wn2}
Mnb n1 b gnd gnd CMOSN W={wn2} L={2*LAMBDA} AS={5*wn2*LAMBDA} PS={10*LAMBDA+2*wn2} AD={5*wn2*LAMBDA} PD={10*LAMBDA+2*wn2}
Mnc y c gnd gnd CMOSN W={wn1} L={2*LAMBDA} AS={5*wn1*LAMBDA} PS={10*LAMBDA+2*wn1} AD={5*wn1*LAMBDA} PD={10*LAMBDA+2*wn1}
.ends aoi21

* y = !(a.b + c.d)
.subckt aoi22 a b c d y vdd gnd SC=1
.param wn={2*SC*UN*LAMBDA} wp={2*SC*UP*LAMBDA}
Mpa p1 a vdd vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mpb p1 b vdd vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mpc y c p1 vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mpd y d p1 vdd CMOSP W={wp} L={2*LAMBDA} AS={5*wp*LAMBDA} PS={10*LAMBDA+2*wp} AD={5*wp*LAMBDA} PD={10*LAMBDA+2*wp}
Mna y a n1 gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
Mnb n1 b gnd gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
Mnc y c n2 gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
Mnd n2 d gnd gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
.ends aoi22

* y = !(x1.(y1 + x0))     nMOS: y-(y1||x0)-n1-x1-gnd     pMOS: vdd-x1-y, vdd-y1-p1-x0-y
.subckt oaic2 x1 y1 x0 y vdd gnd SC=1
.param wn={2*SC*UN*LAMBDA} wp1={SC*UP*LAMBDA} wp2={2*SC*UP*LAMBDA}
Mpx1 y  x1 vdd vdd CMOSP W={wp1} L={2*LAMBDA} AS={5*wp1*LAMBDA} PS={10*LAMBDA+2*wp1} AD={5*wp1*LAMBDA} PD={10*LAMBDA+2*wp1}
Mpy1 p1 y1 vdd vdd CMOSP W={wp2} L={2*LAMBDA} AS={5*wp2*LAMBDA} PS={10*LAMBDA+2*wp2} AD={5*wp2*LAMBDA} PD={10*LAMBDA+2*wp2}
Mpx0 y  x0 p1  vdd CMOSP W={wp2} L={2*LAMBDA} AS={5*wp2*LAMBDA} PS={10*LAMBDA+2*wp2} AD={5*wp2*LAMBDA} PD={10*LAMBDA+2*wp2}
Mny1 y  y1 n1  gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
Mnx0 y  x0 n1  gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
Mnx1 n1 x1 gnd gnd CMOSN W={wn} L={2*LAMBDA} AS={5*wn*LAMBDA} PS={10*LAMBDA+2*wn} AD={5*wn*LAMBDA} PD={10*LAMBDA+2*wn}
.ends oaic2

* y = !(x2.(y2 + x1.(y1 + x0)))
* nMOS: y-(y1||x0)-na, na-x1-nb, y-y2-nb, nb-x2-gnd      (widths 3,3,3,3 and y2 2)
* pMOS: vdd-x2-y, vdd-y2-pc, pc-x1-y, pc-y1-pd, pd-x0-y   (widths x2 1, x1 2, y2 y1 x0 3)
.subckt oaic3 x2 y2 x1 y1 x0 y vdd gnd SC=1
.param wn3={3*SC*UN*LAMBDA} wn2={2*SC*UN*LAMBDA}
.param wp1={SC*UP*LAMBDA} wp2={2*SC*UP*LAMBDA} wp3={3*SC*UP*LAMBDA}
Mpx2 y  x2 vdd vdd CMOSP W={wp1} L={2*LAMBDA} AS={5*wp1*LAMBDA} PS={10*LAMBDA+2*wp1} AD={5*wp1*LAMBDA} PD={10*LAMBDA+2*wp1}
Mpy2 pc y2 vdd vdd CMOSP W={wp3} L={2*LAMBDA} AS={5*wp3*LAMBDA} PS={10*LAMBDA+2*wp3} AD={5*wp3*LAMBDA} PD={10*LAMBDA+2*wp3}
Mpx1 y  x1 pc  vdd CMOSP W={wp2} L={2*LAMBDA} AS={5*wp2*LAMBDA} PS={10*LAMBDA+2*wp2} AD={5*wp2*LAMBDA} PD={10*LAMBDA+2*wp2}
Mpy1 pd y1 pc  vdd CMOSP W={wp3} L={2*LAMBDA} AS={5*wp3*LAMBDA} PS={10*LAMBDA+2*wp3} AD={5*wp3*LAMBDA} PD={10*LAMBDA+2*wp3}
Mpx0 y  x0 pd  vdd CMOSP W={wp3} L={2*LAMBDA} AS={5*wp3*LAMBDA} PS={10*LAMBDA+2*wp3} AD={5*wp3*LAMBDA} PD={10*LAMBDA+2*wp3}
Mny1 y  y1 na  gnd CMOSN W={wn3} L={2*LAMBDA} AS={5*wn3*LAMBDA} PS={10*LAMBDA+2*wn3} AD={5*wn3*LAMBDA} PD={10*LAMBDA+2*wn3}
Mnx0 y  x0 na  gnd CMOSN W={wn3} L={2*LAMBDA} AS={5*wn3*LAMBDA} PS={10*LAMBDA+2*wn3} AD={5*wn3*LAMBDA} PD={10*LAMBDA+2*wn3}
Mnx1 na x1 nb  gnd CMOSN W={wn3} L={2*LAMBDA} AS={5*wn3*LAMBDA} PS={10*LAMBDA+2*wn3} AD={5*wn3*LAMBDA} PD={10*LAMBDA+2*wn3}
Mny2 y  y2 nb  gnd CMOSN W={wn2} L={2*LAMBDA} AS={5*wn2*LAMBDA} PS={10*LAMBDA+2*wn2} AD={5*wn2*LAMBDA} PD={10*LAMBDA+2*wn2}
Mnx2 nb x2 gnd gnd CMOSN W={wn3} L={2*LAMBDA} AS={5*wn3*LAMBDA} PS={10*LAMBDA+2*wn3} AD={5*wn3*LAMBDA} PD={10*LAMBDA+2*wn3}
.ends oaic3

* y = !(x3.(y3 + x2.(y2 + x1.(y1 + x0))))
* nMOS: y-(y1||x0)-na, na-x1-nb, y-y2-nb, nb-x2-nc, y-y3-nc, nc-x3-gnd
*       widths x3 x2 x1 y1 x0 = 4, y2 = 3, y3 = 2
* pMOS: vdd-x3-y, vdd-y3-pd, pd-x2-y, pd-y2-pe, pe-x1-y, pe-y1-pf, pf-x0-y
*       widths x3 = 1, x2 = 2, x1 = 3, y3 y2 y1 x0 = 4
.subckt oaic4 x3 y3 x2 y2 x1 y1 x0 y vdd gnd SC=1
.param wn4={4*SC*UN*LAMBDA} wn3={3*SC*UN*LAMBDA} wn2={2*SC*UN*LAMBDA}
.param wp1={SC*UP*LAMBDA} wp2={2*SC*UP*LAMBDA} wp3={3*SC*UP*LAMBDA} wp4={4*SC*UP*LAMBDA}
Mpx3 y  x3 vdd vdd CMOSP W={wp1} L={2*LAMBDA} AS={5*wp1*LAMBDA} PS={10*LAMBDA+2*wp1} AD={5*wp1*LAMBDA} PD={10*LAMBDA+2*wp1}
Mpy3 pd y3 vdd vdd CMOSP W={wp4} L={2*LAMBDA} AS={5*wp4*LAMBDA} PS={10*LAMBDA+2*wp4} AD={5*wp4*LAMBDA} PD={10*LAMBDA+2*wp4}
Mpx2 y  x2 pd  vdd CMOSP W={wp2} L={2*LAMBDA} AS={5*wp2*LAMBDA} PS={10*LAMBDA+2*wp2} AD={5*wp2*LAMBDA} PD={10*LAMBDA+2*wp2}
Mpy2 pe y2 pd  vdd CMOSP W={wp4} L={2*LAMBDA} AS={5*wp4*LAMBDA} PS={10*LAMBDA+2*wp4} AD={5*wp4*LAMBDA} PD={10*LAMBDA+2*wp4}
Mpx1 y  x1 pe  vdd CMOSP W={wp3} L={2*LAMBDA} AS={5*wp3*LAMBDA} PS={10*LAMBDA+2*wp3} AD={5*wp3*LAMBDA} PD={10*LAMBDA+2*wp3}
Mpy1 pf y1 pe  vdd CMOSP W={wp4} L={2*LAMBDA} AS={5*wp4*LAMBDA} PS={10*LAMBDA+2*wp4} AD={5*wp4*LAMBDA} PD={10*LAMBDA+2*wp4}
Mpx0 y  x0 pf  vdd CMOSP W={wp4} L={2*LAMBDA} AS={5*wp4*LAMBDA} PS={10*LAMBDA+2*wp4} AD={5*wp4*LAMBDA} PD={10*LAMBDA+2*wp4}
Mny1 y  y1 na  gnd CMOSN W={wn4} L={2*LAMBDA} AS={5*wn4*LAMBDA} PS={10*LAMBDA+2*wn4} AD={5*wn4*LAMBDA} PD={10*LAMBDA+2*wn4}
Mnx0 y  x0 na  gnd CMOSN W={wn4} L={2*LAMBDA} AS={5*wn4*LAMBDA} PS={10*LAMBDA+2*wn4} AD={5*wn4*LAMBDA} PD={10*LAMBDA+2*wn4}
Mnx1 na x1 nb  gnd CMOSN W={wn4} L={2*LAMBDA} AS={5*wn4*LAMBDA} PS={10*LAMBDA+2*wn4} AD={5*wn4*LAMBDA} PD={10*LAMBDA+2*wn4}
Mny2 y  y2 nb  gnd CMOSN W={wn3} L={2*LAMBDA} AS={5*wn3*LAMBDA} PS={10*LAMBDA+2*wn3} AD={5*wn3*LAMBDA} PD={10*LAMBDA+2*wn3}
Mnx2 nb x2 nc  gnd CMOSN W={wn4} L={2*LAMBDA} AS={5*wn4*LAMBDA} PS={10*LAMBDA+2*wn4} AD={5*wn4*LAMBDA} PD={10*LAMBDA+2*wn4}
Mny3 y  y3 nc  gnd CMOSN W={wn2} L={2*LAMBDA} AS={5*wn2*LAMBDA} PS={10*LAMBDA+2*wn2} AD={5*wn2*LAMBDA} PD={10*LAMBDA+2*wn2}
Mnx3 nc x3 gnd gnd CMOSN W={wn4} L={2*LAMBDA} AS={5*wn4*LAMBDA} PS={10*LAMBDA+2*wn4} AD={5*wn4*LAMBDA} PD={10*LAMBDA+2*wn4}
.ends oaic4
