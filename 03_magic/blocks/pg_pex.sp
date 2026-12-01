* NGSPICE file created from pg.ext - technology: scmos

.subckt nor2_x3 a b y vdd gnd a_9_102#
M1000 a_9_102# a vdd vdd CMOSP w=6.48u l=0.18u
+  ad=1.7496p pd=7.02u as=2.916p ps=13.860001u
M1001 y a gnd Gnd CMOSN w=1.62u l=0.18u
+  ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1002 y b a_9_102# vdd CMOSP w=6.48u l=0.18u
+  ad=2.916p pd=13.860001u as=1.7496p ps=7.02u
M1003 gnd b y Gnd CMOSN w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.4374p ps=2.16u
C0 vdd a 0.01952f
C1 b y 0.037801f
C2 a gnd 7.27e-19
C3 vdd b 0.018793f
C4 b gnd 7.27e-19
C5 a b 0.217178f
C6 vdd y 0.00796f
C7 y gnd 0.371142f
C8 a y 0.01734f
.ends

.subckt aoi21_x1 a b c y vdd gnd a_2_102#
M1000 vdd a a_2_102# vdd CMOSP w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.972p ps=5.22u
M1001 a_2_102# b vdd vdd CMOSP w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.5832p ps=2.7u
M1002 gnd b a_9_42# Gnd CMOSN w=1.08u l=0.18u
+  ad=0.2673p pd=1.62u as=0.2916p ps=1.62u
M1003 a_9_42# a y Gnd CMOSN w=1.08u l=0.18u
+  ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1004 y c gnd Gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.98u as=0.2673p ps=1.62u
M1005 y c a_2_102# vdd CMOSP w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.5832p ps=2.7u
C0 a_2_102# a 0.006509f
C1 y gnd 0.061857f
C2 b y 0.008978f
C3 a b 0.217178f
C4 vdd c 0.018633f
C5 a_2_102# b 0.006509f
C6 b gnd 0.001212f
C7 c y 0.092583f
C8 vdd y 0.007863f
C9 a_9_42# gnd 1.7e-19
C10 a_2_102# c 0.001575f
C11 vdd a 0.01936f
C12 a_2_102# vdd 0.573076f
C13 c gnd 7.27e-19
C14 a y 0.079284f
C15 b c 0.205846f
C16 a_2_102# y 0.309285f
C17 vdd b 0.018971f
.ends

.subckt nand2_x1p5 a b y vdd gnd
M1000 y b vdd vdd CMOSP w=1.62u l=0.18u
+  ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1001 a_9_36# b gnd Gnd CMOSN w=1.62u l=0.18u
+  ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1002 vdd a y vdd CMOSP w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.4374p ps=2.16u
M1003 y a a_9_36# Gnd CMOSN w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.4374p ps=2.16u
C0 vdd b 0.01936f
C1 b gnd 7.27e-19
C2 a y 0.092382f
C3 vdd a 0.01936f
C4 vdd y 0.379174f
C5 b a 0.217178f
C6 b y 0.003594f
.ends

.subckt inv_x1 a y vdd gnd
M1000 y a vdd vdd CMOSP w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1001 y a gnd Gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.98u as=0.243p ps=1.98u
C0 a y 0.030437f
C1 a gnd 7.27e-19
C2 vdd a 0.019748f
C3 y gnd 0.061857f
C4 vdd y 0.131674f
.ends

.subckt pg_pex a0 a1 a2 a3 b0 b1 b2 b3 gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 p0 p1 p2 p3 pb0
+ pb1 pb2 pb3 vdd gnd
Xt0 a0 b0 tb0 vdd gnd t0/a_9_102# nor2_x3
Xt1 a1 b1 tb1 vdd gnd t1/a_9_102# nor2_x3
Xt2 a2 b2 tb2 vdd gnd t2/a_9_102# nor2_x3
Xt3 a3 b3 tb3 vdd gnd t3/a_9_102# nor2_x3
Xp0 a0 b0 tb0 p0 vdd gnd p0/a_2_102# aoi21_x1
Xp1 a1 b1 tb1 p1 vdd gnd p1/a_2_102# aoi21_x1
Xp2 a2 b2 tb2 p2 vdd gnd p2/a_2_102# aoi21_x1
Xp3 a3 b3 tb3 p3 vdd gnd p3/a_2_102# aoi21_x1
Xg0 a0 b0 gb0 vdd gnd nand2_x1p5
Xg1 a1 b1 gb1 vdd gnd nand2_x1p5
Xg3 a3 b3 gb3 vdd gnd nand2_x1p5
Xg2 a2 b2 gb2 vdd gnd nand2_x1p5
Xpb0 p0 pb0 vdd gnd inv_x1
Xpb1 p1 pb1 vdd gnd inv_x1
Xpb2 p2 pb2 vdd gnd inv_x1
Xpb3 p3 pb3 vdd gnd inv_x1
C0 vdd pb1 0.013214f
C1 p1/a_2_102# a1 0.007147f
C2 a1 gb1 0.049227f
C3 vdd p2 0.013027f
C4 vdd a2 0.016448f
C5 vdd p2/a_2_102# 4.83e-20
C6 tb1 a1 0.00629f
C7 tb0 p0/a_2_102# 0.007791f
C8 a0 gb0 0.049227f
C9 p3/a_2_102# a3 0.007147f
C10 vdd a3 0.016448f
C11 vdd p0/a_2_102# 4.83e-20
C12 b2 a2 0.299744f
C13 p2/a_2_102# b2 0.011031f
C14 vdd a1 0.016448f
C15 tb0 a0 0.00629f
C16 vdd a0 0.016448f
C17 b3 a3 0.299744f
C18 vdd pb2 0.013214f
C19 t2/a_9_102# b2 0.002402f
C20 t3/a_9_102# b3 0.002402f
C21 tb1 p1 0.100182f
C22 b1 a1 0.299744f
C23 p0/a_2_102# b0 0.011031f
C24 vdd gb2 0.02071f
C25 tb1 p1/a_2_102# 0.007791f
C26 tb3 p3 0.100182f
C27 vdd p1 0.013027f
C28 vdd gb3 0.02071f
C29 b2 gb2 0.021749f
C30 b0 a0 0.299744f
C31 p2/a_2_102# a2 0.007147f
C32 t1/a_9_102# b1 0.002402f
C33 tb3 p3/a_2_102# 0.007791f
C34 vdd tb3 0.022882f
C35 vdd p1/a_2_102# 4.83e-20
C36 vdd gb1 0.02071f
C37 p3 pb3 0.054789f
C38 vdd tb2 0.022882f
C39 vdd gb0 0.02071f
C40 b3 gb3 0.021749f
C41 vdd pb3 0.013035f
C42 t0/a_9_102# b0 0.002402f
C43 vdd tb1 0.022882f
C44 tb2 b2 0.191155f
C45 tb3 b3 0.191155f
C46 vdd p3 0.013027f
C47 p2 pb2 0.054789f
C48 t2/a_9_102# a2 0.002967f
C49 t3/a_9_102# a3 0.002967f
C50 vdd tb0 0.022882f
C51 p1/a_2_102# b1 0.011031f
C52 vdd p3/a_2_102# 4.83e-20
C53 b1 gb1 0.021749f
C54 p0/a_2_102# a0 0.007147f
C55 vdd pb0 0.013214f
C56 p1 pb1 0.054789f
C57 vdd b2 0.016874f
C58 tb1 b1 0.191155f
C59 a2 gb2 0.049227f
C60 b0 gb0 0.021749f
C61 p3/a_2_102# b3 0.011031f
C62 t1/a_9_102# a1 0.002967f
C63 vdd b3 0.016874f
C64 tb0 p0 0.095832f
C65 vdd p0 0.013027f
C66 p0 pb0 0.054789f
C67 vdd b1 0.016874f
C68 tb0 b0 0.191155f
C69 tb2 p2 0.100182f
C70 a3 gb3 0.049227f
C71 t0/a_9_102# a0 0.002967f
C72 vdd b0 0.016874f
C73 tb2 a2 0.00629f
C74 tb3 a3 0.00629f
C75 tb2 p2/a_2_102# 0.007791f
.ends

