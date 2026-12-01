* NGSPICE file created from base8.ext - technology: scmos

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
C0 c y 0.092583f
C1 b gnd 0.001212f
C2 vdd y 0.007863f
C3 a_9_42# gnd 1.7e-19
C4 a_2_102# c 0.001575f
C5 vdd a 0.01936f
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
C0 vdd a 0.019748f
C1 y gnd 0.154642f
C2 vdd y 0.317245f
C3 a y 0.030437f
C4 a gnd 7.27e-19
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
C1 vdd y 0.139827f
C2 y1 x1 0.205847f
C3 a_9_42# gnd 0.639189f
C4 a_9_42# x0 7.27e-19
C5 vdd y1 0.02007f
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
C0 a_17_102# a_41_102# 3.4e-19
C1 x2 y 0.010957f
C2 a_33_36# gnd 0.20619f
C3 vdd x1 0.018762f
C4 y2 y 0.081703f
C5 vdd x0 0.018633f
C6 a_9_36# y 0.247428f
C7 a_17_102# y2 7.27e-19
C8 a_9_36# a_33_36# 0.432999f
C9 y1 y 0.088463f
C10 a_33_36# y 0.371142f
C11 vdd x2 0.019489f
C12 a_9_36# x1 7.27e-19
C13 a_33_36# y1 7.27e-19
C14 a_17_102# y 0.494856f
C15 vdd y2 0.021428f
C16 a_17_102# y1 0.001697f
C17 y x1 0.089267f
C18 x2 gnd 7.27e-19
C19 x0 y 0.100148f
C20 y1 x1 0.205846f
C21 a_33_36# x1 7.27e-19
C22 vdd y 0.148069f
C23 y1 x0 0.217178f
C24 y2 x2 0.194516f
C25 a_9_36# gnd 0.639223f
C26 a_9_36# x2 0.001212f
C27 a_17_102# x1 7.27e-19
C28 vdd y1 0.018374f
C29 a_33_36# x0 7.27e-19
C30 a_9_36# y2 7.27e-19
C31 a_17_102# vdd 1.13355f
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
C0 a_17_102# a_25_102# 1.16844f
C1 x2 gnd 1.61e-19
C2 y x2 0.088864f
C3 x3 gnd 8.88e-19
C4 x3 y 0.010957f
C5 y2 y 0.088663f
C6 vdd x2 0.018762f
C7 a_49_18# gnd 0.20619f
C8 a_49_18# y 0.797325f
C9 vdd x3 0.019489f
C10 a_9_18# x2 7.27e-19
C11 a_25_27# x1 0.001575f
C12 a_9_18# x3 0.002181f
C13 a_25_102# x1 7.27e-19
C14 a_17_102# x2 0.001816f
C15 a_49_18# y1 0.001615f
C16 vdd y2 0.018793f
C17 a_17_102# y2 0.006347f
C18 x1 x2 0.205847f
C19 y1 gnd 8.03e-20
C20 y1 y 0.088463f
C21 a_9_18# gnd 0.721767f
C22 a_49_18# x1 7.27e-19
C23 vdd y 0.20966f
C24 y3 x3 0.194516f
C25 a_25_27# x2 0.006347f
C26 a_49_18# x0 0.001615f
C27 y3 y2 0.205846f
C28 vdd y1 0.018535f
C29 a_9_18# y 0.185775f
C30 a_17_102# y 0.707919f
C31 a_25_27# y2 0.001816f
C32 a_25_27# a_49_18# 0.371142f
C33 a_25_102# y2 7.27e-19
C34 a_17_102# vdd 0.767795f
C35 a_25_102# a_57_102# 5.1e-19
C36 x1 gnd 1.61e-19
C37 x0 gnd 8.03e-20
C38 y x1 0.088463f
C39 y1 x1 0.205846f
C40 x0 y 0.100148f
C41 y1 x0 0.217178f
C42 y3 y 0.080898f
C43 vdd x1 0.018503f
C44 vdd x0 0.018793f
C45 a_25_27# y 0.522348f
C46 a_25_102# y 0.371142f
C47 vdd y3 0.023625f
C48 a_25_102# y1 0.002181f
C49 a_9_18# y3 7.27e-19
C50 a_9_18# a_25_27# 0.704511f
C51 a_25_102# vdd 0.324966f
C52 a_17_102# y3 0.001575f
.ends

.subckt inv_x2 a y vdd gnd
M1000 y a vdd vdd CMOSP w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1001 y a gnd Gnd CMOSN w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.486p ps=3.06u
C0 vdd a 0.019748f
C1 y gnd 0.123714f
C2 vdd y 0.255388f
C3 a y 0.030437f
C4 a gnd 7.27e-19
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
C0 y gnd 0.247428f
C1 c y 0.079485f
C2 b gnd 7.27e-19
C3 vdd y 0.00796f
C4 b c 0.217177f
C5 vdd b 0.018245f
C6 c gnd 7.27e-19
C7 d y 0.038002f
C8 a y 0.01734f
C9 a b 0.217178f
C10 vdd c 0.018245f
C11 d gnd 7.27e-19
C12 c d 0.217178f
C13 b y 0.010957f
C14 a gnd 7.27e-19
C15 vdd d 0.018633f
C16 vdd a 0.01936f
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
C0 a_17_102# a_25_102# 0.797296f
C1 y x2 0.088864f
C2 x3 gnd 7.27e-19
C3 x3 y 0.010957f
C4 y2 y 0.088663f
C5 vdd x2 0.018762f
C6 a_49_30# gnd 0.20619f
C7 a_49_30# y 0.494856f
C8 vdd x3 0.019489f
C9 a_9_30# x2 7.27e-19
C10 a_25_36# x1 0.001575f
C11 a_9_30# x3 0.001697f
C12 a_25_102# x1 7.27e-19
C13 a_17_102# x2 0.001816f
C14 a_49_30# y1 7.27e-19
C15 vdd y2 0.018633f
C16 a_17_102# y2 0.006347f
C17 x1 x2 0.205847f
C18 y1 y 0.088463f
C19 a_9_30# gnd 0.721733f
C20 a_49_30# x1 7.27e-19
C21 vdd y 0.147803f
C22 y3 x3 0.194516f
C23 a_25_36# x2 0.006347f
C24 a_49_30# x0 7.27e-19
C25 y3 y2 0.205846f
C26 vdd y1 0.018374f
C27 a_9_30# y 0.12385f
C28 a_17_102# y 0.584205f
C29 a_25_36# y2 0.001816f
C30 a_25_36# a_49_30# 0.247428f
C31 a_25_102# y2 7.27e-19
C32 a_17_102# vdd 0.520264f
C33 a_25_102# a_57_102# 3.4e-19
C34 y x1 0.088463f
C35 y1 x1 0.205846f
C36 x0 y 0.100148f
C37 y1 x0 0.217178f
C38 y3 y 0.080898f
C39 vdd x1 0.018503f
C40 vdd x0 0.018633f
C41 a_25_36# y 0.460491f
C42 a_25_102# y 0.247428f
C43 vdd y3 0.02201f
C44 a_25_102# y1 0.001697f
C45 a_9_30# y3 7.27e-19
C46 a_9_30# a_25_36# 0.488011f
C47 a_25_102# vdd 0.388518f
C48 a_17_102# y3 0.001575f
.ends

.subckt cla gnd xg30/a_57_102# xt30/a_17_102# xc3/a_25_102# xc4b/a_2_102# xg30/a_25_102#
+ xc1/a_17_102# c2 c4 xc2/a_17_102# xt30/a_25_102# xg30/y c0 xt30/y xt30/a_9_102#
+ xc3/a_17_102# xc2/a_41_102# c1 xg30/a_17_102# c3 gb3 tb3 xc3/a_57_102# gb2 xc4/a
+ gb1 vdd tb2 gb0 tb1 xc3/x0 tb0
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
C0 xc3/a_25_102# tb2 0.004303f
C1 c0 xg30/a_25_102# 0.003414f
C2 gb1 c3 0.024411f
C3 c0 tb0 0.016106f
C4 gb0 tb2 0.008028f
C5 tb1 c3 0.014065f
C6 c0 xt30/y 0.073679f
C7 tb3 gb2 0.004039f
C8 xc4b/a_2_102# xg30/y 0.006168f
C9 xg30/y gb2 0.013482f
C10 xc3/a_17_102# gb2 0.001899f
C11 tb3 gb3 0.082493f
C12 gb3 xg30/y 0.008675f
C13 c0 xc2/a_17_102# 0.003338f
C14 gb0 xc3/a_25_102# 0.009763f
C15 c0 xt30/a_25_102# 0.001587f
C16 vdd tb2 0.064173f
C17 xg30/a_25_102# gb2 0.001859f
C18 gb1 tb3 0.004039f
C19 tb0 gb2 0.00851f
C20 gb1 xg30/y 0.009215f
C21 xg30/a_17_102# tb3 0.011984f
C22 gb1 xc3/a_17_102# 0.005754f
C23 xc3/x0 c3 0.065958f
C24 tb0 xc3/a_57_102# 0.007226f
C25 xc4b/a_2_102# xt30/y 0.007915f
C26 tb1 tb3 0.004043f
C27 gb0 xg30/a_57_102# 0.002117f
C28 tb1 xg30/y 0.011095f
C29 tb1 xc3/a_17_102# 0.010411f
C30 gb1 c2 0.012789f
C31 gb1 xg30/a_25_102# 0.011999f
C32 tb1 c2 0.02006f
C33 tb0 gb1 0.321004f
C34 vdd gb0 0.038692f
C35 tb0 xg30/a_17_102# 0.001923f
C36 tb1 xg30/a_25_102# 0.008348f
C37 xc2/a_41_102# gb0 0.001593f
C38 tb1 tb0 0.133177f
C39 xt30/a_17_102# xg30/y 0.001597f
C40 c0 tb2 0.012219f
C41 c1 gb0 0.014517f
C42 xc3/x0 xc3/a_17_102# 0.003808f
C43 xc2/a_17_102# gb1 0.003518f
C44 xc2/a_17_102# tb1 0.014718f
C45 xc3/x0 c2 0.070043f
C46 c1 vdd 0.028883f
C47 xc1/a_17_102# gb0 0.001585f
C48 c0 xc3/a_25_102# 0.003338f
C49 xc3/x0 tb0 0.259885f
C50 c3 xg30/y 0.04239f
C51 c0 gb0 0.016461f
C52 tb2 gb2 0.362459f
C53 xc3/a_57_102# tb2 0.001909f
C54 c2 c3 0.04262f
C55 c0 xg30/a_57_102# 0.00159f
C56 vdd xc4/a 0.026376f
C57 xc3/x0 xc2/a_17_102# 0.003485f
C58 tb0 c3 0.014353f
C59 c0 vdd 0.029078f
C60 xc3/a_25_102# gb2 0.004029f
C61 gb1 tb2 0.007926f
C62 tb3 xg30/y 0.010181f
C63 tb2 xg30/a_17_102# 0.008211f
C64 c0 xc2/a_41_102# 0.001587f
C65 gb0 gb2 0.00833f
C66 gb0 xc3/a_57_102# 0.001593f
C67 tb1 tb2 0.323643f
C68 c0 c1 0.0078f
C69 gb0 gb3 0.009541f
C70 xg30/a_25_102# tb3 0.008083f
C71 gb1 xc3/a_25_102# 0.003813f
C72 c0 xt30/a_9_102# 0.001587f
C73 tb0 tb3 0.004039f
C74 xc4b/a_2_102# vdd 4.83e-20
C75 tb0 xg30/y 0.007714f
C76 vdd gb2 0.072477f
C77 xt30/y tb3 0.090217f
C78 tb0 xc3/a_17_102# 0.00377f
C79 gb1 gb0 0.113743f
C80 tb1 xc3/a_25_102# 0.016301f
C81 xt30/y xg30/y 0.010158f
C82 gb0 xg30/a_17_102# 0.003789f
C83 tb2 xt30/a_17_102# 1.75e-19
C84 c0 xc1/a_17_102# 0.001587f
C85 vdd gb3 0.007059f
C86 xc3/x0 tb2 0.004319f
C87 tb0 c2 0.012465f
C88 tb1 gb0 0.114192f
C89 tb1 xg30/a_57_102# 0.008296f
C90 tb0 xg30/a_25_102# 0.003513f
C91 xt30/a_25_102# tb3 1.77e-19
C92 vdd gb1 0.056941f
C93 xt30/a_25_102# xg30/y 0.001597f
C94 xc3/x0 xc3/a_25_102# 0.003485f
C95 xc2/a_41_102# gb1 6.79e-21
C96 vdd tb1 0.055355f
C97 tb2 c3 0.021638f
C98 xc2/a_17_102# tb0 0.006879f
C99 xc3/x0 gb0 0.284998f
C100 xc4b/a_2_102# c0 0.009144f
C101 c0 gb2 0.008383f
C102 c0 xc3/a_57_102# 0.001587f
C103 tb1 xt30/a_9_102# 0.001021f
C104 c0 gb3 0.01363f
C105 xc3/x0 vdd 0.031847f
C106 gb0 c3 0.017429f
C107 vdd c4 0.007294f
C108 tb2 tb3 0.547065f
C109 c0 gb1 0.012371f
C110 xc3/x0 xc2/a_41_102# 0.002082f
C111 tb2 xg30/y 0.010368f
C112 xc3/a_17_102# tb2 0.019435f
C113 c0 xg30/a_17_102# 0.004153f
C114 c0 tb1 0.01636f
C115 xc3/x0 c1 0.124163f
C116 xc3/a_57_102# gb2 0.001912f
C117 vdd c3 0.049324f
C118 tb2 xg30/a_25_102# 0.018419f
C119 tb0 tb2 0.008358f
C120 gb0 tb3 0.004141f
C121 xc4/a c4 0.058944f
C122 xc1/a_17_102# xc3/x0 0.002082f
C123 gb1 gb2 0.146902f
C124 gb0 xg30/y 0.06612f
C125 gb1 xc3/a_57_102# 0.001912f
C126 gb0 xc3/a_17_102# 0.003808f
C127 c0 xt30/a_17_102# 0.001587f
C128 xg30/a_17_102# gb2 0.002844f
C129 c0 xc3/x0 0.363261f
C130 tb1 gb2 0.19936f
C131 c2 gb0 0.017418f
C132 tb1 xc3/a_57_102# 0.001912f
C133 tb0 xc3/a_25_102# 0.006335f
C134 gb0 xg30/a_25_102# 0.003565f
C135 vdd tb3 0.068391f
C136 tb2 xt30/a_25_102# 0.007569f
C137 vdd xg30/y 0.021645f
C138 tb0 gb0 0.702903f
C139 gb1 xg30/a_17_102# 0.001904f
C140 tb0 xg30/a_57_102# 0.001596f
C141 vdd c2 0.039402f
C142 c0 c3 0.00987f
C143 tb1 gb1 0.579818f
C144 tb1 xg30/a_17_102# 6.73e-19
C145 xc3/x0 gb2 0.00447f
C146 xc2/a_17_102# gb0 0.009763f
C147 xc3/x0 xc3/a_57_102# 0.002082f
C148 vdd tb0 0.04664f
C149 xt30/a_9_102# xg30/y 0.001597f
C150 vdd xt30/y 0.038732f
C151 c1 c2 0.04239f
C152 xc2/a_41_102# tb0 0.007224f
C153 xc4/a xg30/y 0.070288f
C154 c1 tb0 0.019797f
C155 xc3/x0 gb1 0.008662f
C156 c3 gb2 0.015089f
C157 c0 tb3 0.00818f
C158 tb1 xt30/a_17_102# 0.00787f
C159 tb0 xt30/a_9_102# 0.005955f
C160 c0 xg30/y 0.196351f
C161 xc3/x0 tb1 0.00851f
C162 c0 xc3/a_17_102# 0.004077f
C163 xc4/a xt30/y 0.041238f
C164 xc1/a_17_102# tb0 0.003782f
C165 c0 c2 0.009741f
.ends

.subckt nor2_x3 a b y vdd gnd a_9_102#
M1000 a_9_102# a vdd vdd CMOSP w=6.48u l=0.18u
+  ad=1.7496p pd=7.02u as=2.916p ps=13.860001u
M1001 y a gnd Gnd CMOSN w=1.62u l=0.18u
+  ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1002 y b a_9_102# vdd CMOSP w=6.48u l=0.18u
+  ad=2.916p pd=13.860001u as=1.7496p ps=7.02u
M1003 gnd b y Gnd CMOSN w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.4374p ps=2.16u
C0 y gnd 0.371142f
C1 vdd y 0.00796f
C2 a b 0.217178f
C3 b gnd 7.27e-19
C4 b y 0.037801f
C5 a gnd 7.27e-19
C6 a y 0.01734f
C7 vdd b 0.018793f
C8 vdd a 0.01952f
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
C0 vdd y 0.379174f
C1 b a 0.217178f
C2 a y 0.092382f
C3 b gnd 7.27e-19
C4 b y 0.003594f
C5 vdd a 0.01936f
C6 vdd b 0.01936f
.ends

.subckt inv_x1 a y vdd gnd
M1000 y a vdd vdd CMOSP w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1001 y a gnd Gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.98u as=0.243p ps=1.98u
C0 vdd a 0.019748f
C1 y gnd 0.061857f
C2 vdd y 0.131674f
C3 a gnd 7.27e-19
C4 a y 0.030437f
.ends

.subckt pg gb0 gb1 gb2 gb3 tb1 tb3 p0 p1 p3 pb0 pb1 pb2 p3/a_2_102# p0/a_2_102# t3/a_9_102#
+ t0/a_9_102# b2 a2 p1/a_2_102# t1/a_9_102# b0 tb0 a0 tb2 p2/a_2_102# pb3 gnd vdd
+ b1 t2/a_9_102# a1 p2 b3 a3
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
C0 vdd a3 0.016448f
C1 a3 b3 0.299744f
C2 vdd p3 0.013027f
C3 vdd a1 0.016448f
C4 t3/a_9_102# a3 0.002967f
C5 vdd b2 0.016874f
C6 vdd p1/a_2_102# 4.83e-20
C7 vdd gb0 0.02071f
C8 p0 pb0 0.054789f
C9 vdd tb1 0.022882f
C10 b2 tb2 0.191155f
C11 tb1 p1 0.100182f
C12 a2 b2 0.299744f
C13 b0 p0/a_2_102# 0.011031f
C14 vdd tb0 0.022882f
C15 vdd p2 0.013027f
C16 a0 p0/a_2_102# 0.007147f
C17 b1 gb1 0.021749f
C18 vdd p3/a_2_102# 4.83e-20
C19 vdd pb1 0.013214f
C20 p3/a_2_102# b3 0.011031f
C21 p1 pb1 0.054789f
C22 tb2 p2 0.100182f
C23 t1/a_9_102# b1 0.002402f
C24 vdd b3 0.016874f
C25 vdd p1 0.013027f
C26 a3 tb3 0.00629f
C27 tb3 p3 0.100182f
C28 tb0 p0 0.095832f
C29 t3/a_9_102# b3 0.002402f
C30 vdd tb2 0.022882f
C31 b2 gb2 0.021749f
C32 a3 gb3 0.049227f
C33 b2 p2/a_2_102# 0.011031f
C34 vdd a2 0.016448f
C35 p2 pb2 0.054789f
C36 a0 b0 0.299744f
C37 gb1 a1 0.049227f
C38 vdd p0 0.013027f
C39 a2 tb2 0.00629f
C40 tb0 p0/a_2_102# 0.007791f
C41 t2/a_9_102# b2 0.002402f
C42 b1 a1 0.299744f
C43 p3 pb3 0.054789f
C44 vdd pb2 0.013214f
C45 t1/a_9_102# a1 0.002967f
C46 b1 p1/a_2_102# 0.011031f
C47 t0/a_9_102# b0 0.002402f
C48 p3/a_2_102# tb3 0.007791f
C49 t0/a_9_102# a0 0.002967f
C50 b1 tb1 0.191155f
C51 vdd p0/a_2_102# 4.83e-20
C52 vdd gb2 0.02071f
C53 vdd tb3 0.022882f
C54 b0 gb0 0.021749f
C55 vdd p2/a_2_102# 4.83e-20
C56 b3 tb3 0.191155f
C57 a0 gb0 0.049227f
C58 vdd gb3 0.02071f
C59 b3 gb3 0.021749f
C60 tb2 p2/a_2_102# 0.007791f
C61 a2 gb2 0.049227f
C62 vdd gb1 0.02071f
C63 a2 p2/a_2_102# 0.007147f
C64 b0 tb0 0.191155f
C65 a0 tb0 0.00629f
C66 vdd b1 0.016874f
C67 p1/a_2_102# a1 0.007147f
C68 vdd pb3 0.013035f
C69 tb1 a1 0.00629f
C70 t2/a_9_102# a2 0.002967f
C71 tb1 p1/a_2_102# 0.007791f
C72 vdd b0 0.016874f
C73 vdd a0 0.016448f
C74 p3/a_2_102# a3 0.007147f
C75 vdd pb0 0.013214f
.ends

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
C0 d gnd 7.27e-19
C1 c y 0.082878f
C2 a y 0.003594f
C3 b gnd 7.27e-19
C4 a c 0.217177f
C5 vdd y 0.007936f
C6 vdd c 0.018245f
C7 vdd a 0.018971f
C8 a_2_102# y 0.556713f
C9 a_2_102# c 0.002302f
C10 a_2_102# a 0.007236f
C11 a_2_102# vdd 1.49035f
C12 d y 0.097766f
C13 c d 0.217178f
C14 vdd d 0.018633f
C15 b a 0.217178f
C16 vdd b 0.01936f
C17 a_2_102# d 7.27e-19
C18 a_2_102# b 0.006509f
.ends

.subckt sum p0 p1 p2 p3 pb1 s0 s1 s2 s3 s1/a_2_102# pb3 c1 c3 s2/a_2_102# s0/d pb0
+ s2/d pb2 s1/d vdd s3/a_2_102# s3/d c0 gnd s0/a_2_102# c2
Xs0 p0 c0 pb0 s0/d s0 vdd gnd s0/a_2_102# aoi22_x1
Xs1 p1 c1 pb1 s1/d s1 vdd gnd s1/a_2_102# aoi22_x1
Xs2 p2 c2 pb2 s2/d s2 vdd gnd s2/a_2_102# aoi22_x1
Xs3 p3 c3 pb3 s3/d s3 vdd gnd s3/a_2_102# aoi22_x1
Xcb0 c0 s0/d vdd gnd inv_x2
Xcb1 c1 s1/d vdd gnd inv_x2
Xcb2 c2 s2/d vdd gnd inv_x2
Xcb3 c3 s3/d vdd gnd inv_x2
C0 c0 s0/d 0.093995f
C1 vdd c1 0.007812f
C2 s1/d s1/a_2_102# 0.009329f
C3 p2 s2 9.58e-21
C4 s2/a_2_102# c2 0.007147f
C5 s1/a_2_102# c1 0.007147f
C6 vdd s2/a_2_102# 4.83e-20
C7 s2/a_2_102# s2/d 0.009329f
C8 pb3 s3/a_2_102# 0.001655f
C9 c3 s3/a_2_102# 0.007147f
C10 vdd s1 0.018789f
C11 s3 s3/a_2_102# 0.001367f
C12 p3 s3/a_2_102# 0.011209f
C13 pb3 s3/d 0.073676f
C14 s2 s2/a_2_102# 0.001367f
C15 pb3 vdd 0.001046f
C16 s1/a_2_102# s1 0.001367f
C17 pb0 s0 0.004481f
C18 c3 s3/d 0.093995f
C19 s3/d s3 0.061028f
C20 p3 s3/d 0.013782f
C21 p0 s0 9.58e-21
C22 c3 vdd 0.007812f
C23 vdd s3 0.018448f
C24 p0 pb0 0.063711f
C25 s1/d c1 0.093995f
C26 p3 vdd 0.002835f
C27 vdd pb1 0.001046f
C28 p2 s2/a_2_102# 0.011209f
C29 pb2 vdd 0.001046f
C30 vdd p1 0.002835f
C31 pb2 s2/d 0.073676f
C32 s1/a_2_102# pb1 0.001655f
C33 s1/a_2_102# p1 0.011209f
C34 s0/a_2_102# s0 0.001367f
C35 s0 vdd 0.018789f
C36 s1/d s1 0.061028f
C37 pb2 s2 0.004481f
C38 s0/a_2_102# pb0 0.001655f
C39 pb0 vdd 0.001046f
C40 s0/a_2_102# p0 0.011209f
C41 p0 vdd 0.002835f
C42 s3/d s3/a_2_102# 0.009329f
C43 pb2 p2 0.063711f
C44 s0/d s0 0.061028f
C45 vdd s3/a_2_102# 4.83e-20
C46 pb0 s0/d 0.073676f
C47 s1/d pb1 0.073676f
C48 p0 s0/d 0.013782f
C49 s1/d p1 0.013782f
C50 c1 p1 0.063714f
C51 vdd s3/d 0.017792f
C52 vdd c2 0.007812f
C53 s0/a_2_102# vdd 4.83e-20
C54 s2/d c2 0.093995f
C55 vdd s2/d 0.017792f
C56 c0 p0 0.063714f
C57 pb2 s2/a_2_102# 0.001655f
C58 s1/a_2_102# vdd 4.83e-20
C59 pb1 s1 0.004481f
C60 s0/a_2_102# s0/d 0.009329f
C61 s0/d vdd 0.017792f
C62 pb3 s3 0.004481f
C63 p1 s1 9.58e-21
C64 vdd s2 0.018789f
C65 p3 pb3 0.063711f
C66 s2 s2/d 0.061028f
C67 s0/a_2_102# c0 0.007147f
C68 p3 c3 0.063714f
C69 c0 vdd 0.007812f
C70 p3 s3 9.58e-21
C71 p2 c2 0.063714f
C72 p2 vdd 0.002835f
C73 p2 s2/d 0.013782f
C74 p1 pb1 0.063711f
C75 s1/d vdd 0.017792f
.ends

.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 pb3 pb2 p3 vdd p2 gnd
Xrcla gnd rcla/xg30/a_57_102# rcla/xt30/a_17_102# rcla/xc3/a_25_102# rcla/xc4b/a_2_102#
+ rcla/xg30/a_25_102# rcla/xc1/a_17_102# c2 c4 rcla/xc2/a_17_102# rcla/xt30/a_25_102#
+ rcla/xg30/y c0 rcla/xt30/y rcla/xt30/a_9_102# rcla/xc3/a_17_102# rcla/xc2/a_41_102#
+ c1 rcla/xg30/a_17_102# c3 gb3 tb3 rcla/xc3/a_57_102# gb2 rcla/xc4/a gb1 vdd tb2
+ gb0 tb1 rcla/xc3/x0 tb0 cla
Xrpg gb0 gb1 gb2 gb3 tb1 tb3 p0 p1 p3 pb0 pb1 pb2 rpg/p3/a_2_102# rpg/p0/a_2_102#
+ rpg/t3/a_9_102# rpg/t0/a_9_102# b2 a2 rpg/p1/a_2_102# rpg/t1/a_9_102# b0 tb0 a0
+ tb2 rpg/p2/a_2_102# pb3 gnd vdd b1 rpg/t2/a_9_102# a1 p2 b3 a3 pg
Xrsum p0 p1 p2 p3 pb1 s0 s1 s2 s3 rsum/s1/a_2_102# pb3 c1 c3 rsum/s2/a_2_102# rsum/s0/d
+ pb0 rsum/s2/d pb2 rsum/s1/d vdd rsum/s3/a_2_102# rsum/s3/d c0 gnd rsum/s0/a_2_102#
+ c2 sum
C0 c0 tb0 0.002488f
C1 p2 b3 0.021679f
C2 rcla/xg30/a_25_102# c2 0.001625f
C3 pb3 rsum/s3/d 0.028102f
C4 s0 gnd 0.011901f
C5 gb3 pb0 0.004484f
C6 gb2 a2 1.47e-19
C7 tb1 tb2 0.00455f
C8 gb0 tb3 -1.01e-19
C9 p1 c1 0.011872f
C10 c0 rcla/xt30/y 0.001926f
C11 rcla/xc2/a_17_102# c1 0.00164f
C12 tb2 c3 0.028061f
C13 tb2 pb1 0.004484f
C14 rcla/xc4b/a_2_102# c1 0.001448f
C15 rsum/s1/d p1 0.02385f
C16 p2 c2 0.027739f
C17 gb2 c1 0.001112f
C18 rsum/s3/a_2_102# rsum/s3/d -4.74e-20
C19 p1 rsum/s1/a_2_102# 0.002391f
C20 b3 tb3 0.001944f
C21 tb0 rpg/p0/a_2_102# 2.08e-19
C22 p2 pb2 0.0379f
C23 c4 vdd 4.67e-19
C24 gb3 c1 0.004484f
C25 p0 p1 0.108328f
C26 vdd p3 0.015793f
C27 gb3 rcla/xg30/y 0.002142f
C28 c0 rcla/xc2/a_17_102# 0.001639f
C29 rcla/xc4b/a_2_102# c0 0.001927f
C30 rcla/xt30/a_25_102# c1 0.00121f
C31 c0 gb2 0.001024f
C32 gb2 p0 0.020237f
C33 b3 rpg/t3/a_9_102# 2.21e-19
C34 c2 tb3 0.001366f
C35 rcla/xg30/a_17_102# gb3 0.003808f
C36 p0 a1 0.012198f
C37 tb2 p1 0.004632f
C38 c0 gb3 0.076526f
C39 rsum/s3/d p3 0.02544f
C40 gb3 p0 0.004425f
C41 pb2 tb3 0.004542f
C42 b2 rpg/t2/a_9_102# 2.21e-19
C43 gb0 tb1 -5.07e-20
C44 c0 rcla/xt30/a_25_102# 8.45e-19
C45 rcla/xc3/x0 c1 4.02e-19
C46 tb0 b0 0.002914f
C47 tb2 gb2 0.010281f
C48 rcla/xc4/a c2 9.17e-21
C49 gb0 c3 2.6e-19
C50 p2 rsum/s2/d 0.02544f
C51 a1 gnd 0.006834f
C52 gb0 tb0 0.029084f
C53 rcla/xc3/a_57_102# tb1 1.23e-20
C54 rcla/xt30/a_9_102# c3 0.001428f
C55 tb2 gb3 0.023643f
C56 rcla/xt30/a_17_102# c2 0.00121f
C57 rsum/s0/a_2_102# rsum/s0/d -3.8e-20
C58 a3 p1 1.08e-19
C59 vdd rsum/s3/d -3.99e-20
C60 c2 rsum/s2/a_2_102# 4.33e-21
C61 c0 rcla/xc3/x0 0.028984f
C62 vdd rsum/s0/d -4.01e-20
C63 b2 vdd 0.001095f
C64 a2 rpg/t2/a_9_102# 2.05e-21
C65 gb1 tb1 0.01048f
C66 tb1 c2 0.022244f
C67 pb3 s3 0.002211f
C68 pb0 rsum/s0/a_2_102# 0.007417f
C69 pb2 rsum/s2/a_2_102# 0.007417f
C70 gb1 c3 0.00921f
C71 s2 c3 0.001526f
C72 c2 c3 0.245933f
C73 gb3 a3 1.47e-19
C74 c2 pb1 0.004614f
C75 pb0 vdd 0.090191f
C76 gb1 tb0 0.007885f
C77 c4 c1 4.84e-19
C78 tb0 c2 0.030394f
C79 gb0 gb2 -1.01e-19
C80 pb2 c3 0.004718f
C81 a2 vdd 6.57e-21
C82 rcla/xt30/y c2 0.004637f
C83 rsum/s0/a_2_102# c1 0.002268f
C84 rpg/t2/a_9_102# p0 0.001453f
C85 b3 p1 1.11e-19
C86 vdd s1 0.008557f
C87 c0 c4 8.75e-19
C88 p2 tb3 0.051779f
C89 gb0 gb3 0.069615f
C90 rsum/s2/d rsum/s2/a_2_102# -4.74e-20
C91 pb0 rsum/s0/d 0.028102f
C92 vdd c1 0.040937f
C93 tb1 b1 0.001679f
C94 rsum/s1/d vdd -3.93e-20
C95 rpg/t1/a_9_102# p0 0.001453f
C96 c2 p1 0.004675f
C97 p2 rpg/t3/a_9_102# 0.001476f
C98 rcla/xc2/a_41_102# c1 8.13e-19
C99 c0 rsum/s0/a_2_102# 2.17e-21
C100 gb1 gb2 0.004445f
C101 rcla/xc3/a_25_102# pb0 3.72e-20
C102 p0 rsum/s0/a_2_102# 0.001809f
C103 a2 b2 0.173807f
C104 gb3 b3 0.030357f
C105 gb2 c2 0.001107f
C106 rcla/xg30/a_57_102# c1 7.32e-19
C107 c4 gnd 0.001955f
C108 gb1 a1 2.14e-20
C109 c0 vdd 0.029112f
C110 pb2 p1 0.102632f
C111 vdd p0 0.08182f
C112 gb0 rcla/xc3/x0 0.002674f
C113 c1 rsum/s0/d 7.08e-19
C114 gb1 gb3 0.015779f
C115 gb3 c2 0.004484f
C116 tb1 rcla/xg30/a_25_102# -9.35e-21
C117 rcla/xc2/a_41_102# c0 7.51e-19
C118 p2 rsum/s2/a_2_102# 0.002197f
C119 tb0 a0 0.003321f
C120 rcla/xt30/a_25_102# c2 0.00121f
C121 rpg/t3/a_9_102# tb3 0.001476f
C122 vdd s3 0.004363f
C123 c0 rcla/xg30/a_57_102# 0.001209f
C124 rcla/xg30/a_25_102# c3 0.001741f
C125 rcla/xg30/a_25_102# pb1 0.003322f
C126 rcla/xc3/a_25_102# c1 0.001691f
C127 tb2 vdd 0.016837f
C128 pb0 c1 0.004867f
C129 vdd gnd 0.00309f
C130 gb3 pb2 0.121664f
C131 c0 rsum/s0/d 0.010989f
C132 p0 rsum/s0/d 0.038417f
C133 b2 p0 2.66e-19
C134 p2 c3 0.004718f
C135 rcla/xc3/x0 c2 6.74e-19
C136 s3 rsum/s3/d -2.81e-20
C137 rcla/xc3/a_25_102# c0 0.001639f
C138 rcla/xc1/a_17_102# c1 4.12e-19
C139 pb3 pb2 0.051748f
C140 pb0 p0 0.0379f
C141 b1 a1 0.173667f
C142 vdd a3 6.57e-21
C143 tb2 b2 0.001678f
C144 rsum/s1/d s1 -2.81e-20
C145 b2 gnd 0.003541f
C146 rcla/xg30/y c1 0.002042f
C147 rsum/s1/d c1 0.010085f
C148 tb3 c3 0.013724f
C149 vdd b0 0.001101f
C150 b1 rpg/p1/a_2_102# -9.66e-21
C151 a2 p0 2.66e-19
C152 pb1 tb3 0.019588f
C153 c0 rcla/xc1/a_17_102# 7.51e-19
C154 rcla/xg30/a_17_102# c1 0.001445f
C155 tb2 pb0 0.004601f
C156 rcla/xg30/a_25_102# gb2 0.001098f
C157 rsum/s1/a_2_102# c1 4.33e-21
C158 c0 c1 0.267705f
C159 rsum/s1/d rsum/s1/a_2_102# -5.21e-20
C160 gb0 vdd 0.017632f
C161 c0 rcla/xg30/y 0.020513f
C162 p0 c1 0.011408f
C163 rpg/t0/a_9_102# b0 2.19e-19
C164 tb2 a2 0.003322f
C165 rcla/xg30/a_25_102# gb3 0.003346f
C166 a2 gnd 0.006858f
C167 c0 rcla/xg30/a_17_102# 0.00173f
C168 gb0 rpg/t0/a_9_102# 0.002033f
C169 gb1 rpg/t1/a_9_102# 7.85e-20
C170 s1 gnd 0.011901f
C171 b3 vdd 0.001095f
C172 rcla/xt30/a_17_102# c3 0.001197f
C173 tb2 c1 0.001892f
C174 p2 gb3 0.004562f
C175 c0 p0 0.001704f
C176 rsum/s2/a_2_102# c3 0.001632f
C177 pb2 p3 0.04968f
C178 b3 rpg/p3/a_2_102# -1.87e-20
C179 tb3 p1 0.004647f
C180 c2 rsum/s0/a_2_102# 0.001592f
C181 gb1 vdd 0.026997f
C182 vdd s2 0.008557f
C183 gb2 tb3 0.004634f
C184 c2 vdd 0.061542f
C185 tb1 c3 0.01122f
C186 rpg/t3/a_9_102# p1 6.93e-20
C187 pb3 p2 0.00926f
C188 tb0 tb1 0.008919f
C189 c0 tb2 0.0016f
C190 c0 gnd 0.001612f
C191 tb2 p0 0.009556f
C192 rcla/xc2/a_41_102# c2 2.45e-21
C193 pb1 c3 0.004601f
C194 gb3 tb3 0.01055f
C195 pb2 vdd 0.04996f
C196 tb0 c3 2.6e-19
C197 rcla/xg30/a_57_102# c2 8.26e-19
C198 rsum/s3/d s2 1.19e-19
C199 c2 rsum/s0/d 4.58e-21
C200 s3 gnd 3.12e-20
C201 b1 rpg/t1/a_9_102# 2.21e-19
C202 rcla/xt30/y c3 7.43e-19
C203 rcla/xc3/a_25_102# gb1 0.00568f
C204 gb0 c1 0.077181f
C205 gb1 pb0 0.015582f
C206 rcla/xc3/a_25_102# c2 0.001707f
C207 gb0 rcla/xg30/y -3.83e-20
C208 b1 vdd 0.001091f
C209 pb0 c2 0.004493f
C210 rcla/xt30/a_9_102# c1 0.001199f
C211 tb1 gb2 0.007605f
C212 rcla/xt30/a_9_102# rcla/xg30/y -9.26e-22
C213 p1 c3 0.004601f
C214 pb1 p1 0.038134f
C215 b2 rpg/p2/a_2_102# -1.87e-20
C216 vdd rsum/s2/d -3.99e-20
C217 gb0 rcla/xg30/a_17_102# -7.61e-20
C218 tb1 a1 0.003693f
C219 rcla/xc3/a_57_102# c1 8.05e-19
C220 a3 gnd 0.006858f
C221 gb2 c3 0.005029f
C222 pb0 pb2 0.06555f
C223 a0 vdd 6.57e-21
C224 gb2 pb1 0.159185f
C225 tb0 rcla/xc2/a_17_102# 1.09e-19
C226 gb0 c0 0.007387f
C227 p2 p3 0.00926f
C228 tb1 gb3 0.005191f
C229 c2 s1 0.001658f
C230 c0 rcla/xt30/a_9_102# 0.002658f
C231 tb1 rpg/p1/a_2_102# 5.96e-19
C232 gb1 c1 0.001157f
C233 pb3 rsum/s2/a_2_102# 2.43e-20
C234 gb3 c3 0.004601f
C235 b0 gnd 0.003541f
C236 c2 c1 0.266225f
C237 gb3 pb1 0.092745f
C238 a0 rpg/t0/a_9_102# 2.05e-21
C239 rcla/xg30/y c2 0.0017f
C240 rcla/xc3/a_57_102# c0 7.51e-19
C241 rcla/xc3/a_17_102# c1 0.001775f
C242 rcla/xt30/a_25_102# c3 0.001201f
C243 tb0 gb3 0.004425f
C244 rsum/s1/d c2 6.42e-21
C245 rpg/t2/a_9_102# tb3 8.59e-21
C246 gb0 tb2 -1.01e-19
C247 rcla/xg30/a_17_102# c2 8.88e-19
C248 p2 vdd 0.048172f
C249 c2 rsum/s1/a_2_102# 0.001616f
C250 tb1 rcla/xc3/x0 9.45e-21
C251 gb1 c0 0.001067f
C252 gb1 p0 0.004738f
C253 c0 c2 0.002364f
C254 gb2 p1 0.004562f
C255 c2 p0 0.004493f
C256 c0 rcla/xc3/a_17_102# 0.001806f
C257 b3 gnd 0.003541f
C258 tb0 rcla/xc3/x0 -4.19e-22
C259 rcla/xc4/a c4 0.01489f
C260 rsum/s3/a_2_102# c3 4.33e-21
C261 gb3 p1 0.004308f
C262 pb2 p0 0.008909f
C263 vdd tb3 0.038529f
C264 gb1 tb2 0.004801f
C265 rcla/xg30/a_25_102# pb0 5.72e-21
C266 tb2 c2 0.001899f
C267 gnd s2 0.011901f
C268 tb3 rpg/p3/a_2_102# 7.76e-19
C269 rsum/s2/d s1 1.19e-19
C270 gb3 gb2 0.004997f
C271 gb0 b0 0.045504f
C272 b3 a3 0.173807f
C273 tb2 rpg/p2/a_2_102# 7.76e-19
C274 b1 p0 0.021792f
C275 b2 tb3 1.2e-20
C276 rcla/xg30/a_25_102# c1 0.001614f
C277 p3 c3 0.041023f
C278 pb0 tb3 0.004625f
C279 s0 vdd 0.008557f
C280 tb1 vdd 0.015963f
C281 rsum/s0/a_2_102# c3 0.001612f
C282 b1 gnd 0.003541f
C283 pb1 rsum/s0/a_2_102# 0.002421f
C284 c0 rcla/xg30/a_25_102# 0.001673f
C285 gb1 gb0 -1.52e-19
C286 gb0 c2 3.55e-19
C287 vdd c3 0.077301f
C288 pb1 vdd 0.068843f
C289 tb0 vdd 0.020143f
C290 rcla/xt30/a_9_102# c2 0.001143f
C291 a0 gnd 0.006858f
C292 rpg/t2/a_9_102# p1 4.62e-20
C293 p2 p0 0.01104f
C294 rcla/xc3/a_57_102# c2 8.24e-19
C295 tb3 c1 0.001369f
C296 s0 rsum/s0/d -2.81e-20
C297 tb2 rcla/xg30/a_25_102# -4.68e-21
C298 rcla/xg30/a_57_102# c3 0.001189f
C299 pb3 rsum/s3/a_2_102# 0.007436f
C300 rsum/s3/d c3 0.00943f
C301 gb1 c2 0.008712f
C302 pb0 s0 0.002211f
C303 rcla/xc3/a_25_102# tb1 -9.35e-21
C304 gb1 rcla/xc3/a_17_102# 4.45e-20
C305 rcla/xc4/a c1 0.004626f
C306 tb1 pb0 0.004718f
C307 rcla/xc3/a_17_102# c2 0.001767f
C308 c0 tb3 0.001026f
C309 tb3 p0 0.004601f
C310 vdd p1 0.077181f
C311 pb0 c3 0.004723f
C312 pb2 s2 0.002211f
C313 pb0 pb1 0.162779f
C314 a0 b0 0.173808f
C315 gb2 vdd 0.027154f
C316 rcla/xc3/a_25_102# tb0 -1.4e-20
C317 rcla/xt30/a_17_102# c1 0.00121f
C318 vdd a1 -4.43e-23
C319 c0 rcla/xc4/a 0.002868f
C320 p2 a3 0.012195f
C321 pb3 p3 0.151278f
C322 tb2 tb3 0.03355f
C323 gb0 a0 4.42e-19
C324 s0 c1 0.007977f
C325 gb3 vdd 0.050349f
C326 tb1 c1 0.002435f
C327 tb1 rcla/xg30/y -3.38e-20
C328 rsum/s1/d s0 1.19e-19
C329 b2 p1 0.021518f
C330 pb1 s1 0.002211f
C331 gb0 rcla/xg30/a_25_102# -5.14e-20
C332 c0 rcla/xt30/a_17_102# 8.56e-19
C333 c1 c3 0.002279f
C334 gb1 b1 0.018222f
C335 rcla/xg30/y c3 9.95e-19
C336 rsum/s3/a_2_102# p3 0.002197f
C337 gb2 b2 0.030357f
C338 tb0 c1 0.046959f
C339 rcla/xg30/a_57_102# gb3 -2.58e-36
C340 rsum/s1/d pb1 0.028102f
C341 pb3 vdd 0.036644f
C342 rsum/s2/d s2 -2.81e-20
C343 a3 tb3 0.003588f
C344 c2 rsum/s2/d 0.009438f
C345 c0 tb1 0.004374f
C346 rcla/xg30/a_17_102# c3 8.88e-19
C347 tb1 p0 0.009673f
C348 rsum/s1/a_2_102# c3 0.001612f
C349 pb1 rsum/s1/a_2_102# 0.010253f
C350 gb2 pb0 0.004542f
C351 c0 c3 0.00345f
C352 rcla/xt30/y c1 0.002766f
C353 p0 c3 0.004601f
C354 pb1 p0 0.009026f
C355 rpg/t3/a_9_102# a3 2.05e-21
C356 a2 p1 0.012033f
C357 pb2 rsum/s2/d 0.028102f
.ends

.subckt base8_pex a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 s0 s1 s2 s3 s4
+ s5 s6 s7 cout0 cout1 vdd gnd
XCLA0 a0 a1 a2 a3 b0 b1 b2 b3 cin0 s0 s1 s2 s3 cout0 CLA0/pb3 CLA0/pb2 CLA0/p3 vdd
+ CLA0/p2 gnd cla4
XCLA1 a4 a5 a6 a7 b4 b5 b6 b7 cout0 s4 s5 s6 s7 cout1 CLA1/pb3 CLA1/pb2 CLA1/p3 vdd
+ CLA1/p2 gnd cla4
C0 vdd CLA0/p3 0.002448f
C1 CLA0/p2 vdd 0.001805f
C2 vdd gnd 0.289912f
C3 b1 a1 0.001581f
C4 CLA0/pb2 vdd 0.018084f
C5 CLA0/pb3 vdd 0.002631f
C6 s3 gnd 0.001795f
C7 cout0 gnd 0.001826f
.ends

