* NGSPICE file created from dff.ext - technology: scmos

.subckt dff_pex d clk q vdd gnd
M1000 m clki d vdd CMOSP w=1.8u l=0.18u
+  ad=0.4536p pd=2.34u as=0.81p ps=4.5u
M1001 sb s vdd vdd CMOSP w=1.08u l=0.18u
+  ad=0.7776p pd=3.6u as=0.486p ps=3.06u
M1002 vdd clkb clki vdd CMOSP w=2.52u l=0.18u
+  ad=0.6804p pd=3.06u as=1.134p ps=5.940001u
M1003 s clkb mb vdd CMOSP w=1.8u l=0.18u
+  ad=0.4536p pd=2.34u as=0.9882p ps=3.33u
M1004 gnd clkb clki Gnd CMOSN w=0.9u l=0.18u
+  ad=0.243p pd=1.44u as=0.405p ps=2.7u
M1005 clkb clk vdd vdd CMOSP w=2.52u l=0.18u
+  ad=1.134p pd=5.940001u as=0.6804p ps=3.06u
M1006 mb m vdd vdd CMOSP w=2.52u l=0.18u
+  ad=0.9882p pd=3.33u as=0.6156p ps=3.06u
M1007 q s vdd vdd CMOSP w=3.06u l=0.18u
+  ad=1.377p pd=7.02u as=0.7371p ps=3.6u
M1008 a_76_48# clkb s Gnd CMOSN w=0.54u l=0.18u
+  ad=0.1458p pd=1.08u as=0.2268p ps=1.44u
M1009 a_41_102# clkb m vdd CMOSP w=1.08u l=0.18u
+  ad=0.2916p pd=1.62u as=0.4536p ps=2.34u
M1010 m clkb d Gnd CMOSN w=0.9u l=0.18u
+  ad=0.2268p pd=1.44u as=0.405p ps=2.7u
M1011 a_76_102# clki s vdd CMOSP w=1.08u l=0.18u
+  ad=0.2916p pd=1.62u as=0.4536p ps=2.34u
M1012 a_41_48# clki m Gnd CMOSN w=0.54u l=0.18u
+  ad=0.1458p pd=1.08u as=0.2268p ps=1.44u
M1013 sb s gnd Gnd CMOSN w=0.54u l=0.18u
+  ad=0.3888p pd=2.52u as=0.243p ps=1.98u
M1014 mb m gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.3645p pd=1.71u as=0.2268p ps=1.44u
M1015 gnd sb a_76_48# Gnd CMOSN w=0.54u l=0.18u
+  ad=0.2673p pd=1.62u as=0.1458p ps=1.08u
M1016 gnd mb a_41_48# Gnd CMOSN w=0.54u l=0.18u
+  ad=0.2268p pd=1.44u as=0.1458p ps=1.08u
M1017 vdd mb a_41_102# vdd CMOSP w=1.08u l=0.18u
+  ad=0.6156p pd=3.06u as=0.2916p ps=1.62u
M1018 s clki mb Gnd CMOSN w=0.9u l=0.18u
+  ad=0.2268p pd=1.44u as=0.3645p ps=1.71u
M1019 q s gnd Gnd CMOSN w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.2673p ps=1.62u
M1020 vdd sb a_76_102# vdd CMOSP w=1.08u l=0.18u
+  ad=0.7371p pd=3.6u as=0.2916p ps=1.62u
M1021 clkb clk gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=0.243p ps=1.44u
C0 mb s 0.680427f
C1 clki a_41_48# 0.002785f
C2 clki s 0.001454f
C3 m mb 0.39026f
C4 clki m 0.021346f
C5 q gnd 0.247462f
C6 vdd clk 0.130592f
C7 s q 0.076542f
C8 clkb gnd 0.432255f
C9 s vdd 0.048838f
C10 clkb clk 0.216316f
C11 m vdd 0.028585f
C12 clki d 6.46e-19
C13 clkb s 0.001798f
C14 clki sb 0.022662f
C15 clkb m 0.002243f
C16 clki mb 0.024078f
C17 clk gnd 7.27e-19
C18 vdd d 0.009185f
C19 sb q 0.005518f
C20 s gnd 0.001939f
C21 sb vdd 0.097844f
C22 m gnd 0.00105f
C23 clkb d 0.437793f
C24 mb vdd 0.14526f
C25 clki vdd 0.987102f
C26 clkb sb 0.022662f
C27 clki a_41_102# 0.005571f
C28 clkb mb 0.05469f
C29 clki clkb 0.383601f
C30 vdd q 0.710388f
C31 sb gnd 0.036074f
C32 mb gnd 0.059729f
C33 m d 0.34849f
C34 clki gnd 0.164136f
C35 clkb vdd 0.581154f
C36 clki clk 0.016187f
C37 s sb 0.562973f
.ends

