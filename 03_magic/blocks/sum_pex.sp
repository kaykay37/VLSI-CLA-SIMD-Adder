* NGSPICE file created from sum.ext - technology: scmos

.subckt aoi22_x1 a b c d y vdd gnd a_2_102#
M1000 a_2_102# d y vdd CMOSP w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.5832p ps=2.7u
M1001 vdd b a_2_102# vdd CMOSP w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.972p ps=5.22u
M1002 a_2_102# a vdd vdd CMOSP w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.5832p ps=2.7u
M1003 y a a_9_42# Gnd CMOSN w=1.08u l=0.18u
+  ad=0.2916p pd=1.62u as=0.2916p ps=1.62u
M1004 a_9_42# b gnd Gnd CMOSN w=1.08u l=0.18u
+  ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1005 a_25_42# c y Gnd CMOSN w=1.08u l=0.18u
+  ad=0.2916p pd=1.62u as=0.2916p ps=1.62u
M1006 y c a_2_102# vdd CMOSP w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.5832p ps=2.7u
M1007 gnd d a_25_42# Gnd CMOSN w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.2916p ps=1.62u
C0 d y 0.097766f
C1 b a 0.217178f
C2 vdd c 0.018245f
C3 a_2_102# c 0.002302f
C4 a_2_102# vdd 1.49035f
C5 d gnd 7.27e-19
C6 a y 0.003594f
C7 c d 0.217178f
C8 b gnd 7.27e-19
C9 vdd d 0.018633f
C10 vdd b 0.01936f
C11 a_2_102# d 7.27e-19
C12 a_2_102# b 0.006509f
C13 c y 0.082878f
C14 a c 0.217177f
C15 vdd y 0.007936f
C16 a_2_102# y 0.556713f
C17 vdd a 0.018971f
C18 a_2_102# a 0.007236f
.ends

.subckt inv_x2 a y vdd gnd
M1000 y a vdd vdd CMOSP w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1001 y a gnd Gnd CMOSN w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.486p ps=3.06u
C0 a y 0.030437f
C1 a gnd 7.27e-19
C2 vdd a 0.019748f
C3 y gnd 0.123714f
C4 vdd y 0.255388f
.ends

.subckt sum_pex p0 p1 p2 p3 pb0 pb1 pb2 pb3 c0 c1 c2 c3 s0 s1 s2 s3 vdd gnd
Xs0 p0 c0 pb0 s0/d s0 vdd gnd s0/a_2_102# aoi22_x1
Xs1 p1 c1 pb1 s1/d s1 vdd gnd s1/a_2_102# aoi22_x1
Xs2 p2 c2 pb2 s2/d s2 vdd gnd s2/a_2_102# aoi22_x1
Xs3 p3 c3 pb3 s3/d s3 vdd gnd s3/a_2_102# aoi22_x1
Xcb0 c0 s0/d vdd gnd inv_x2
Xcb1 c1 s1/d vdd gnd inv_x2
Xcb2 c2 s2/d vdd gnd inv_x2
Xcb3 c3 s3/d vdd gnd inv_x2
C0 s1/a_2_102# c1 0.007147f
C1 s0 vdd 0.018789f
C2 s2/d s2 0.061028f
C3 p0 vdd 0.002835f
C4 p2 s2/d 0.013782f
C5 s0/d s0 0.061028f
C6 c2 p2 0.063714f
C7 vdd pb3 0.001046f
C8 p0 s0/d 0.013782f
C9 s2/a_2_102# pb2 0.001655f
C10 c0 p0 0.063714f
C11 vdd s3/a_2_102# 4.83e-20
C12 s0/a_2_102# pb0 0.001655f
C13 vdd s2/d 0.017792f
C14 pb3 s3 0.004481f
C15 vdd c2 0.007812f
C16 p3 pb3 0.063711f
C17 c3 s3/d 0.093995f
C18 pb1 s1 0.004481f
C19 s3/a_2_102# s3 0.001367f
C20 p1 pb1 0.063711f
C21 vdd s1 0.018789f
C22 s3/a_2_102# p3 0.011209f
C23 s1/a_2_102# s1 0.001367f
C24 vdd p1 0.002835f
C25 pb1 s1/d 0.073676f
C26 s1/a_2_102# p1 0.011209f
C27 vdd s1/d 0.017792f
C28 s1/a_2_102# s1/d 0.009329f
C29 pb0 vdd 0.001046f
C30 p2 s2 9.58e-21
C31 pb2 s2/d 0.073676f
C32 vdd s3/d 0.017792f
C33 p0 s0 9.58e-21
C34 pb0 s0/d 0.073676f
C35 s0/a_2_102# vdd 4.83e-20
C36 vdd c3 0.007812f
C37 s2/a_2_102# s2/d 0.009329f
C38 s2/a_2_102# c2 0.007147f
C39 s0/a_2_102# s0/d 0.009329f
C40 vdd s2 0.018789f
C41 s3/d s3 0.061028f
C42 s0/a_2_102# c0 0.007147f
C43 vdd p2 0.002835f
C44 p3 s3/d 0.013782f
C45 c3 p3 0.063714f
C46 s3/a_2_102# pb3 0.001655f
C47 vdd pb1 0.001046f
C48 c1 p1 0.063714f
C49 s1/a_2_102# pb1 0.001655f
C50 c1 s1/d 0.093995f
C51 s1/a_2_102# vdd 4.83e-20
C52 s0/d vdd 0.017792f
C53 pb2 s2 0.004481f
C54 c0 vdd 0.007812f
C55 c2 s2/d 0.093995f
C56 p2 pb2 0.063711f
C57 vdd s3 0.018448f
C58 pb0 s0 0.004481f
C59 vdd p3 0.002835f
C60 s2/a_2_102# s2 0.001367f
C61 p0 pb0 0.063711f
C62 c0 s0/d 0.093995f
C63 s2/a_2_102# p2 0.011209f
C64 s0/a_2_102# s0 0.001367f
C65 s0/a_2_102# p0 0.011209f
C66 vdd pb2 0.001046f
C67 p3 s3 9.58e-21
C68 pb3 s3/d 0.073676f
C69 vdd s2/a_2_102# 4.83e-20
C70 p1 s1 9.58e-21
C71 s3/a_2_102# s3/d 0.009329f
C72 s1 s1/d 0.061028f
C73 s3/a_2_102# c3 0.007147f
C74 vdd c1 0.007812f
C75 p1 s1/d 0.013782f
.ends

