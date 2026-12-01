* NGSPICE file created from cla.ext - technology: scmos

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
C0 b gnd 0.001212f
C1 c y 0.092583f
C2 a_9_42# gnd 1.7e-19
C3 vdd y 0.007863f
C4 vdd a 0.01936f
C5 a_2_102# c 0.001575f
C6 a_2_102# vdd 0.573076f
C7 c gnd 7.27e-19
C8 b c 0.205846f
C9 a y 0.079284f
C10 a_2_102# y 0.309285f
C11 vdd b 0.018971f
C12 a_2_102# a 0.006509f
C13 y gnd 0.061857f
C14 b y 0.008978f
C15 a b 0.217178f
C16 vdd c 0.018633f
C17 a_2_102# b 0.006509f
.ends

.subckt inv_x2p5 a y vdd gnd
M1000 y a vdd vdd CMOSP w=2.7u l=0.18u
+  ad=1.215p pd=6.3u as=1.215p ps=6.3u
M1001 y a gnd Gnd CMOSN w=1.35u l=0.18u
+  ad=0.6075p pd=3.6u as=0.6075p ps=3.6u
C0 y gnd 0.154642f
C1 vdd y 0.317245f
C2 a y 0.030437f
C3 a gnd 7.27e-19
C4 vdd a 0.019748f
.ends

.subckt oaic2_x1 x1 y1 x0 y vdd gnd a_17_102#
M1000 vdd x1 y vdd CMOSP w=1.08u l=0.18u
+  ad=0.5346p pd=2.7u as=0.486p ps=3.06u
M1001 a_17_102# y1 vdd vdd CMOSP w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.5346p ps=2.7u
M1002 y y1 a_9_42# Gnd CMOSN w=1.08u l=0.18u
+  ad=0.2916p pd=1.62u as=0.2916p ps=1.62u
M1003 a_9_42# x1 gnd Gnd CMOSN w=1.08u l=0.18u
+  ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1004 a_9_42# x0 y Gnd CMOSN w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.2916p ps=1.62u
M1005 y x0 a_17_102# vdd CMOSP w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.5832p ps=2.7u
C0 x1 y 0.010957f
C1 a_9_42# gnd 0.639189f
C2 vdd y 0.139827f
C3 y1 x1 0.205847f
C4 vdd y1 0.02007f
C5 a_9_42# x0 7.27e-19
C6 a_17_102# vdd 3.4e-19
C7 x1 gnd 7.27e-19
C8 y1 y 0.080898f
C9 a_9_42# x1 7.27e-19
C10 vdd x0 0.018633f
C11 x0 y 0.099946f
C12 y1 x0 0.217177f
C13 vdd x1 0.019489f
C14 a_9_42# y 0.247428f
C15 a_9_42# y1 7.27e-19
.ends

.subckt oaic3_x1 x2 y2 x1 y1 x0 y vdd gnd a_17_102# a_41_102#
M1000 a_17_102# x1 y vdd CMOSP w=2.16u l=0.18u
+  ad=0.8262p pd=3.78u as=0.972p ps=5.22u
M1001 vdd x2 y vdd CMOSP w=1.08u l=0.18u
+  ad=0.7776p pd=3.78u as=0.486p ps=3.06u
M1002 a_9_36# x2 gnd Gnd CMOSN w=1.62u l=0.18u
+  ad=0.4131p pd=2.16u as=0.729p ps=4.14u
M1003 y y1 a_33_36# Gnd CMOSN w=1.62u l=0.18u
+  ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1004 a_17_102# y2 vdd vdd CMOSP w=3.24u l=0.18u
+  ad=1.458p pd=7.38u as=0.7776p ps=3.78u
M1005 y y2 a_9_36# Gnd CMOSN w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.4131p ps=2.16u
M1006 a_33_36# x0 y Gnd CMOSN w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.4374p ps=2.16u
M1007 a_41_102# y1 a_17_102# vdd CMOSP w=3.24u l=0.18u
+  ad=0.8748p pd=3.78u as=0.8262p ps=3.78u
M1008 a_33_36# x1 a_9_36# Gnd CMOSN w=1.62u l=0.18u
+  ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1009 y x0 a_41_102# vdd CMOSP w=3.24u l=0.18u
+  ad=1.458p pd=7.38u as=0.8748p ps=3.78u
C0 vdd x0 0.018633f
C1 a_9_36# y 0.247428f
C2 a_17_102# y2 7.27e-19
C3 a_9_36# a_33_36# 0.432999f
C4 y1 y 0.088463f
C5 vdd x2 0.019489f
C6 a_33_36# y 0.371142f
C7 a_9_36# x1 7.27e-19
C8 a_33_36# y1 7.27e-19
C9 vdd y2 0.021428f
C10 a_17_102# y 0.494856f
C11 a_17_102# y1 0.001697f
C12 y x1 0.089267f
C13 x2 gnd 7.27e-19
C14 x0 y 0.100148f
C15 y1 x1 0.205846f
C16 y1 x0 0.217178f
C17 vdd y 0.148069f
C18 y2 x2 0.194516f
C19 a_33_36# x1 7.27e-19
C20 a_9_36# gnd 0.639223f
C21 a_17_102# x1 7.27e-19
C22 a_33_36# x0 7.27e-19
C23 a_9_36# x2 0.001212f
C24 vdd y1 0.018374f
C25 a_9_36# y2 7.27e-19
C26 a_17_102# vdd 1.13355f
C27 a_17_102# a_41_102# 3.4e-19
C28 x2 y 0.010957f
C29 y2 y 0.081703f
C30 vdd x1 0.018762f
C31 a_33_36# gnd 0.20619f
.ends

.subckt oaic4_x1p5 x3 y3 x2 y2 x1 y1 x0 y vdd gnd a_25_102# a_17_102# a_57_102#
M1000 vdd x3 y vdd CMOSP w=1.62u l=0.18u
+  ad=1.5309p pd=7.02u as=0.729p ps=4.14u
M1001 a_49_18# x0 y Gnd CMOSN w=3.24u l=0.18u
+  ad=1.458p pd=7.38u as=0.8748p ps=3.78u
M1002 a_17_102# y3 vdd vdd CMOSP w=6.48u l=0.18u
+  ad=1.7496p pd=7.02u as=1.5309p ps=7.02u
M1003 a_57_102# y1 a_25_102# vdd CMOSP w=6.48u l=0.18u
+  ad=1.7496p pd=7.02u as=1.6767p ps=7.02u
M1004 a_9_18# x3 gnd Gnd CMOSN w=3.24u l=0.18u
+  ad=0.8019p pd=3.78u as=1.458p ps=7.38u
M1005 y x2 a_17_102# vdd CMOSP w=3.24u l=0.18u
+  ad=1.2393p pd=5.4u as=1.458p ps=7.38u
M1006 a_25_27# x2 a_9_18# Gnd CMOSN w=3.24u l=0.18u
+  ad=0.8748p pd=3.78u as=1.458p ps=7.38u
M1007 y x0 a_57_102# vdd CMOSP w=6.48u l=0.18u
+  ad=2.916p pd=13.860001u as=1.7496p ps=7.02u
M1008 a_25_102# y2 a_17_102# vdd CMOSP w=6.48u l=0.18u
+  ad=2.916p pd=13.860001u as=1.7496p ps=7.02u
M1009 a_49_18# x1 a_25_27# Gnd CMOSN w=3.24u l=0.18u
+  ad=0.8748p pd=3.78u as=0.8748p ps=3.78u
M1010 a_25_102# x1 y vdd CMOSP w=4.86u l=0.18u
+  ad=1.6767p pd=7.02u as=1.2393p ps=5.4u
M1011 a_25_27# y2 y Gnd CMOSN w=2.43u l=0.18u
+  ad=1.0935p pd=5.76u as=0.6156p ps=2.97u
M1012 y y3 a_9_18# Gnd CMOSN w=1.62u l=0.18u
+  ad=0.6156p pd=2.97u as=0.8019p ps=3.78u
M1013 y y1 a_49_18# Gnd CMOSN w=3.24u l=0.18u
+  ad=0.8748p pd=3.78u as=0.8748p ps=3.78u
C0 a_17_102# y2 0.006347f
C1 x1 x2 0.205847f
C2 y1 gnd 8.03e-20
C3 y1 y 0.088463f
C4 a_49_18# x1 7.27e-19
C5 a_25_27# x2 0.006347f
C6 a_9_18# gnd 0.721767f
C7 vdd y 0.20966f
C8 y3 x3 0.194516f
C9 y3 y2 0.205846f
C10 vdd y1 0.018535f
C11 a_9_18# y 0.185775f
C12 a_49_18# x0 0.001615f
C13 a_17_102# y 0.707919f
C14 a_25_27# y2 0.001816f
C15 a_25_27# a_49_18# 0.371142f
C16 a_25_102# y2 7.27e-19
C17 a_17_102# vdd 0.767795f
C18 a_25_102# a_57_102# 5.1e-19
C19 x1 gnd 1.61e-19
C20 y x1 0.088463f
C21 x0 gnd 8.03e-20
C22 y1 x1 0.205846f
C23 x0 y 0.100148f
C24 y1 x0 0.217178f
C25 y3 y 0.080898f
C26 vdd x1 0.018503f
C27 vdd x0 0.018793f
C28 a_25_27# y 0.522348f
C29 vdd y3 0.023625f
C30 a_25_102# y 0.371142f
C31 a_9_18# y3 7.27e-19
C32 a_25_102# y1 0.002181f
C33 a_9_18# a_25_27# 0.704511f
C34 a_25_102# vdd 0.324966f
C35 a_17_102# y3 0.001575f
C36 a_17_102# a_25_102# 1.16844f
C37 x2 gnd 1.61e-19
C38 y x2 0.088864f
C39 x3 gnd 8.88e-19
C40 x3 y 0.010957f
C41 a_49_18# gnd 0.20619f
C42 y2 y 0.088663f
C43 vdd x2 0.018762f
C44 a_9_18# x2 7.27e-19
C45 a_25_27# x1 0.001575f
C46 vdd x3 0.019489f
C47 a_49_18# y 0.797325f
C48 a_17_102# x2 0.001816f
C49 a_25_102# x1 7.27e-19
C50 a_49_18# y1 0.001615f
C51 a_9_18# x3 0.002181f
C52 vdd y2 0.018793f
.ends

.subckt inv_x2 a y vdd gnd
M1000 y a vdd vdd CMOSP w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1001 y a gnd Gnd CMOSN w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.486p ps=3.06u
C0 y gnd 0.123714f
C1 vdd y 0.255388f
C2 a y 0.030437f
C3 a gnd 7.27e-19
C4 vdd a 0.019748f
.ends

.subckt nor4_x1 a b c d y vdd gnd a_25_102# a_17_102# a_9_102#
M1000 y d a_25_102# vdd CMOSP w=4.32u l=0.18u
+  ad=1.944p pd=9.54u as=1.1664p ps=4.86u
M1001 a_9_102# a vdd vdd CMOSP w=4.32u l=0.18u
+  ad=1.1664p pd=4.86u as=1.944p ps=9.54u
M1002 a_17_102# b a_9_102# vdd CMOSP w=4.32u l=0.18u
+  ad=1.1664p pd=4.86u as=1.1664p ps=4.86u
M1003 gnd b y Gnd CMOSN w=0.54u l=0.18u
+  ad=0.1458p pd=1.08u as=0.1458p ps=1.08u
M1004 y a gnd Gnd CMOSN w=0.54u l=0.18u
+  ad=0.1458p pd=1.08u as=0.243p ps=1.98u
M1005 y c gnd Gnd CMOSN w=0.54u l=0.18u
+  ad=0.1458p pd=1.08u as=0.1458p ps=1.08u
M1006 a_25_102# c a_17_102# vdd CMOSP w=4.32u l=0.18u
+  ad=1.1664p pd=4.86u as=1.1664p ps=4.86u
M1007 gnd d y Gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.98u as=0.1458p ps=1.08u
C0 b c 0.217177f
C1 vdd y 0.00796f
C2 vdd b 0.018245f
C3 c gnd 7.27e-19
C4 d y 0.038002f
C5 a y 0.01734f
C6 a b 0.217178f
C7 vdd c 0.018245f
C8 d gnd 7.27e-19
C9 c d 0.217178f
C10 b y 0.010957f
C11 a gnd 7.27e-19
C12 vdd d 0.018633f
C13 vdd a 0.01936f
C14 y gnd 0.247428f
C15 b gnd 7.27e-19
C16 c y 0.079485f
.ends

.subckt oaic4_x1 x3 y3 x2 y2 x1 y1 x0 y vdd gnd a_25_102# a_17_102# a_57_102#
M1000 a_9_30# x3 gnd Gnd CMOSN w=2.16u l=0.18u
+  ad=0.5346p pd=2.7u as=0.972p ps=5.22u
M1001 vdd x3 y vdd CMOSP w=1.08u l=0.18u
+  ad=1.0206p pd=4.86u as=0.486p ps=3.06u
M1002 a_25_36# x2 a_9_30# Gnd CMOSN w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.972p ps=5.22u
M1003 a_25_36# y2 y Gnd CMOSN w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.4131p ps=2.16u
M1004 a_17_102# y3 vdd vdd CMOSP w=4.32u l=0.18u
+  ad=1.1664p pd=4.86u as=1.0206p ps=4.86u
M1005 a_57_102# y1 a_25_102# vdd CMOSP w=4.32u l=0.18u
+  ad=1.1664p pd=4.86u as=1.1178p ps=4.86u
M1006 y y3 a_9_30# Gnd CMOSN w=1.08u l=0.18u
+  ad=0.4131p pd=2.16u as=0.5346p ps=2.7u
M1007 a_49_30# x1 a_25_36# Gnd CMOSN w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.5832p ps=2.7u
M1008 y x2 a_17_102# vdd CMOSP w=2.16u l=0.18u
+  ad=0.8262p pd=3.78u as=0.972p ps=5.22u
M1009 y x0 a_57_102# vdd CMOSP w=4.32u l=0.18u
+  ad=1.944p pd=9.54u as=1.1664p ps=4.86u
M1010 a_25_102# y2 a_17_102# vdd CMOSP w=4.32u l=0.18u
+  ad=1.944p pd=9.54u as=1.1664p ps=4.86u
M1011 y y1 a_49_30# Gnd CMOSN w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.5832p ps=2.7u
M1012 a_25_102# x1 y vdd CMOSP w=3.24u l=0.18u
+  ad=1.1178p pd=4.86u as=0.8262p ps=3.78u
M1013 a_49_30# x0 y Gnd CMOSN w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.5832p ps=2.7u
C0 a_17_102# y2 0.006347f
C1 x1 x2 0.205847f
C2 y1 y 0.088463f
C3 a_49_30# x1 7.27e-19
C4 a_25_36# x2 0.006347f
C5 a_9_30# gnd 0.721733f
C6 vdd y 0.147803f
C7 y3 x3 0.194516f
C8 y3 y2 0.205846f
C9 vdd y1 0.018374f
C10 a_9_30# y 0.12385f
C11 a_49_30# x0 7.27e-19
C12 a_17_102# y 0.584205f
C13 a_25_36# y2 0.001816f
C14 a_25_36# a_49_30# 0.247428f
C15 a_25_102# y2 7.27e-19
C16 a_17_102# vdd 0.520264f
C17 a_25_102# a_57_102# 3.4e-19
C18 y x1 0.088463f
C19 y1 x1 0.205846f
C20 x0 y 0.100148f
C21 y1 x0 0.217178f
C22 y3 y 0.080898f
C23 vdd x1 0.018503f
C24 vdd x0 0.018633f
C25 a_25_36# y 0.460491f
C26 vdd y3 0.02201f
C27 a_25_102# y 0.247428f
C28 a_9_30# y3 7.27e-19
C29 a_25_102# y1 0.001697f
C30 a_9_30# a_25_36# 0.488011f
C31 a_25_102# vdd 0.388518f
C32 a_17_102# y3 0.001575f
C33 a_17_102# a_25_102# 0.797296f
C34 y x2 0.088864f
C35 x3 gnd 7.27e-19
C36 x3 y 0.010957f
C37 a_49_30# gnd 0.20619f
C38 y2 y 0.088663f
C39 vdd x2 0.018762f
C40 a_9_30# x2 7.27e-19
C41 a_25_36# x1 0.001575f
C42 vdd x3 0.019489f
C43 a_49_30# y 0.494856f
C44 a_17_102# x2 0.001816f
C45 a_25_102# x1 7.27e-19
C46 a_49_30# y1 7.27e-19
C47 a_9_30# x3 0.001697f
C48 vdd y2 0.018633f
.ends

.subckt cla_pex gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 c0 c1 c2 c3 c4 vdd gnd
Xxc4b xt30/y c0 xg30/y xc4/a vdd gnd xc4b/a_2_102# aoi21_x1
Xxc0b c0 xc3/x0 vdd gnd inv_x2p5
Xxc1 gb0 tb0 xc3/x0 c1 vdd gnd xc1/a_17_102# oaic2_x1
Xxc2 gb1 tb1 gb0 tb0 xc3/x0 c2 vdd gnd xc2/a_17_102# xc2/a_41_102# oaic3_x1
Xxc3 gb2 tb2 gb1 tb1 gb0 tb0 xc3/x0 c3 vdd gnd xc3/a_25_102# xc3/a_17_102# xc3/a_57_102#
+ oaic4_x1p5
Xxc4 xc4/a c4 vdd gnd inv_x2
Xxt30 tb0 tb1 tb2 tb3 xt30/y vdd gnd xt30/a_25_102# xt30/a_17_102# xt30/a_9_102# nor4_x1
Xxg30 gb3 tb3 gb2 tb2 gb1 tb1 gb0 xg30/y vdd gnd xg30/a_25_102# xg30/a_17_102# xg30/a_57_102#
+ oaic4_x1
C0 c0 tb2 0.012219f
C1 c1 gb0 0.014517f
C2 xc2/a_17_102# gb1 0.003518f
C3 xc3/x0 xc3/a_17_102# 0.003808f
C4 c0 gb3 0.01363f
C5 tb2 gb2 0.362459f
C6 xc3/x0 c2 0.070043f
C7 xc2/a_17_102# tb1 0.014718f
C8 tb2 xg30/y 0.010368f
C9 xc1/a_17_102# gb0 0.001585f
C10 xc3/x0 tb0 0.259885f
C11 c0 xc3/a_25_102# 0.003338f
C12 vdd gb1 0.056941f
C13 gb3 xg30/y 0.008675f
C14 xc3/a_25_102# gb2 0.004029f
C15 c0 gb0 0.016461f
C16 vdd tb1 0.055355f
C17 c2 c3 0.04262f
C18 gb0 gb2 0.00833f
C19 xc3/a_57_102# tb2 0.001909f
C20 c0 xg30/a_57_102# 0.00159f
C21 xc3/x0 xc2/a_17_102# 0.003485f
C22 tb0 c3 0.014353f
C23 gb0 xg30/y 0.06612f
C24 gb1 tb2 0.007926f
C25 tb2 xg30/a_17_102# 0.008211f
C26 c0 xc2/a_41_102# 0.001587f
C27 vdd xc3/x0 0.031847f
C28 gb0 xc3/a_57_102# 0.001593f
C29 tb1 tb2 0.323643f
C30 vdd c4 0.007294f
C31 c0 c1 0.0078f
C32 xg30/a_25_102# tb3 0.008083f
C33 gb1 xc3/a_25_102# 0.003813f
C34 c0 xt30/a_9_102# 0.001587f
C35 tb0 tb3 0.004039f
C36 xt30/y tb3 0.090217f
C37 gb1 gb0 0.113743f
C38 tb0 xc3/a_17_102# 0.00377f
C39 tb1 xc3/a_25_102# 0.016301f
C40 vdd c3 0.049324f
C41 gb0 xg30/a_17_102# 0.003789f
C42 tb2 xt30/a_17_102# 1.75e-19
C43 c0 xc1/a_17_102# 0.001587f
C44 xt30/a_9_102# xg30/y 0.001597f
C45 xc3/x0 tb2 0.004319f
C46 tb0 c2 0.012465f
C47 tb1 gb0 0.114192f
C48 tb1 xg30/a_57_102# 0.008296f
C49 tb0 xg30/a_25_102# 0.003513f
C50 xt30/a_25_102# tb3 1.77e-19
C51 xc4/a xg30/y 0.070288f
C52 c0 gb2 0.008383f
C53 xc3/x0 xc3/a_25_102# 0.003485f
C54 xc2/a_41_102# gb1 6.79e-21
C55 tb2 c3 0.021638f
C56 vdd tb3 0.068391f
C57 c0 xg30/y 0.196351f
C58 gb2 xg30/y 0.013482f
C59 xc2/a_17_102# tb0 0.006879f
C60 xc3/x0 gb0 0.284998f
C61 xc4b/a_2_102# c0 0.009144f
C62 c0 xc3/a_57_102# 0.001587f
C63 vdd c2 0.039402f
C64 xc3/a_57_102# gb2 0.001912f
C65 tb1 xt30/a_9_102# 0.001021f
C66 vdd tb0 0.04664f
C67 gb0 c3 0.017429f
C68 xc4b/a_2_102# xg30/y 0.006168f
C69 vdd xt30/y 0.038732f
C70 tb2 tb3 0.547065f
C71 c0 gb1 0.012371f
C72 xc3/x0 xc2/a_41_102# 0.002082f
C73 tb3 gb3 0.082493f
C74 xc3/a_17_102# tb2 0.019435f
C75 c0 xg30/a_17_102# 0.004153f
C76 gb1 gb2 0.146902f
C77 gb2 xg30/a_17_102# 0.002844f
C78 c0 tb1 0.01636f
C79 xc3/x0 c1 0.124163f
C80 tb1 gb2 0.19936f
C81 gb1 xg30/y 0.009215f
C82 tb2 xg30/a_25_102# 0.018419f
C83 tb0 tb2 0.008358f
C84 gb0 tb3 0.004141f
C85 tb1 xg30/y 0.011095f
C86 xc4/a c4 0.058944f
C87 xc1/a_17_102# xc3/x0 0.002082f
C88 gb0 xc3/a_17_102# 0.003808f
C89 gb1 xc3/a_57_102# 0.001912f
C90 c0 xt30/a_17_102# 0.001587f
C91 c0 xc3/x0 0.363261f
C92 c2 gb0 0.017418f
C93 tb1 xc3/a_57_102# 0.001912f
C94 tb0 xc3/a_25_102# 0.006335f
C95 xc3/x0 gb2 0.00447f
C96 gb0 xg30/a_25_102# 0.003565f
C97 tb2 xt30/a_25_102# 0.007569f
C98 xt30/a_17_102# xg30/y 0.001597f
C99 tb0 gb0 0.702903f
C100 tb0 xg30/a_57_102# 0.001596f
C101 gb1 xg30/a_17_102# 0.001904f
C102 tb1 gb1 0.579818f
C103 c0 c3 0.00987f
C104 vdd tb2 0.064173f
C105 tb1 xg30/a_17_102# 6.73e-19
C106 gb2 c3 0.015089f
C107 vdd gb3 0.007059f
C108 xc3/x0 xc3/a_57_102# 0.002082f
C109 xc2/a_17_102# gb0 0.009763f
C110 c3 xg30/y 0.04239f
C111 c1 c2 0.04239f
C112 xc2/a_41_102# tb0 0.007224f
C113 c1 tb0 0.019797f
C114 xc3/x0 gb1 0.008662f
C115 vdd gb0 0.038692f
C116 c0 tb3 0.00818f
C117 tb0 xt30/a_9_102# 0.005955f
C118 tb1 xt30/a_17_102# 0.00787f
C119 gb2 tb3 0.004039f
C120 c0 xc3/a_17_102# 0.004077f
C121 xc3/x0 tb1 0.00851f
C122 xc3/a_17_102# gb2 0.001899f
C123 xc4/a xt30/y 0.041238f
C124 xc1/a_17_102# tb0 0.003782f
C125 c0 c2 0.009741f
C126 tb3 xg30/y 0.010181f
C127 xc3/a_25_102# tb2 0.004303f
C128 gb1 c3 0.024411f
C129 c0 xg30/a_25_102# 0.003414f
C130 gb2 xg30/a_25_102# 0.001859f
C131 c0 tb0 0.016106f
C132 gb0 tb2 0.008028f
C133 tb0 gb2 0.00851f
C134 tb1 c3 0.014065f
C135 c0 xt30/y 0.073679f
C136 gb0 gb3 0.009541f
C137 vdd c1 0.028883f
C138 tb0 xg30/y 0.007714f
C139 c0 xc2/a_17_102# 0.003338f
C140 xt30/y xg30/y 0.010158f
C141 gb0 xc3/a_25_102# 0.009763f
C142 c0 xt30/a_25_102# 0.001587f
C143 vdd xc4/a 0.026376f
C144 gb1 tb3 0.004039f
C145 xg30/a_17_102# tb3 0.011984f
C146 tb0 xc3/a_57_102# 0.007226f
C147 gb1 xc3/a_17_102# 0.005754f
C148 xc3/x0 c3 0.065958f
C149 xc4b/a_2_102# xt30/y 0.007915f
C150 gb0 xg30/a_57_102# 0.002117f
C151 tb1 tb3 0.004043f
C152 c0 vdd 0.029078f
C153 xt30/a_25_102# xg30/y 0.001597f
C154 gb1 c2 0.012789f
C155 tb1 xc3/a_17_102# 0.010411f
C156 vdd gb2 0.072477f
C157 gb1 xg30/a_25_102# 0.011999f
C158 tb1 c2 0.02006f
C159 tb0 gb1 0.321004f
C160 tb0 xg30/a_17_102# 0.001923f
C161 tb1 xg30/a_25_102# 0.008348f
C162 vdd xg30/y 0.021645f
C163 xc2/a_41_102# gb0 0.001593f
C164 tb1 tb0 0.133177f
C165 xc4b/a_2_102# vdd 4.83e-20
.ends

