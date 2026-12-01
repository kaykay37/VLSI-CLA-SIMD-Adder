* NGSPICE file created from simd8.ext - technology: scmos

.subckt inv_x3 a y vdd gnd
M1000 y a vdd vdd CMOSP w=3.24u l=0.18u
+  ad=1.458p pd=7.38u as=1.458p ps=7.38u
M1001 y a gnd Gnd CMOSN w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.729p ps=4.14u
C0 a y 0.030437f
C1 a gnd 7.27e-19
C2 vdd a 0.019748f
C3 y gnd 0.185571f
C4 vdd y 0.379102f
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

.subckt nand2_x1p5 a b y vdd gnd a_9_36#
M1000 y b vdd vdd CMOSP w=1.62u l=0.18u
+  ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1001 a_9_36# b gnd Gnd CMOSN w=1.62u l=0.18u
+  ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1002 vdd a y vdd CMOSP w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.4374p ps=2.16u
M1003 y a a_9_36# Gnd CMOSN w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.4374p ps=2.16u
C0 b y 0.003594f
C1 vdd b 0.01936f
C2 b gnd 7.27e-19
C3 a y 0.092382f
C4 vdd a 0.01936f
C5 b a 0.217178f
C6 vdd y 0.379174f
.ends

.subckt cgate co0 mode ci1 gnd vdd gn/y
Xgi gn/y ci1 vdd gnd inv_x3
Xgm mode gn/b vdd gnd inv_x1
Xgn co0 gn/b gn/y vdd gnd gn/a_9_36# nand2_x1p5
C0 co0 gnd 4.02e-19
C1 gn/b co0 0.034941f
C2 vdd gn/y 0.028719f
C3 mode gn/b 0.05543f
C4 gn/b gn/y 0.006853f
C5 gn/a_9_36# co0 0.002359f
C6 vdd gn/b 0.019353f
C7 co0 gn/y 0.032188f
C8 ci1 gn/y 0.059401f
C9 mode vdd 0.00536f
C10 ci1 vdd 0.009871f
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
C0 c gnd 7.27e-19
C1 a y 0.079284f
C2 b c 0.205846f
C3 vdd b 0.018971f
C4 a_9_42# gnd 1.7e-19
C5 a_2_102# b 0.006509f
C6 y gnd 0.061857f
C7 b y 0.008978f
C8 a b 0.217178f
C9 vdd c 0.018633f
C10 a_2_102# c 0.001575f
C11 a_2_102# vdd 0.573076f
C12 b gnd 0.001212f
C13 c y 0.092583f
C14 vdd y 0.007863f
C15 vdd a 0.01936f
C16 a_2_102# y 0.309285f
C17 a_2_102# a 0.006509f
.ends

.subckt inv_x2p5 a y vdd gnd
M1000 y a vdd vdd CMOSP w=2.7u l=0.18u
+  ad=1.215p pd=6.3u as=1.215p ps=6.3u
M1001 y a gnd Gnd CMOSN w=1.35u l=0.18u
+  ad=0.6075p pd=3.6u as=0.6075p ps=3.6u
C0 a y 0.030437f
C1 vdd y 0.317245f
C2 vdd a 0.019748f
C3 y gnd 0.154642f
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
C0 x1 gnd 7.27e-19
C1 y1 y 0.080898f
C2 a_9_42# gnd 0.639189f
C3 vdd x0 0.018633f
C4 a_9_42# x0 7.27e-19
C5 x0 y 0.099946f
C6 y1 x0 0.217177f
C7 vdd x1 0.019489f
C8 a_9_42# x1 7.27e-19
C9 a_17_102# vdd 3.4e-19
C10 x1 y 0.010957f
C11 y1 x1 0.205847f
C12 vdd y 0.139827f
C13 a_9_42# y 0.247428f
C14 vdd y1 0.02007f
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
C0 a_33_36# y1 7.27e-19
C1 vdd y2 0.021428f
C2 y x2 0.010957f
C3 y y1 0.088463f
C4 x1 a_9_36# 7.27e-19
C5 y a_33_36# 0.371142f
C6 a_17_102# vdd 1.13355f
C7 a_17_102# x1 7.27e-19
C8 vdd x2 0.019489f
C9 a_9_36# gnd 0.639223f
C10 y1 x0 0.217178f
C11 a_33_36# x0 7.27e-19
C12 vdd y1 0.018374f
C13 x1 y1 0.205846f
C14 a_9_36# y2 7.27e-19
C15 x1 a_33_36# 7.27e-19
C16 y x0 0.100148f
C17 y vdd 0.148069f
C18 a_17_102# y2 7.27e-19
C19 y x1 0.089267f
C20 a_17_102# a_41_102# 3.4e-19
C21 gnd x2 7.27e-19
C22 y2 x2 0.194516f
C23 a_33_36# gnd 0.20619f
C24 a_9_36# x2 0.001212f
C25 vdd x0 0.018633f
C26 a_9_36# a_33_36# 0.432999f
C27 x1 vdd 0.018762f
C28 y y2 0.081703f
C29 a_17_102# y1 0.001697f
C30 y a_9_36# 0.247428f
C31 a_17_102# y 0.494856f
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
C0 y3 x3 0.194516f
C1 x1 gnd 1.61e-19
C2 vdd y2 0.018793f
C3 a_49_18# gnd 0.20619f
C4 a_25_27# x1 0.001575f
C5 a_25_27# a_49_18# 0.371142f
C6 y x3 0.010957f
C7 x0 a_49_18# 0.001615f
C8 y x1 0.088463f
C9 a_17_102# y3 0.001575f
C10 y1 vdd 0.018535f
C11 x2 vdd 0.018762f
C12 y a_49_18# 0.797325f
C13 x2 a_9_18# 7.27e-19
C14 y a_25_102# 0.371142f
C15 y a_17_102# 0.707919f
C16 y3 y2 0.205846f
C17 a_25_27# y2 0.001816f
C18 a_49_18# x1 7.27e-19
C19 a_9_18# gnd 0.721767f
C20 vdd y3 0.023625f
C21 a_9_18# y3 7.27e-19
C22 a_9_18# a_25_27# 0.704511f
C23 x0 vdd 0.018793f
C24 a_25_102# x1 7.27e-19
C25 y1 gnd 8.03e-20
C26 y y2 0.088663f
C27 x2 gnd 1.61e-19
C28 a_25_102# a_57_102# 5.1e-19
C29 y vdd 0.20966f
C30 x2 a_25_27# 0.006347f
C31 y1 x0 0.217178f
C32 y a_9_18# 0.185775f
C33 a_17_102# a_25_102# 1.16844f
C34 y y1 0.088463f
C35 x2 y 0.088864f
C36 vdd x3 0.019489f
C37 a_9_18# x3 0.002181f
C38 vdd x1 0.018503f
C39 a_25_102# y2 7.27e-19
C40 x0 gnd 8.03e-20
C41 a_17_102# y2 0.006347f
C42 y1 x1 0.205846f
C43 a_25_102# vdd 0.324966f
C44 y1 a_49_18# 0.001615f
C45 x2 x1 0.205847f
C46 y y3 0.080898f
C47 a_17_102# vdd 0.767795f
C48 y a_25_27# 0.522348f
C49 y x0 0.100148f
C50 y1 a_25_102# 0.002181f
C51 x2 a_17_102# 0.001816f
C52 gnd x3 8.88e-19
.ends

.subckt inv_x2 a y vdd gnd
M1000 y a vdd vdd CMOSP w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1001 y a gnd Gnd CMOSN w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.486p ps=3.06u
C0 a y 0.030437f
C1 vdd y 0.255388f
C2 vdd a 0.019748f
C3 y gnd 0.123714f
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
C0 c y 0.079485f
C1 vdd y 0.00796f
C2 a b 0.217178f
C3 gnd y 0.247428f
C4 vdd c 0.018245f
C5 gnd c 7.27e-19
C6 d y 0.038002f
C7 a y 0.01734f
C8 c d 0.217178f
C9 vdd d 0.018633f
C10 vdd a 0.01936f
C11 gnd d 7.27e-19
C12 gnd a 7.27e-19
C13 b y 0.010957f
C14 b c 0.217177f
C15 vdd b 0.018245f
C16 gnd b 7.27e-19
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
C0 y3 x3 0.194516f
C1 vdd y2 0.018633f
C2 a_49_30# gnd 0.20619f
C3 a_25_36# x1 0.001575f
C4 a_25_36# a_49_30# 0.247428f
C5 y x3 0.010957f
C6 x0 a_49_30# 7.27e-19
C7 y x1 0.088463f
C8 a_17_102# y3 0.001575f
C9 y1 vdd 0.018374f
C10 x2 vdd 0.018762f
C11 y a_49_30# 0.494856f
C12 x2 a_9_30# 7.27e-19
C13 y a_25_102# 0.247428f
C14 y a_17_102# 0.584205f
C15 y3 y2 0.205846f
C16 a_25_36# y2 0.001816f
C17 a_49_30# x1 7.27e-19
C18 a_9_30# gnd 0.721733f
C19 vdd y3 0.02201f
C20 a_9_30# y3 7.27e-19
C21 a_9_30# a_25_36# 0.488011f
C22 x0 vdd 0.018633f
C23 a_25_102# x1 7.27e-19
C24 y y2 0.088663f
C25 a_25_102# a_57_102# 3.4e-19
C26 y vdd 0.147803f
C27 x2 a_25_36# 0.006347f
C28 y1 x0 0.217178f
C29 y a_9_30# 0.12385f
C30 a_17_102# a_25_102# 0.797296f
C31 y y1 0.088463f
C32 x2 y 0.088864f
C33 vdd x3 0.019489f
C34 a_9_30# x3 0.001697f
C35 vdd x1 0.018503f
C36 a_25_102# y2 7.27e-19
C37 a_17_102# y2 0.006347f
C38 y1 x1 0.205846f
C39 a_25_102# vdd 0.388518f
C40 y1 a_49_30# 7.27e-19
C41 x2 x1 0.205847f
C42 y y3 0.080898f
C43 a_17_102# vdd 0.520264f
C44 y a_25_36# 0.460491f
C45 y x0 0.100148f
C46 y1 a_25_102# 0.001697f
C47 x2 a_17_102# 0.001816f
C48 gnd x3 7.27e-19
.ends

.subckt cla gnd xg30/a_57_102# xt30/a_17_102# xc3/a_25_102# xc4b/a_2_102# xg30/a_25_102#
+ xc1/a_17_102# c2 c4 xc2/a_17_102# xt30/a_25_102# xg30/y c0 xt30/y xt30/a_9_102#
+ xc2/a_41_102# xc3/a_17_102# c1 xg30/a_17_102# c3 gb3 tb3 xc3/a_57_102# gb2 xc4/a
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
C0 xc3/a_57_102# gb2 0.001912f
C1 c1 vdd 0.028883f
C2 xc3/x0 tb0 0.259885f
C3 xc3/a_57_102# tb2 0.001909f
C4 c2 c3 0.04262f
C5 vdd xc4/a 0.026376f
C6 gb0 xc3/a_57_102# 0.001593f
C7 xc1/a_17_102# tb0 0.003782f
C8 c0 vdd 0.029078f
C9 xg30/y gb2 0.013482f
C10 tb0 c3 0.014353f
C11 gb1 xc3/a_25_102# 0.003813f
C12 tb2 xg30/y 0.010368f
C13 gb0 xg30/y 0.06612f
C14 gb1 gb2 0.146902f
C15 c0 xc2/a_41_102# 0.001587f
C16 xc3/x0 xc2/a_17_102# 0.003485f
C17 gb3 xg30/y 0.008675f
C18 gb1 tb2 0.007926f
C19 c0 xg30/a_57_102# 0.00159f
C20 tb0 xc3/a_17_102# 0.00377f
C21 tb1 xc3/a_25_102# 0.016301f
C22 gb1 gb0 0.113743f
C23 tb1 gb2 0.19936f
C24 tb1 tb2 0.323643f
C25 tb0 c2 0.012465f
C26 tb1 gb0 0.114192f
C27 vdd xg30/y 0.021645f
C28 vdd gb1 0.056941f
C29 tb0 tb3 0.004039f
C30 xg30/a_17_102# gb2 0.002844f
C31 xc2/a_41_102# gb1 6.79e-21
C32 vdd tb1 0.055355f
C33 tb2 xg30/a_17_102# 0.008211f
C34 gb0 xg30/a_17_102# 0.003789f
C35 c0 xt30/a_9_102# 0.001587f
C36 xc2/a_17_102# tb0 0.006879f
C37 tb0 xg30/a_25_102# 0.003513f
C38 tb1 xg30/a_57_102# 0.008296f
C39 c0 c1 0.0078f
C40 xg30/a_25_102# tb3 0.008083f
C41 xt30/y tb3 0.090217f
C42 tb2 xt30/a_17_102# 1.75e-19
C43 xt30/a_9_102# xg30/y 0.001597f
C44 xc3/x0 xc3/a_25_102# 0.003485f
C45 c0 xc3/a_57_102# 0.001587f
C46 xc3/x0 gb2 0.00447f
C47 xc4/a xg30/y 0.070288f
C48 xt30/a_25_102# tb3 1.77e-19
C49 xc3/x0 tb2 0.004319f
C50 xc3/x0 gb0 0.284998f
C51 c0 xg30/y 0.196351f
C52 tb1 xt30/a_9_102# 0.001021f
C53 c3 gb2 0.015089f
C54 c0 gb1 0.012371f
C55 xc1/a_17_102# gb0 0.001585f
C56 tb2 c3 0.021638f
C57 gb0 c3 0.017429f
C58 vdd c4 0.007294f
C59 xc3/a_17_102# gb2 0.001899f
C60 c0 tb1 0.01636f
C61 xc3/x0 vdd 0.031847f
C62 xc3/a_17_102# tb2 0.019435f
C63 gb1 xc3/a_57_102# 0.001912f
C64 gb0 xc3/a_17_102# 0.003808f
C65 xc3/x0 xc2/a_41_102# 0.002082f
C66 vdd c3 0.049324f
C67 c2 gb0 0.017418f
C68 tb1 xc3/a_57_102# 0.001912f
C69 tb0 xc3/a_25_102# 0.006335f
C70 tb0 gb2 0.00851f
C71 gb1 xg30/y 0.009215f
C72 tb3 gb2 0.004039f
C73 tb0 tb2 0.008358f
C74 c0 xg30/a_17_102# 0.004153f
C75 tb0 gb0 0.702903f
C76 tb2 tb3 0.547065f
C77 gb0 tb3 0.004141f
C78 tb1 xg30/y 0.011095f
C79 tb3 gb3 0.082493f
C80 xc4b/a_2_102# xt30/y 0.007915f
C81 vdd c2 0.039402f
C82 tb1 gb1 0.579818f
C83 xg30/a_25_102# gb2 0.001859f
C84 xc2/a_17_102# gb0 0.009763f
C85 vdd tb0 0.04664f
C86 tb2 xg30/a_25_102# 0.018419f
C87 gb0 xg30/a_25_102# 0.003565f
C88 vdd tb3 0.068391f
C89 c0 xt30/a_17_102# 0.001587f
C90 xc2/a_41_102# tb0 0.007224f
C91 xc4/a c4 0.058944f
C92 tb0 xg30/a_57_102# 0.001596f
C93 gb1 xg30/a_17_102# 0.001904f
C94 xc3/x0 c1 0.124163f
C95 tb1 xg30/a_17_102# 6.73e-19
C96 c0 xc3/x0 0.363261f
C97 tb2 xt30/a_25_102# 0.007569f
C98 vdd xt30/y 0.038732f
C99 xc1/a_17_102# c0 0.001587f
C100 xt30/a_17_102# xg30/y 0.001597f
C101 c0 c3 0.00987f
C102 xc3/x0 xc3/a_57_102# 0.002082f
C103 c1 c2 0.04239f
C104 c0 xc3/a_17_102# 0.004077f
C105 tb1 xt30/a_17_102# 0.00787f
C106 tb0 xt30/a_9_102# 0.005955f
C107 c1 tb0 0.019797f
C108 xc3/x0 gb1 0.008662f
C109 c0 c2 0.009741f
C110 c3 xg30/y 0.04239f
C111 xc3/a_25_102# gb2 0.004029f
C112 c0 tb0 0.016106f
C113 xc3/x0 tb1 0.00851f
C114 c0 tb3 0.00818f
C115 xc3/a_25_102# tb2 0.004303f
C116 gb1 c3 0.024411f
C117 gb0 xc3/a_25_102# 0.009763f
C118 tb2 gb2 0.362459f
C119 gb0 gb2 0.00833f
C120 xc4b/a_2_102# vdd 4.83e-20
C121 gb0 tb2 0.008028f
C122 tb1 c3 0.014065f
C123 gb1 xc3/a_17_102# 0.005754f
C124 tb0 xc3/a_57_102# 0.007226f
C125 gb0 gb3 0.009541f
C126 c0 xc2/a_17_102# 0.003338f
C127 c0 xg30/a_25_102# 0.003414f
C128 gb1 c2 0.012789f
C129 tb1 xc3/a_17_102# 0.010411f
C130 xc4/a xt30/y 0.041238f
C131 vdd gb2 0.072477f
C132 tb0 xg30/y 0.007714f
C133 tb3 xg30/y 0.010181f
C134 vdd tb2 0.064173f
C135 c0 xt30/y 0.073679f
C136 tb1 c2 0.02006f
C137 tb0 gb1 0.321004f
C138 vdd gb0 0.038692f
C139 gb1 tb3 0.004039f
C140 vdd gb3 0.007059f
C141 xc2/a_41_102# gb0 0.001593f
C142 tb1 tb0 0.133177f
C143 gb0 xg30/a_57_102# 0.002117f
C144 tb1 tb3 0.004043f
C145 c0 xt30/a_25_102# 0.001587f
C146 xc2/a_17_102# gb1 0.003518f
C147 gb1 xg30/a_25_102# 0.011999f
C148 xt30/y xg30/y 0.010158f
C149 xc2/a_17_102# tb1 0.014718f
C150 tb1 xg30/a_25_102# 0.008348f
C151 tb0 xg30/a_17_102# 0.001923f
C152 xg30/a_17_102# tb3 0.011984f
C153 xc1/a_17_102# xc3/x0 0.002082f
C154 xc4b/a_2_102# c0 0.009144f
C155 xt30/a_25_102# xg30/y 0.001597f
C156 xc3/x0 c3 0.065958f
C157 c1 gb0 0.014517f
C158 c0 xc3/a_25_102# 0.003338f
C159 xc3/x0 xc3/a_17_102# 0.003808f
C160 c0 gb2 0.008383f
C161 c0 tb2 0.012219f
C162 c0 gb0 0.016461f
C163 xc3/x0 c2 0.070043f
C164 c0 gb3 0.01363f
C165 xc4b/a_2_102# xg30/y 0.006168f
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
C0 gnd y 0.371142f
C1 b y 0.037801f
C2 b vdd 0.018793f
C3 vdd y 0.00796f
C4 a gnd 7.27e-19
C5 b a 0.217178f
C6 a y 0.01734f
C7 a vdd 0.01952f
C8 b gnd 7.27e-19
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
Xg0 a0 b0 gb0 vdd gnd g0/a_9_36# nand2_x1p5
Xg1 a1 b1 gb1 vdd gnd g1/a_9_36# nand2_x1p5
Xg3 a3 b3 gb3 vdd gnd g3/a_9_36# nand2_x1p5
Xg2 a2 b2 gb2 vdd gnd g2/a_9_36# nand2_x1p5
Xpb0 p0 pb0 vdd gnd inv_x1
Xpb1 p1 pb1 vdd gnd inv_x1
Xpb2 p2 pb2 vdd gnd inv_x1
Xpb3 p3 pb3 vdd gnd inv_x1
C0 t3/a_9_102# b3 0.002402f
C1 b3 gb3 0.021749f
C2 t1/a_9_102# b1 0.002402f
C3 vdd tb1 0.022882f
C4 a2 gb2 0.049227f
C5 vdd p0/a_2_102# 4.83e-20
C6 a2 tb2 0.00629f
C7 b0 gb0 0.021749f
C8 b1 a1 0.299744f
C9 t2/a_9_102# b2 0.002402f
C10 vdd pb2 0.013214f
C11 b0 tb0 0.191155f
C12 b1 tb1 0.191155f
C13 p1/a_2_102# a1 0.007147f
C14 b0 vdd 0.016874f
C15 vdd b3 0.016874f
C16 vdd gb2 0.02071f
C17 b3 p3/a_2_102# 0.011031f
C18 b0 t0/a_9_102# 0.002402f
C19 t1/a_9_102# a1 0.002967f
C20 b3 tb3 0.191155f
C21 p1/a_2_102# tb1 0.007791f
C22 vdd tb2 0.022882f
C23 vdd gb3 0.02071f
C24 vdd a2 0.016448f
C25 vdd gb1 0.02071f
C26 p3 pb3 0.054789f
C27 b2 p2/a_2_102# 0.011031f
C28 a0 p0/a_2_102# 0.007147f
C29 vdd gb0 0.02071f
C30 p2 pb2 0.054789f
C31 vdd pb3 0.013035f
C32 vdd tb0 0.022882f
C33 tb1 a1 0.00629f
C34 vdd p1 0.013027f
C35 vdd p3 0.013027f
C36 t2/a_9_102# a2 0.002967f
C37 tb3 p3 0.100182f
C38 vdd p3/a_2_102# 4.83e-20
C39 b1 gb1 0.021749f
C40 vdd pb0 0.013214f
C41 vdd tb3 0.022882f
C42 tb3 p3/a_2_102# 0.007791f
C43 b0 a0 0.299744f
C44 tb2 p2 0.100182f
C45 a3 b3 0.299744f
C46 t3/a_9_102# a3 0.002967f
C47 b2 gb2 0.021749f
C48 a3 gb3 0.049227f
C49 vdd b1 0.016874f
C50 tb2 p2/a_2_102# 0.007791f
C51 a2 p2/a_2_102# 0.007147f
C52 b2 tb2 0.191155f
C53 b0 p0/a_2_102# 0.011031f
C54 a0 gb0 0.049227f
C55 a2 b2 0.299744f
C56 a1 gb1 0.049227f
C57 p1 pb1 0.054789f
C58 a0 tb0 0.00629f
C59 vdd p1/a_2_102# 4.83e-20
C60 vdd p2 0.013027f
C61 p0 tb0 0.095832f
C62 vdd pb1 0.013214f
C63 a0 vdd 0.016448f
C64 t0/a_9_102# a0 0.002967f
C65 p0 vdd 0.013027f
C66 vdd a3 0.016448f
C67 p0 pb0 0.054789f
C68 a3 p3/a_2_102# 0.007147f
C69 vdd p2/a_2_102# 4.83e-20
C70 vdd a1 0.016448f
C71 a3 tb3 0.00629f
C72 tb0 p0/a_2_102# 0.007791f
C73 p1 tb1 0.100182f
C74 p1/a_2_102# b1 0.011031f
C75 vdd b2 0.016874f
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
C0 a y 0.003594f
C1 a c 0.217177f
C2 a_2_102# d 7.27e-19
C3 vdd b 0.01936f
C4 d y 0.097766f
C5 c d 0.217178f
C6 b gnd 7.27e-19
C7 vdd a_2_102# 1.49035f
C8 vdd y 0.007936f
C9 vdd c 0.018245f
C10 a_2_102# b 0.006509f
C11 vdd a 0.018971f
C12 a_2_102# y 0.556713f
C13 a_2_102# c 0.002302f
C14 vdd d 0.018633f
C15 a b 0.217178f
C16 d gnd 7.27e-19
C17 c y 0.082878f
C18 a_2_102# a 0.007236f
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
C0 s3/a_2_102# vdd 4.83e-20
C1 p0 s0 9.58e-21
C2 c2 vdd 0.007812f
C3 s1/a_2_102# p1 0.011209f
C4 s2/d p2 0.013782f
C5 p0 pb0 0.063711f
C6 s0/a_2_102# s0/d 0.009329f
C7 s2/d s2 0.061028f
C8 s0 vdd 0.018789f
C9 pb0 vdd 0.001046f
C10 pb1 p1 0.063711f
C11 p3 s3 9.58e-21
C12 pb3 vdd 0.001046f
C13 c3 p3 0.063714f
C14 p3 s3/d 0.013782f
C15 s0/d s0 0.061028f
C16 pb0 s0/d 0.073676f
C17 s2/a_2_102# c2 0.007147f
C18 s2 p2 9.58e-21
C19 s3 s3/a_2_102# 0.001367f
C20 p0 vdd 0.002835f
C21 c3 s3/a_2_102# 0.007147f
C22 s1 s1/d 0.061028f
C23 vdd s1/d 0.017792f
C24 c1 p1 0.063714f
C25 s3/a_2_102# s3/d 0.009329f
C26 s1 vdd 0.018789f
C27 s2/d c2 0.093995f
C28 s1/a_2_102# s1/d 0.009329f
C29 p0 s0/d 0.013782f
C30 s1 s1/a_2_102# 0.001367f
C31 s3 pb3 0.004481f
C32 s1/a_2_102# vdd 4.83e-20
C33 pb1 s1/d 0.073676f
C34 s0/d vdd 0.017792f
C35 pb3 s3/d 0.073676f
C36 s1 pb1 0.004481f
C37 p2 c2 0.063714f
C38 pb1 vdd 0.001046f
C39 s0/a_2_102# c0 0.007147f
C40 pb2 vdd 0.001046f
C41 pb1 s1/a_2_102# 0.001655f
C42 s2/a_2_102# vdd 4.83e-20
C43 s3 vdd 0.018448f
C44 c3 vdd 0.007812f
C45 p3 s3/a_2_102# 0.011209f
C46 s2/d vdd 0.017792f
C47 c1 s1/d 0.093995f
C48 vdd s3/d 0.017792f
C49 vdd c1 0.007812f
C50 s2/a_2_102# pb2 0.001655f
C51 s1/a_2_102# c1 0.007147f
C52 s0/a_2_102# s0 0.001367f
C53 p3 pb3 0.063711f
C54 s0/a_2_102# pb0 0.001655f
C55 p2 vdd 0.002835f
C56 p0 c0 0.063714f
C57 s2/d pb2 0.073676f
C58 s2 vdd 0.018789f
C59 s2/d s2/a_2_102# 0.009329f
C60 pb3 s3/a_2_102# 0.001655f
C61 c0 vdd 0.007812f
C62 s3 s3/d 0.061028f
C63 pb0 s0 0.004481f
C64 c3 s3/d 0.093995f
C65 s0/a_2_102# p0 0.011209f
C66 p3 vdd 0.002835f
C67 pb2 p2 0.063711f
C68 p1 s1/d 0.013782f
C69 c0 s0/d 0.093995f
C70 s0/a_2_102# vdd 4.83e-20
C71 s2/a_2_102# p2 0.011209f
C72 pb2 s2 0.004481f
C73 s1 p1 9.58e-21
C74 vdd p1 0.002835f
C75 s2/a_2_102# s2 0.001367f
.ends

.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 pb3 pb2 p3 vdd p2 gnd
Xrcla gnd rcla/xg30/a_57_102# rcla/xt30/a_17_102# rcla/xc3/a_25_102# rcla/xc4b/a_2_102#
+ rcla/xg30/a_25_102# rcla/xc1/a_17_102# c2 c4 rcla/xc2/a_17_102# rcla/xt30/a_25_102#
+ rcla/xg30/y c0 rcla/xt30/y rcla/xt30/a_9_102# rcla/xc2/a_41_102# rcla/xc3/a_17_102#
+ c1 rcla/xg30/a_17_102# c3 gb3 tb3 rcla/xc3/a_57_102# gb2 rcla/xc4/a gb1 vdd tb2
+ gb0 tb1 rcla/xc3/x0 tb0 cla
Xrpg gb0 gb1 gb2 gb3 tb1 tb3 p0 p1 p3 pb0 pb1 pb2 rpg/p3/a_2_102# rpg/p0/a_2_102#
+ rpg/t3/a_9_102# rpg/t0/a_9_102# b2 a2 rpg/p1/a_2_102# rpg/t1/a_9_102# b0 tb0 a0
+ tb2 rpg/p2/a_2_102# pb3 gnd vdd b1 rpg/t2/a_9_102# a1 p2 b3 a3 pg
Xrsum p0 p1 p2 p3 pb1 s0 s1 s2 s3 rsum/s1/a_2_102# pb3 c1 c3 rsum/s2/a_2_102# rsum/s0/d
+ pb0 rsum/s2/d pb2 rsum/s1/d vdd rsum/s3/a_2_102# rsum/s3/d c0 gnd rsum/s0/a_2_102#
+ c2 sum
C0 b3 rpg/p3/a_2_102# -1.87e-20
C1 tb1 c1 0.002435f
C2 c0 rsum/s0/a_2_102# 2.17e-21
C3 pb1 c3 0.004601f
C4 s0 rsum/s0/d -2.81e-20
C5 c2 pb0 0.004493f
C6 tb1 p0 0.009673f
C7 gb2 c1 0.001112f
C8 tb3 c3 0.013724f
C9 vdd pb2 0.04996f
C10 rcla/xc3/x0 gb0 0.002674f
C11 gb2 p0 0.020237f
C12 pb3 rsum/s3/a_2_102# 0.007436f
C13 tb2 c1 0.001892f
C14 c0 rcla/xc1/a_17_102# 7.51e-19
C15 rcla/xc2/a_17_102# c1 0.00164f
C16 c0 c3 0.00345f
C17 tb1 c2 0.022244f
C18 s0 c1 0.007977f
C19 tb2 p0 0.009556f
C20 tb1 rcla/xg30/y -3.38e-20
C21 gb3 c1 0.004484f
C22 gb2 c2 0.001107f
C23 tb3 pb1 0.019588f
C24 vdd rsum/s0/d -4.01e-20
C25 p1 rsum/s1/a_2_102# 0.002391f
C26 gb3 p0 0.004425f
C27 vdd a1 -4.43e-23
C28 b2 rpg/t2/a_9_102# 2.21e-19
C29 tb2 c2 0.001899f
C30 gb0 a0 4.42e-19
C31 c0 tb3 0.001026f
C32 gb3 c2 0.004484f
C33 vdd c1 0.040937f
C34 gb3 rcla/xg30/y 0.002142f
C35 vdd p0 0.08182f
C36 a3 p2 0.012195f
C37 tb0 tb1 0.008919f
C38 b3 p1 1.11e-19
C39 vdd p3 0.015793f
C40 rsum/s2/d pb2 0.028102f
C41 vdd c2 0.061542f
C42 rpg/t0/a_9_102# a0 2.05e-21
C43 b2 gb2 0.030357f
C44 a3 b3 0.173807f
C45 p2 pb3 0.00926f
C46 tb0 rcla/xc2/a_17_102# 1.09e-19
C47 rcla/xc3/a_57_102# c0 7.51e-19
C48 rpg/t2/a_9_102# p1 4.62e-20
C49 tb2 b2 0.001678f
C50 tb0 gb3 0.004425f
C51 rcla/xg30/a_57_102# c1 7.32e-19
C52 rcla/xg30/a_25_102# c3 0.001741f
C53 vdd b0 0.001101f
C54 rcla/xc2/a_41_102# c0 7.51e-19
C55 gb0 c1 0.077181f
C56 rsum/s3/a_2_102# c3 4.33e-21
C57 tb0 vdd 0.020143f
C58 rcla/xg30/a_57_102# c2 8.26e-19
C59 rcla/xg30/a_25_102# pb1 0.003322f
C60 rcla/xt30/y c3 7.43e-19
C61 c1 rsum/s1/d 0.010085f
C62 b2 vdd 0.001095f
C63 gb2 p1 0.004562f
C64 gb0 c2 3.55e-19
C65 rsum/s2/d c2 0.009438f
C66 gb0 rcla/xg30/y -3.83e-20
C67 c0 rcla/xg30/a_25_102# 0.001673f
C68 vdd s1 0.008557f
C69 c2 rsum/s1/d 6.42e-21
C70 rcla/xg30/a_17_102# gb3 0.003808f
C71 tb2 p1 0.004632f
C72 rsum/s2/a_2_102# p2 0.002197f
C73 tb1 b1 0.001679f
C74 gb3 p1 0.004308f
C75 rcla/xc3/x0 c1 4.02e-19
C76 rsum/s1/a_2_102# c3 0.001612f
C77 gb0 b0 0.045504f
C78 c0 rcla/xt30/y 0.001926f
C79 rcla/xt30/a_25_102# c3 0.001201f
C80 vdd s2 0.008557f
C81 b3 gnd 0.003541f
C82 a2 p0 2.66e-19
C83 a3 gb3 1.47e-19
C84 gb0 tb0 0.029084f
C85 gb1 pb0 0.015582f
C86 p0 rpg/t1/a_9_102# 0.001453f
C87 rcla/xc3/a_25_102# c1 0.001691f
C88 rcla/xc3/x0 c2 6.74e-19
C89 vdd p1 0.077181f
C90 p2 c3 0.004718f
C91 rsum/s1/a_2_102# pb1 0.010253f
C92 rcla/xt30/a_9_102# c1 0.001199f
C93 rpg/t0/a_9_102# b0 2.19e-19
C94 a3 vdd 6.57e-21
C95 gb1 tb1 0.01048f
C96 vdd b1 0.001091f
C97 rcla/xc3/a_25_102# c2 0.001707f
C98 rsum/s2/d s1 1.19e-19
C99 p3 rsum/s3/d 0.02544f
C100 gb1 gb2 0.004445f
C101 c0 rcla/xt30/a_25_102# 8.45e-19
C102 tb3 p2 0.051779f
C103 rcla/xt30/a_9_102# c2 0.001143f
C104 rcla/xc4/a c1 0.004626f
C105 vdd pb3 0.036644f
C106 s1 rsum/s1/d -2.81e-20
C107 pb0 rsum/s0/a_2_102# 0.007417f
C108 rcla/xt30/a_9_102# rcla/xg30/y -9.26e-22
C109 p0 pb2 0.008909f
C110 gb1 tb2 0.004801f
C111 rcla/xc3/x0 tb0 -4.19e-22
C112 tb3 b3 0.001944f
C113 rsum/s2/d s2 -2.81e-20
C114 p3 pb2 0.04968f
C115 tb1 rpg/p1/a_2_102# 5.96e-19
C116 gb1 gb3 0.015779f
C117 gb0 rcla/xg30/a_17_102# -7.61e-20
C118 rcla/xc4/a c2 9.17e-21
C119 c3 pb0 0.004723f
C120 c1 rsum/s0/d 7.08e-19
C121 a2 b2 0.173807f
C122 p0 rsum/s0/d 0.038417f
C123 vdd s3 0.004363f
C124 rcla/xc3/a_25_102# tb0 -1.4e-20
C125 b0 a0 0.173808f
C126 p0 a1 0.012198f
C127 tb3 rpg/t2/a_9_102# 8.59e-21
C128 p1 rsum/s1/d 0.02385f
C129 gnd s0 0.011901f
C130 gb1 vdd 0.026997f
C131 tb1 c3 0.01122f
C132 pb1 pb0 0.162779f
C133 c2 rsum/s0/d 4.58e-21
C134 c4 vdd 4.67e-19
C135 tb0 a0 0.003321f
C136 tb3 pb0 0.004625f
C137 gb2 c3 0.005029f
C138 p0 c1 0.011408f
C139 rcla/xc4b/a_2_102# c0 0.001927f
C140 tb2 c3 0.028061f
C141 rpg/t3/a_9_102# p1 6.93e-20
C142 vdd gnd 0.00309f
C143 c2 c1 0.266225f
C144 gb3 c3 0.004601f
C145 gb2 pb1 0.159185f
C146 rcla/xg30/y c1 0.002042f
C147 p0 c2 0.004493f
C148 a3 rpg/t3/a_9_102# 2.05e-21
C149 tb3 gb2 0.004634f
C150 a2 p1 0.012033f
C151 tb2 pb1 0.004484f
C152 c0 tb1 0.004374f
C153 s2 rsum/s3/d 1.19e-19
C154 tb2 tb3 0.03355f
C155 c0 gb2 0.001024f
C156 gb3 pb1 0.092745f
C157 rcla/xg30/y c2 0.0017f
C158 vdd c3 0.077301f
C159 gb1 gb0 -1.52e-19
C160 gb3 tb3 0.01055f
C161 c0 tb2 0.0016f
C162 c0 rcla/xc2/a_17_102# 0.001639f
C163 rcla/xc3/a_57_102# tb1 1.23e-20
C164 rpg/t1/a_9_102# b1 2.21e-19
C165 tb0 c1 0.046959f
C166 s2 pb2 0.002211f
C167 c0 gb3 0.076526f
C168 vdd pb1 0.068843f
C169 b2 p0 2.66e-19
C170 vdd tb3 0.038529f
C171 rsum/s2/a_2_102# rsum/s2/d -4.74e-20
C172 p1 pb2 0.102632f
C173 tb0 c2 0.030394f
C174 pb3 rsum/s3/d 0.028102f
C175 c0 vdd 0.029112f
C176 rcla/xg30/a_25_102# pb0 5.72e-21
C177 rcla/xg30/a_57_102# c3 0.001189f
C178 gb0 c3 2.6e-19
C179 pb3 pb2 0.051748f
C180 s1 c2 0.001658f
C181 gb1 rpg/t1/a_9_102# 7.85e-20
C182 tb0 b0 0.002914f
C183 tb1 rcla/xg30/a_25_102# -9.35e-21
C184 rcla/xg30/a_17_102# c1 0.001445f
C185 gb1 rcla/xc3/a_25_102# 0.00568f
C186 rsum/s3/d s3 -2.81e-20
C187 rcla/xg30/a_25_102# gb2 0.001098f
C188 p1 c1 0.011872f
C189 p0 p1 0.108328f
C190 a2 gnd 0.006858f
C191 a1 b1 0.173667f
C192 tb2 rcla/xg30/a_25_102# -4.68e-21
C193 c0 rcla/xg30/a_57_102# 0.001209f
C194 gb0 tb3 -1.01e-19
C195 b3 p2 0.021679f
C196 rcla/xg30/a_17_102# c2 8.88e-19
C197 pb1 rsum/s1/d 0.028102f
C198 tb2 rpg/p2/a_2_102# 7.76e-19
C199 rcla/xg30/a_25_102# gb3 0.003346f
C200 p1 c2 0.004675f
C201 gb0 c0 0.007387f
C202 p0 b1 0.021792f
C203 rcla/xc4/a c4 0.01489f
C204 a0 gnd 0.006858f
C205 p3 pb3 0.151278f
C206 tb3 rpg/t3/a_9_102# 0.001476f
C207 rcla/xc3/a_17_102# c1 0.001775f
C208 rsum/s2/a_2_102# pb2 0.007417f
C209 gb1 a1 2.14e-20
C210 rcla/xt30/a_17_102# c1 0.00121f
C211 rcla/xt30/a_9_102# c3 0.001428f
C212 c3 rsum/s3/d 0.00943f
C213 rcla/xc3/x0 c0 0.028984f
C214 rcla/xc3/a_17_102# c2 0.001767f
C215 gb1 c1 0.001157f
C216 b2 p1 0.021518f
C217 gb1 p0 0.004738f
C218 rcla/xt30/a_17_102# c2 0.00121f
C219 c4 c1 4.84e-19
C220 a1 gnd 0.006834f
C221 c3 pb2 0.004718f
C222 rsum/s0/d rsum/s0/a_2_102# -3.8e-20
C223 rcla/xc3/a_25_102# c0 0.001639f
C224 gb1 c2 0.008712f
C225 gb0 rcla/xg30/a_25_102# -5.14e-20
C226 c0 rcla/xt30/a_9_102# 0.002658f
C227 gb3 p2 0.004562f
C228 c1 rsum/s0/a_2_102# 0.002268f
C229 tb3 pb2 0.004542f
C230 p0 rsum/s0/a_2_102# 0.001809f
C231 gb3 b3 0.030357f
C232 rsum/s2/a_2_102# c2 4.33e-21
C233 c0 rcla/xc4/a 0.002868f
C234 vdd p2 0.048172f
C235 tb1 pb0 0.004718f
C236 rcla/xc1/a_17_102# c1 4.12e-19
C237 c1 c3 0.002279f
C238 c2 rsum/s0/a_2_102# 0.001592f
C239 p0 c3 0.004601f
C240 gb2 pb0 0.004542f
C241 gb1 tb0 0.007885f
C242 vdd b3 0.001095f
C243 a3 p1 1.08e-19
C244 p3 c3 0.041023f
C245 tb2 pb0 0.004601f
C246 b0 gnd 0.003541f
C247 c0 rsum/s0/d 0.010989f
C248 c2 c3 0.245933f
C249 s0 pb0 0.002211f
C250 tb1 gb2 0.007605f
C251 gb3 pb0 0.004484f
C252 p0 pb1 0.009026f
C253 rcla/xg30/y c3 9.95e-19
C254 tb3 c1 0.001369f
C255 tb3 p0 0.004601f
C256 tb1 tb2 0.00455f
C257 b2 gnd 0.003541f
C258 c0 c1 0.267705f
C259 rsum/s1/a_2_102# rsum/s1/d -5.21e-20
C260 c2 pb1 0.004614f
C261 tb2 gb2 0.010281f
C262 tb1 gb3 0.005191f
C263 c0 p0 0.001704f
C264 tb3 c2 0.001366f
C265 vdd pb0 0.090191f
C266 gb3 gb2 0.004997f
C267 p2 rsum/s2/d 0.02544f
C268 gnd s1 0.011901f
C269 rcla/xc3/a_57_102# c1 8.05e-19
C270 tb0 c3 2.6e-19
C271 c0 c2 0.002364f
C272 tb2 gb3 0.023643f
C273 rsum/s3/a_2_102# rsum/s3/d -4.74e-20
C274 tb1 vdd 0.015963f
C275 c0 rcla/xg30/y 0.020513f
C276 vdd gb2 0.027154f
C277 gnd s2 0.011901f
C278 tb3 rpg/p3/a_2_102# 7.76e-19
C279 rcla/xc2/a_41_102# c1 8.13e-19
C280 rcla/xc3/a_57_102# c2 8.24e-19
C281 pb3 s3 0.002211f
C282 tb2 vdd 0.016837f
C283 gb1 b1 0.018222f
C284 rpg/t3/a_9_102# p2 0.001476f
C285 vdd s0 0.008557f
C286 b2 tb3 1.2e-20
C287 vdd gb3 0.050349f
C288 tb0 c0 0.002488f
C289 a3 gnd 0.006858f
C290 b3 rpg/t3/a_9_102# 2.21e-19
C291 rcla/xc2/a_41_102# c2 2.45e-21
C292 s1 pb1 0.002211f
C293 s2 c3 0.001526f
C294 rcla/xg30/a_25_102# c1 0.001614f
C295 rcla/xg30/a_17_102# c3 8.88e-19
C296 b1 gnd 0.003541f
C297 gb1 rcla/xc3/a_17_102# 4.45e-20
C298 rpg/p1/a_2_102# b1 -9.66e-21
C299 rsum/s2/a_2_102# pb3 2.43e-20
C300 p1 c3 0.004601f
C301 gb0 tb1 -5.07e-20
C302 gb0 gb2 -1.01e-19
C303 rcla/xg30/a_25_102# c2 0.001625f
C304 rcla/xt30/y c1 0.002766f
C305 a2 rpg/t2/a_9_102# 2.05e-21
C306 rcla/xg30/a_57_102# gb3 -2.58e-36
C307 p1 pb1 0.038134f
C308 p3 rsum/s3/a_2_102# 0.002197f
C309 gb0 tb2 -1.01e-19
C310 tb3 p1 0.004647f
C311 p2 pb2 0.0379f
C312 gnd s3 3.12e-20
C313 gb0 gb3 0.069615f
C314 c0 rcla/xg30/a_17_102# 0.00173f
C315 rcla/xt30/y c2 0.004637f
C316 s0 rsum/s1/d 1.19e-19
C317 a3 tb3 0.003588f
C318 rcla/xc3/x0 tb1 9.45e-21
C319 rcla/xc3/a_25_102# pb0 3.72e-20
C320 c4 gnd 0.001955f
C321 rsum/s1/a_2_102# c1 4.33e-21
C322 gb0 vdd 0.017632f
C323 rcla/xt30/a_25_102# c1 0.00121f
C324 rcla/xt30/a_17_102# c3 0.001197f
C325 vdd rsum/s2/d -3.99e-20
C326 a2 gb2 1.47e-19
C327 vdd rsum/s1/d -3.93e-20
C328 rcla/xc3/a_25_102# tb1 -9.35e-21
C329 b2 rpg/p2/a_2_102# -1.87e-20
C330 gb1 c3 0.00921f
C331 rsum/s1/a_2_102# c2 0.001616f
C332 tb2 a2 0.003322f
C333 p0 p2 0.01104f
C334 rcla/xt30/a_25_102# c2 0.00121f
C335 pb0 pb2 0.06555f
C336 p3 p2 0.00926f
C337 rcla/xc3/a_17_102# c0 0.001806f
C338 rsum/s2/a_2_102# c3 0.001632f
C339 p2 c2 0.027739f
C340 c0 rcla/xt30/a_17_102# 8.56e-19
C341 c3 rsum/s0/a_2_102# 0.001612f
C342 pb0 rsum/s0/d 0.028102f
C343 a2 vdd 6.57e-21
C344 tb0 rpg/p0/a_2_102# 2.08e-19
C345 gb1 c0 0.001067f
C346 p0 rpg/t2/a_9_102# 0.001453f
C347 rcla/xc4b/a_2_102# c1 0.001448f
C348 c0 c4 8.75e-19
C349 pb1 rsum/s0/a_2_102# 0.002421f
C350 c1 pb0 0.004867f
C351 tb1 a1 0.003693f
C352 p0 pb0 0.0379f
C353 gb3 pb2 0.121664f
C354 vdd rsum/s3/d -3.99e-20
C355 vdd a0 6.57e-21
C356 c0 gnd 0.001612f
C357 gb0 rpg/t0/a_9_102# 0.002033f
.ends

.subckt simd8_pex a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 mode s0 s1 s2 s3
+ s4 s5 s6 s7 cout0 cout1 vdd gnd
XCG cout0 mode CG/ci1 gnd vdd CG/gn/y cgate
XCLA0 a0 a1 a2 a3 b0 b1 b2 b3 cin0 s0 s1 s2 s3 cout0 CLA0/pb3 CLA0/pb2 CLA0/p3 vdd
+ CLA0/p2 gnd cla4
XCLA1 a4 a5 a6 a7 b4 b5 b6 b7 CG/ci1 s4 s5 s6 s7 cout1 CLA1/pb3 CLA1/pb2 CLA1/p3 vdd
+ CLA1/p2 gnd cla4
C0 gnd vdd 0.289912f
C1 CG/gn/y cout0 2.79e-20
C2 gnd s3 0.001795f
C3 vdd CLA0/pb3 0.002631f
C4 mode vdd 0.003698f
C5 vdd CLA0/pb2 0.018084f
C6 vdd CLA0/p3 0.002448f
C7 vdd CG/ci1 6.62e-21
C8 a1 b1 0.001581f
C9 vdd CLA0/p2 0.001805f
C10 gnd cout0 0.001828f
C11 mode gnd 0.001826f
.ends

