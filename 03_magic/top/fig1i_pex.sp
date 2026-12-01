* NGSPICE file created from fig1i.ext - technology: scmos

.subckt dff d clk q vdd gnd clki a_76_48# mb clkb sb s m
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
C0 vdd q 0.710388f
C1 sb gnd 0.036074f
C2 mb gnd 0.059729f
C3 m d 0.34849f
C4 clki gnd 0.164136f
C5 clki clk 0.016187f
C6 clkb vdd 0.581154f
C7 s sb 0.562973f
C8 mb s 0.680427f
C9 clki a_41_48# 0.002785f
C10 m mb 0.39026f
C11 clki s 0.001454f
C12 clki m 0.021346f
C13 q gnd 0.247462f
C14 vdd clk 0.130592f
C15 s q 0.076542f
C16 clkb gnd 0.432255f
C17 s vdd 0.048838f
C18 clki d 6.46e-19
C19 clkb clk 0.216316f
C20 m vdd 0.028585f
C21 clkb s 0.001798f
C22 clki sb 0.022662f
C23 clki mb 0.024078f
C24 clkb m 0.002243f
C25 clk gnd 7.27e-19
C26 vdd d 0.009185f
C27 s gnd 0.001939f
C28 sb q 0.005518f
C29 m gnd 0.00105f
C30 sb vdd 0.097844f
C31 clkb d 0.437793f
C32 mb vdd 0.14526f
C33 clki vdd 0.987102f
C34 clkb sb 0.022662f
C35 clki a_41_102# 0.005571f
C36 clkb mb 0.05469f
C37 clki clkb 0.383601f
.ends

.subckt regin dc0 da0 db0 da1 db1 da2 db2 da3 db3 clk c0 a0 b0 a1 b1 a2 b2 a3 b3 fb3/m
+ fb1/clki fb3/mb fa2/mb fa1/s fb1/clkb fb0/s fa2/clki fb2/clki fa3/m fb2/mb fb2/m
+ fa2/clkb fb2/clkb fa3/clki fa0/s fc0/sb fb3/clki fa3/mb fb1/mb fa3/clkb fb3/clkb
+ fa2/m vdd fc0/s gnd fb1/m fa0/sb
Xfc0 dc0 clk c0 vdd gnd fc0/clki fc0/a_76_48# fc0/mb fc0/clkb fc0/sb fc0/s fc0/m dff
Xfb0 db0 clk b0 vdd gnd fb0/clki fb0/a_76_48# fb0/mb fb0/clkb fb0/sb fb0/s fb0/m dff
Xfa0 da0 clk a0 vdd gnd fa0/clki fa0/a_76_48# fa0/mb fa0/clkb fa0/sb fa0/s fa0/m dff
Xfb1 db1 clk b1 vdd gnd fb1/clki fb1/a_76_48# fb1/mb fb1/clkb fb1/sb fb1/s fb1/m dff
Xfa1 da1 clk a1 vdd gnd fa1/clki fa1/a_76_48# fa1/mb fa1/clkb fa1/sb fa1/s fa1/m dff
Xfb2 db2 clk b2 vdd gnd fb2/clki fb2/a_76_48# fb2/mb fb2/clkb fb2/sb fb2/s fb2/m dff
Xfa2 da2 clk a2 vdd gnd fa2/clki fa2/a_76_48# fa2/mb fa2/clkb fa2/sb fa2/s fa2/m dff
Xfb3 db3 clk b3 vdd gnd fb3/clki fb3/a_76_48# fb3/mb fb3/clkb fb3/sb fb3/s fb3/m dff
Xfa3 da3 clk a3 vdd gnd fa3/clki fa3/a_76_48# fa3/mb fa3/clkb fa3/sb fa3/s fa3/m dff
C0 clk dc0 0.033945f
C1 fb3/clki db3 8.6e-19
C2 fb2/clki fb2/clkb 1.78e-33
C3 fb1/clkb b1 0.002143f
C4 fb1/m db1 0.001037f
C5 gnd a0 0.005478f
C6 clk fb1/clkb 3.56e-19
C7 fa3/mb a3 1.52e-19
C8 fb1/clki fb1/clkb 1.78e-33
C9 clk fa2/clki 0.008125f
C10 fa3/clki a3 4.42e-19
C11 fa3/clkb da3 0.001671f
C12 fb3/clkb fb3/s -8.67e-37
C13 clk db2 0.033945f
C14 fb0/clki fa0/sb 0.453618f
C15 gnd b3 0.005478f
C16 clk fa3/clkb 3.56e-19
C17 fb1/s b1 5.36e-19
C18 fc0/clkb c0 0.002143f
C19 fc0/m dc0 0.001037f
C20 fa1/a_76_48# a1 7.41e-21
C21 fb0/s b0 5.36e-19
C22 fa0/a_76_48# a0 7.41e-21
C23 fc0/clki clk 0.006439f
C24 fa1/sb a1 6.66e-21
C25 fb0/m b0 3.77e-21
C26 fa3/clkb fa3/mb 3.55e-33
C27 fa0/sb a0 6.66e-21
C28 fa1/mb a1 1.52e-19
C29 gnd b0 0.005478f
C30 clk fa0/clkb 3.56e-19
C31 fb0/clki db0 8.6e-19
C32 fa3/clki fa3/clkb 1.78e-33
C33 fa0/mb a0 1.52e-19
C34 vdd da3 0.043667f
C35 fa1/clki a1 4.42e-19
C36 fa1/clkb da1 0.001671f
C37 clk fb2/clki 0.00812f
C38 fa0/clki a0 4.42e-19
C39 fa0/clkb da0 0.001671f
C40 fb2/sb fa3/clki 0.453618f
C41 clk da1 0.033945f
C42 fb0/clkb fb0/s -2.22e-34
C43 fc0/sb fa0/clki 0.453618f
C44 clk vdd 0.273064f
C45 fb2/clkb b2 0.002138f
C46 fb2/m db2 0.001037f
C47 gnd a2 0.005478f
C48 vdd fb1/clki 1.69e-19
C49 fa2/s a2 5.36e-19
C50 vdd fa3/sb -4.83e-20
C51 fb3/a_76_48# b3 7.41e-21
C52 vdd da0 0.043667f
C53 fa2/m a2 3.77e-21
C54 fa1/clkb fa1/mb 3.55e-33
C55 fb3/sb b3 6.66e-21
C56 fb1/clki fa1/sb 0.453618f
C57 fa2/clki da2 8.6e-19
C58 vdd fa3/clki 1.69e-19
C59 fa1/clki fa1/clkb 1.78e-33
C60 c0 gnd 0.005478f
C61 clk fb0/clkb 3.56e-19
C62 fb3/mb b3 1.52e-19
C63 fa0/clki fa0/clkb 1.78e-33
C64 vdd fa0/sb -4.83e-20
C65 vdd db3 0.043667f
C66 clk fa1/clki 0.008125f
C67 fb3/clki b3 4.42e-19
C68 fb3/clkb db3 0.001671f
C69 fb2/clki fb2/m -3.55e-33
C70 fb1/m b1 3.77e-21
C71 fa2/clkb fa2/s -2.22e-34
C72 clk db1 0.033945f
C73 gnd b2 0.005478f
C74 fb1/clki db1 8.6e-19
C75 clk fa2/clkb 3.56e-19
C76 vdd fa0/clki 1.69e-19
C77 fa3/clkb a3 0.002143f
C78 fa3/m da3 0.001037f
C79 fb1/a_76_48# b1 7.41e-21
C80 fc0/s c0 5.36e-19
C81 fb0/a_76_48# b0 7.41e-21
C82 vdd db0 0.043667f
C83 fb1/sb b1 6.66e-21
C84 fc0/m c0 3.77e-21
C85 fb3/clkb fb3/mb 3.55e-33
C86 fb1/clkb fb1/s -2.22e-34
C87 fb0/sb b0 6.66e-21
C88 vdd fb3/clki 1.69e-19
C89 fc0/clki dc0 8.6e-19
C90 fc0/clkb clk 3.56e-19
C91 fb3/clki fb3/clkb 1.55e-33
C92 fb0/mb b0 1.52e-19
C93 fb0/sb vdd -4.83e-20
C94 vdd da2 0.043667f
C95 fb0/clki b0 4.42e-19
C96 fb0/clkb db0 0.001671f
C97 fa3/clki fa3/m -3.55e-33
C98 fb2/clki fa2/sb 0.453618f
C99 fc0/clkb fc0/s -2.22e-34
C100 fa1/clkb a1 0.002143f
C101 fa1/m da1 0.001037f
C102 gnd a1 0.005478f
C103 clk fb2/clkb 3.56e-19
C104 fb0/clki vdd 1.69e-19
C105 fb2/s b2 5.36e-19
C106 vdd fa2/sb -4.83e-20
C107 fa0/clkb a0 0.002138f
C108 fa0/m da0 0.001037f
C109 fa2/a_76_48# a2 7.41e-21
C110 dc0 vdd 0.043667f
C111 fb2/m b2 3.77e-21
C112 fa2/sb a2 6.66e-21
C113 fb0/sb fa1/clki 0.453618f
C114 fb0/clkb fb0/mb 3.55e-33
C115 fb2/clki db2 8.6e-19
C116 vdd fa2/clki 1.69e-19
C117 fa2/mb a2 1.52e-19
C118 fb0/clki fb0/clkb 1.78e-33
C119 fc0/sb vdd -4.83e-20
C120 vdd db2 0.043667f
C121 fa2/clki a2 4.42e-19
C122 fa2/clkb da2 0.001671f
C123 fa0/clki fa0/m -3.55e-33
C124 clk da3 0.033945f
C125 gnd b1 0.005478f
C126 clk fa1/clkb 3.56e-19
C127 fb3/clkb b3 0.002143f
C128 fb3/m db3 0.001037f
C129 fb1/mb b1 1.52e-19
C130 vdd fb2/sb -4.83e-20
C131 fa3/s a3 5.36e-19
C132 fc0/a_76_48# c0 7.41e-21
C133 fb1/clki b1 4.42e-19
C134 fb1/clkb db1 0.001671f
C135 clk fb1/clki 0.008125f
C136 fa3/m a3 3.77e-21
C137 fa2/clkb fa2/mb 3.55e-33
C138 fc0/sb c0 6.66e-21
C139 vdd fb2/clki 1.69e-19
C140 clk da0 0.033945f
C141 fa3/clki da3 8.6e-19
C142 fa2/clki fa2/clkb 1.78e-33
C143 fc0/mb c0 1.52e-19
C144 vdd da1 0.043667f
C145 clk fa3/clki 0.008125f
C146 fc0/clki c0 4.42e-19
C147 fc0/clkb dc0 0.001671f
C148 fb1/sb fa2/clki 0.226809f
C149 fa3/clkb fa3/s -2.22e-34
C150 clk db3 0.029754f
C151 fa1/s a1 5.36e-19
C152 vdd fa1/sb -4.83e-20
C153 fb0/clkb b0 0.002143f
C154 fb0/m db0 0.001037f
C155 fb2/a_76_48# b2 7.41e-21
C156 fa0/s a0 5.36e-19
C157 fa1/m a1 3.77e-21
C158 clk fa0/clki 0.00812f
C159 fb2/sb b2 6.66e-21
C160 fa0/m a0 3.77e-21
C161 fc0/clkb fc0/mb 3.55e-33
C162 fa1/clki da1 8.6e-19
C163 vdd fa1/clki 1.69e-19
C164 clk db0 0.033945f
C165 fb2/mb b2 1.52e-19
C166 fa0/clki da0 8.6e-19
C167 vdd db1 0.043667f
C168 fb2/clki b2 4.42e-19
C169 fb2/clkb db2 0.001671f
C170 clk fb3/clki 0.002536f
C171 fa1/clkb fa1/s -2.22e-34
C172 fb0/clki fb0/m -3.55e-33
C173 fb3/clki fa3/sb 0.453618f
C174 clk da2 0.033945f
C175 fa2/clkb a2 0.002143f
C176 fa2/m da2 0.001037f
C177 gnd a3 0.005478f
C178 fb3/s b3 5.36e-19
C179 fa3/a_76_48# a3 7.41e-21
C180 clk fb0/clki 0.008125f
C181 fb3/m b3 3.77e-21
C182 fa3/sb a3 6.66e-21
C183 fb1/clkb fb1/mb 3.55e-33
.ends

.subckt regout c4 s1 s2 s3 clk cout so0 so1 so2 so3 fc4/clki fs2/clkb fs1/m fc4/clkb
+ fc4/m fs0/clki fs3/clkb fs0/clkb fs0/m fs1/clki vdd gnd fs1/clkb s0
Xfc4 c4 clk cout vdd gnd fc4/clki fc4/a_76_48# fc4/mb fc4/clkb fc4/sb fc4/s fc4/m
+ dff
Xfs0 s0 clk so0 vdd gnd fs0/clki fs0/a_76_48# fs0/mb fs0/clkb fs0/sb fs0/s fs0/m dff
Xfs1 s1 clk so1 vdd gnd fs1/clki fs1/a_76_48# fs1/mb fs1/clkb fs1/sb fs1/s fs1/m dff
Xfs2 s2 clk so2 vdd gnd fs2/clki fs2/a_76_48# fs2/mb fs2/clkb fs2/sb fs2/s fs2/m dff
Xfs3 s3 clk so3 vdd gnd fs3/clki fs3/a_76_48# fs3/mb fs3/clkb fs3/sb fs3/s fs3/m dff
C0 gnd s3 0.001777f
C1 vdd so2 0.055173f
C2 fs2/clki clk 0.00813f
C3 fs2/sb fs3/clki 0.453618f
C4 fs2/clkb s2 0.003554f
C5 fs2/s so2 4.83e-20
C6 fs1/sb vdd -4.83e-20
C7 fc4/clkb c4 0.003554f
C8 fs0/m s0 6.37e-19
C9 fs1/clkb s1 0.003554f
C10 fs1/s so1 4.83e-20
C11 c4 gnd 0.001777f
C12 fs0/clkb clk 3.56e-19
C13 fs1/clki vdd 1.69e-19
C14 gnd s2 0.001777f
C15 cout clk 0.004394f
C16 clk s1 4.33e-19
C17 fs3/clkb s3 0.003554f
C18 clk so2 0.004394f
C19 fc4/clki fc4/m -3.55e-33
C20 fs2/clki s2 6.8e-19
C21 fs1/clkb fs1/mb 3.55e-33
C22 fs0/clki fs0/clkb 1.78e-33
C23 fs1/clki fs1/clkb 1.78e-33
C24 fs2/clki fs2/clkb 1.78e-33
C25 fs3/clki fs3/clkb 1.78e-33
C26 clk fs1/clki 0.00813f
C27 clk s0 4.33e-19
C28 fs0/sb fs1/clki 0.453618f
C29 fc4/sb vdd -4.83e-20
C30 fs0/s so0 4.83e-20
C31 fc4/m c4 6.37e-19
C32 fs1/m s1 6.37e-19
C33 fs0/clki s0 6.8e-19
C34 gnd s1 0.001777f
C35 so0 vdd 0.055173f
C36 fs3/m s3 6.37e-19
C37 clk vdd 0.140645f
C38 fs0/sb vdd -4.83e-20
C39 fs2/clki fs1/sb 0.453618f
C40 fs3/clki fs3/m -3.55e-33
C41 fc4/clki clk 0.006445f
C42 s0 gnd 0.001777f
C43 fs0/clki vdd 1.69e-19
C44 clk fs1/clkb 3.56e-19
C45 vdd fs3/clki 1.69e-19
C46 clk so0 0.004394f
C47 fc4/sb fs0/clki 0.453618f
C48 so1 vdd 0.055173f
C49 fc4/s cout 4.83e-20
C50 clk s3 4.33e-19
C51 fs2/m s2 6.37e-19
C52 vdd fs2/sb -4.83e-20
C53 fc4/clki c4 6.8e-19
C54 fs0/clkb s0 0.003554f
C55 fs1/clki s1 6.8e-19
C56 fs3/s so3 4.83e-20
C57 fs0/clki clk 0.008125f
C58 clk fs3/clki 0.002536f
C59 c4 clk 4.33e-19
C60 fs3/clki s3 6.8e-19
C61 clk s2 4.33e-19
C62 vdd so3 0.055173f
C63 clk so1 0.004394f
C64 fs1/clkb fs1/s -2.22e-34
C65 fs2/clki vdd 1.69e-19
C66 clk fs2/clkb 3.56e-19
C67 fs2/clki fs2/m -3.55e-33
C68 fc4/clkb clk 3.56e-19
C69 cout vdd 0.055173f
.ends

.subckt aoi21_x1 a b c y vdd gnd a_2_102# a_9_42#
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
C1 vdd y 0.139827f
C2 a_9_42# gnd 0.639189f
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
C13 a_9_42# y 0.247428f
C14 vdd x1 0.019489f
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
C0 vdd x1 0.018762f
C1 a_33_36# gnd 0.20619f
C2 x2 y 0.010957f
C3 y2 y 0.081703f
C4 a_9_36# y 0.247428f
C5 vdd x0 0.018633f
C6 a_9_36# a_33_36# 0.432999f
C7 a_17_102# y2 7.27e-19
C8 y1 y 0.088463f
C9 a_9_36# x1 7.27e-19
C10 vdd x2 0.019489f
C11 a_33_36# y 0.371142f
C12 vdd y2 0.021428f
C13 a_17_102# y 0.494856f
C14 a_33_36# y1 7.27e-19
C15 a_17_102# y1 0.001697f
C16 x2 gnd 7.27e-19
C17 y x1 0.089267f
C18 y1 x1 0.205846f
C19 a_33_36# x1 7.27e-19
C20 x0 y 0.100148f
C21 a_9_36# gnd 0.639223f
C22 y2 x2 0.194516f
C23 y1 x0 0.217178f
C24 a_17_102# x1 7.27e-19
C25 vdd y 0.148069f
C26 a_33_36# x0 7.27e-19
C27 a_9_36# x2 0.001212f
C28 vdd y1 0.018374f
C29 a_9_36# y2 7.27e-19
C30 a_17_102# vdd 1.13355f
C31 a_17_102# a_41_102# 3.4e-19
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
C0 vdd x1 0.018503f
C1 y3 y 0.080898f
C2 a_25_27# y 0.522348f
C3 vdd x3 0.019489f
C4 a_25_102# y 0.371142f
C5 a_9_18# x3 0.002181f
C6 a_49_18# y1 0.001615f
C7 vdd y2 0.018793f
C8 a_17_102# y2 0.006347f
C9 x1 gnd 1.61e-19
C10 x3 gnd 8.88e-19
C11 y x1 0.088463f
C12 x3 y 0.010957f
C13 y2 y 0.088663f
C14 vdd x2 0.018762f
C15 a_49_18# gnd 0.20619f
C16 a_25_27# x1 0.001575f
C17 a_49_18# y 0.797325f
C18 a_9_18# x2 7.27e-19
C19 y3 x3 0.194516f
C20 a_17_102# x2 0.001816f
C21 a_49_18# x0 0.001615f
C22 a_25_102# x1 7.27e-19
C23 y3 y2 0.205846f
C24 vdd y1 0.018535f
C25 a_25_27# y2 0.001816f
C26 a_25_102# y2 7.27e-19
C27 a_25_27# a_49_18# 0.371142f
C28 a_17_102# vdd 0.767795f
C29 a_25_102# a_57_102# 5.1e-19
C30 x2 gnd 1.61e-19
C31 y x2 0.088864f
C32 y1 gnd 8.03e-20
C33 y1 y 0.088463f
C34 a_25_27# x2 0.006347f
C35 a_9_18# gnd 0.721767f
C36 a_49_18# x1 7.27e-19
C37 y1 x0 0.217178f
C38 vdd y 0.20966f
C39 a_9_18# y 0.185775f
C40 vdd x0 0.018793f
C41 a_17_102# y 0.707919f
C42 vdd y3 0.023625f
C43 a_9_18# y3 7.27e-19
C44 a_25_102# y1 0.002181f
C45 a_9_18# a_25_27# 0.704511f
C46 a_17_102# y3 0.001575f
C47 a_25_102# vdd 0.324966f
C48 a_17_102# a_25_102# 1.16844f
C49 x1 x2 0.205847f
C50 x0 gnd 8.03e-20
C51 x0 y 0.100148f
C52 y1 x1 0.205846f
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
C0 y gnd 0.247428f
C1 c y 0.079485f
C2 b gnd 7.27e-19
C3 b c 0.217177f
C4 vdd y 0.00796f
C5 vdd b 0.018245f
C6 d y 0.038002f
C7 c gnd 7.27e-19
C8 a y 0.01734f
C9 a b 0.217178f
C10 vdd c 0.018245f
C11 d gnd 7.27e-19
C12 a gnd 7.27e-19
C13 b y 0.010957f
C14 c d 0.217178f
C15 vdd d 0.018633f
C16 vdd a 0.01936f
.ends

.subckt oaic4_x1 x3 y3 x2 y2 x1 y1 x0 y vdd gnd a_25_102# a_9_30# a_49_30# a_17_102#
+ a_57_102# a_25_36#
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
C0 vdd x1 0.018503f
C1 y3 y 0.080898f
C2 a_25_36# y 0.460491f
C3 vdd x3 0.019489f
C4 a_25_102# y 0.247428f
C5 a_9_30# x3 0.001697f
C6 a_49_30# y1 7.27e-19
C7 vdd y2 0.018633f
C8 a_17_102# y2 0.006347f
C9 x3 gnd 7.27e-19
C10 y x1 0.088463f
C11 x3 y 0.010957f
C12 y2 y 0.088663f
C13 vdd x2 0.018762f
C14 a_49_30# gnd 0.20619f
C15 a_25_36# x1 0.001575f
C16 a_49_30# y 0.494856f
C17 a_9_30# x2 7.27e-19
C18 y3 x3 0.194516f
C19 a_17_102# x2 0.001816f
C20 a_49_30# x0 7.27e-19
C21 a_25_102# x1 7.27e-19
C22 y3 y2 0.205846f
C23 vdd y1 0.018374f
C24 a_25_36# y2 0.001816f
C25 a_25_102# y2 7.27e-19
C26 a_25_36# a_49_30# 0.247428f
C27 a_17_102# vdd 0.520264f
C28 a_25_102# a_57_102# 3.4e-19
C29 y x2 0.088864f
C30 y1 y 0.088463f
C31 a_25_36# x2 0.006347f
C32 a_9_30# gnd 0.721733f
C33 a_49_30# x1 7.27e-19
C34 y1 x0 0.217178f
C35 vdd y 0.147803f
C36 a_9_30# y 0.12385f
C37 vdd x0 0.018633f
C38 a_17_102# y 0.584205f
C39 vdd y3 0.02201f
C40 a_9_30# y3 7.27e-19
C41 a_25_102# y1 0.001697f
C42 a_9_30# a_25_36# 0.488011f
C43 a_17_102# y3 0.001575f
C44 a_25_102# vdd 0.388518f
C45 a_17_102# a_25_102# 0.797296f
C46 x1 x2 0.205847f
C47 x0 y 0.100148f
C48 y1 x1 0.205846f
.ends

.subckt cla c1 c4 xg30/a_57_102# xc4/a xt30/a_17_102# xg30/a_9_30# xc3/a_25_102# xc4b/a_2_102#
+ xg30/a_49_30# xg30/a_25_102# xc1/a_17_102# c2 xc2/a_17_102# xt30/a_25_102# tb2 xg30/y
+ xg30/a_25_36# c0 xt30/y xt30/a_9_102# xc2/a_41_102# xc3/a_17_102# gnd xg30/a_17_102#
+ c3 gb3 xc4b/a_9_42# gb2 tb3 xc3/a_57_102# gb1 vdd tb1 gb0 xc3/x0 tb0
Xxc4b xt30/y c0 xg30/y xc4/a vdd gnd xc4b/a_2_102# xc4b/a_9_42# aoi21_x1
Xxc0b c0 xc3/x0 vdd gnd inv_x2p5
Xxc1 gb0 tb0 xc3/x0 c1 vdd gnd xc1/a_17_102# oaic2_x1
Xxc2 gb1 tb1 gb0 tb0 xc3/x0 c2 vdd gnd xc2/a_17_102# xc2/a_41_102# oaic3_x1
Xxc3 gb2 tb2 gb1 tb1 gb0 tb0 xc3/x0 c3 vdd gnd xc3/a_25_102# xc3/a_17_102# xc3/a_57_102#
+ oaic4_x1p5
Xxc4 xc4/a c4 vdd gnd inv_x2
Xxt30 tb0 tb1 tb2 tb3 xt30/y vdd gnd xt30/a_25_102# xt30/a_17_102# xt30/a_9_102# nor4_x1
Xxg30 gb3 tb3 gb2 tb2 gb1 tb1 gb0 xg30/y vdd gnd xg30/a_25_102# xg30/a_9_30# xg30/a_49_30#
+ xg30/a_17_102# xg30/a_57_102# xg30/a_25_36# oaic4_x1
C0 gb1 tb3 0.004039f
C1 c2 vdd 0.039402f
C2 xc2/a_17_102# tb0 0.006879f
C3 xc3/x0 gb0 0.284998f
C4 c0 xg30/a_25_102# 0.003414f
C5 c0 xc1/a_17_102# 0.001587f
C6 tb1 tb3 0.004043f
C7 gb0 xg30/a_57_102# 0.002117f
C8 tb0 vdd 0.04664f
C9 c0 xt30/y 0.073679f
C10 gb1 xg30/a_25_102# 0.011999f
C11 c0 gb2 0.008383f
C12 tb3 gb3 0.082493f
C13 vdd xg30/y 0.021645f
C14 tb0 xg30/a_17_102# 0.001923f
C15 tb1 xg30/a_25_102# 0.008348f
C16 tb2 tb3 0.547065f
C17 c3 c2 0.04262f
C18 gb1 gb2 0.146902f
C19 c0 xt30/a_25_102# 0.001587f
C20 xc3/x0 xc2/a_41_102# 0.002082f
C21 c3 tb0 0.014353f
C22 gb0 xc3/a_25_102# 0.009763f
C23 tb1 gb2 0.19936f
C24 tb2 xg30/a_25_102# 0.018419f
C25 xc3/x0 c1 0.124163f
C26 xc4/a c4 0.058944f
C27 tb0 xc3/a_57_102# 0.007226f
C28 gb0 xc3/a_17_102# 0.003808f
C29 c3 xg30/y 0.04239f
C30 c0 gb1 0.012371f
C31 tb2 gb2 0.362459f
C32 c2 gb0 0.017418f
C33 c0 tb1 0.01636f
C34 xc1/a_17_102# xc3/x0 0.002082f
C35 tb0 gb0 0.702903f
C36 xt30/a_17_102# xg30/y 0.001597f
C37 c3 vdd 0.049324f
C38 tb2 xt30/a_25_102# 0.007569f
C39 xc3/x0 gb2 0.00447f
C40 tb1 gb1 0.579818f
C41 c0 gb3 0.01363f
C42 c0 tb2 0.012219f
C43 gb0 xg30/y 0.06612f
C44 xc4b/a_2_102# xg30/y 0.006168f
C45 tb2 gb1 0.007926f
C46 xc2/a_17_102# gb0 0.009763f
C47 c4 vdd 0.007294f
C48 c0 xc3/x0 0.363261f
C49 gb0 vdd 0.038692f
C50 c1 c2 0.04239f
C51 xc2/a_41_102# tb0 0.007224f
C52 tb2 tb1 0.323643f
C53 c0 xg30/a_57_102# 0.00159f
C54 xc4b/a_2_102# vdd 4.83e-20
C55 tb0 tb3 0.004039f
C56 c1 tb0 0.019797f
C57 xc3/x0 gb1 0.008662f
C58 xc3/a_25_102# gb2 0.004029f
C59 gb0 xg30/a_17_102# 0.003789f
C60 xc3/x0 tb1 0.00851f
C61 xc4/a xt30/y 0.041238f
C62 xc3/a_17_102# gb2 0.001899f
C63 tb3 xg30/y 0.010181f
C64 tb1 xg30/a_57_102# 0.008296f
C65 tb0 xg30/a_25_102# 0.003513f
C66 xc1/a_17_102# tb0 0.003782f
C67 c3 gb0 0.017429f
C68 c0 xc3/a_25_102# 0.003338f
C69 xc3/x0 tb2 0.004319f
C70 gb0 xc3/a_57_102# 0.001593f
C71 tb0 gb2 0.00851f
C72 c0 xt30/a_9_102# 0.001587f
C73 vdd tb3 0.068391f
C74 c1 vdd 0.028883f
C75 c0 xc3/a_17_102# 0.004077f
C76 gb1 xc3/a_25_102# 0.003813f
C77 xt30/y xg30/y 0.010158f
C78 c0 c2 0.009741f
C79 gb2 xg30/y 0.013482f
C80 gb1 xc3/a_17_102# 0.005754f
C81 tb1 xc3/a_25_102# 0.016301f
C82 xg30/a_17_102# tb3 0.011984f
C83 tb1 xt30/a_9_102# 0.001021f
C84 c0 tb0 0.016106f
C85 tb1 xc3/a_17_102# 0.010411f
C86 gb1 c2 0.012789f
C87 xt30/a_25_102# xg30/y 0.001597f
C88 xt30/y vdd 0.038732f
C89 gb2 vdd 0.072477f
C90 tb1 c2 0.02006f
C91 tb2 xc3/a_25_102# 0.004303f
C92 tb0 gb1 0.321004f
C93 c0 xg30/y 0.196351f
C94 tb2 xc3/a_17_102# 0.019435f
C95 tb1 tb0 0.133177f
C96 c0 xc2/a_17_102# 0.003338f
C97 gb1 xg30/y 0.009215f
C98 gb2 xg30/a_17_102# 0.002844f
C99 xc2/a_41_102# gb0 0.001593f
C100 xc3/x0 xc3/a_25_102# 0.003485f
C101 c0 vdd 0.029078f
C102 gb0 tb3 0.004141f
C103 tb1 xg30/y 0.011095f
C104 c1 gb0 0.014517f
C105 xc3/x0 xc3/a_17_102# 0.003808f
C106 tb2 tb0 0.008358f
C107 xc2/a_17_102# gb1 0.003518f
C108 c3 gb2 0.015089f
C109 gb1 vdd 0.056941f
C110 xc3/x0 c2 0.070043f
C111 xc2/a_17_102# tb1 0.014718f
C112 xc3/a_57_102# gb2 0.001912f
C113 c0 xg30/a_17_102# 0.004153f
C114 gb3 xg30/y 0.008675f
C115 tb2 xg30/y 0.010368f
C116 gb0 xg30/a_25_102# 0.003565f
C117 tb1 vdd 0.055355f
C118 xc1/a_17_102# gb0 0.001585f
C119 xc3/x0 tb0 0.259885f
C120 c0 c3 0.00987f
C121 gb1 xg30/a_17_102# 0.001904f
C122 tb0 xg30/a_57_102# 0.001596f
C123 gb0 gb2 0.00833f
C124 xc4b/a_2_102# xt30/y 0.007915f
C125 vdd gb3 0.007059f
C126 tb1 xg30/a_17_102# 6.73e-19
C127 tb2 vdd 0.064173f
C128 c0 xc3/a_57_102# 0.001587f
C129 c3 gb1 0.024411f
C130 c0 xt30/a_17_102# 0.001587f
C131 xc3/x0 xc2/a_17_102# 0.003485f
C132 c3 tb1 0.014065f
C133 gb1 xc3/a_57_102# 0.001912f
C134 xc3/x0 vdd 0.031847f
C135 tb2 xg30/a_17_102# 0.008211f
C136 c0 gb0 0.016461f
C137 tb1 xc3/a_57_102# 0.001912f
C138 tb0 xc3/a_25_102# 0.006335f
C139 xc4b/a_2_102# c0 0.009144f
C140 xg30/a_25_102# tb3 0.008083f
C141 tb1 xt30/a_17_102# 0.00787f
C142 tb0 xt30/a_9_102# 0.005955f
C143 c3 tb2 0.021638f
C144 gb1 gb0 0.113743f
C145 tb0 xc3/a_17_102# 0.00377f
C146 xt30/y tb3 0.090217f
C147 gb2 tb3 0.004039f
C148 tb0 c2 0.012465f
C149 tb2 xc3/a_57_102# 0.001909f
C150 tb1 gb0 0.114192f
C151 xt30/a_9_102# xg30/y 0.001597f
C152 tb2 xt30/a_17_102# 1.75e-19
C153 c3 xc3/x0 0.065958f
C154 xt30/a_25_102# tb3 1.77e-19
C155 xc4/a xg30/y 0.070288f
C156 c0 xc2/a_41_102# 0.001587f
C157 gb2 xg30/a_25_102# 0.001859f
C158 gb0 gb3 0.009541f
C159 tb2 gb0 0.008028f
C160 xc3/x0 xc3/a_57_102# 0.002082f
C161 c0 tb3 0.00818f
C162 c0 c1 0.0078f
C163 tb0 xg30/y 0.007714f
C164 xc2/a_41_102# gb1 6.79e-21
C165 xc4/a vdd 0.026376f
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
C0 a b 0.217178f
C1 vdd b 0.018793f
C2 vdd a 0.01952f
C3 b gnd 7.27e-19
C4 b y 0.037801f
C5 a gnd 7.27e-19
C6 a y 0.01734f
C7 vdd y 0.00796f
C8 y gnd 0.371142f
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
C0 b a 0.217178f
C1 vdd a 0.01936f
C2 vdd b 0.01936f
C3 a y 0.092382f
C4 b gnd 7.27e-19
C5 b y 0.003594f
C6 vdd y 0.379174f
.ends

.subckt inv_x1 a y vdd gnd
M1000 y a vdd vdd CMOSP w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1001 y a gnd Gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.98u as=0.243p ps=1.98u
C0 y gnd 0.061857f
C1 a gnd 7.27e-19
C2 a y 0.030437f
C3 vdd y 0.131674f
C4 vdd a 0.019748f
.ends

.subckt pg gb0 gb1 gb2 tb1 tb3 p0 p1 pb0 pb2 p3/a_2_102# p0/a_2_102# t3/a_9_102# t0/a_9_102#
+ p1/a_9_42# p1/a_2_102# g2/a_9_36# t1/a_9_102# p2/a_9_42# p3 tb0 pb1 gb3 b0 p2/a_2_102#
+ g3/a_9_36# tb2 a0 pb3 b2 vdd a2 b1 t2/a_9_102# p3/a_9_42# a1 p2 gnd b3 a3 g0/a_9_36#
Xt0 a0 b0 tb0 vdd gnd t0/a_9_102# nor2_x3
Xt1 a1 b1 tb1 vdd gnd t1/a_9_102# nor2_x3
Xt2 a2 b2 tb2 vdd gnd t2/a_9_102# nor2_x3
Xt3 a3 b3 tb3 vdd gnd t3/a_9_102# nor2_x3
Xp0 a0 b0 tb0 p0 vdd gnd p0/a_2_102# p0/a_9_42# aoi21_x1
Xp1 a1 b1 tb1 p1 vdd gnd p1/a_2_102# p1/a_9_42# aoi21_x1
Xp2 a2 b2 tb2 p2 vdd gnd p2/a_2_102# p2/a_9_42# aoi21_x1
Xp3 a3 b3 tb3 p3 vdd gnd p3/a_2_102# p3/a_9_42# aoi21_x1
Xg0 a0 b0 gb0 vdd gnd g0/a_9_36# nand2_x1p5
Xg1 a1 b1 gb1 vdd gnd g1/a_9_36# nand2_x1p5
Xg3 a3 b3 gb3 vdd gnd g3/a_9_36# nand2_x1p5
Xg2 a2 b2 gb2 vdd gnd g2/a_9_36# nand2_x1p5
Xpb0 p0 pb0 vdd gnd inv_x1
Xpb1 p1 pb1 vdd gnd inv_x1
Xpb2 p2 pb2 vdd gnd inv_x1
Xpb3 p3 pb3 vdd gnd inv_x1
C0 vdd gb1 0.02071f
C1 p3 pb3 0.054789f
C2 vdd gb0 0.02071f
C3 b3 gb3 0.021749f
C4 vdd pb3 0.013035f
C5 vdd p0/a_2_102# 4.83e-20
C6 t0/a_9_102# b0 0.002402f
C7 vdd p0 0.013027f
C8 p0 pb0 0.054789f
C9 vdd a1 0.016448f
C10 p1 pb1 0.054789f
C11 vdd p3 0.013027f
C12 vdd pb0 0.013214f
C13 p2/a_2_102# a2 0.007147f
C14 tb2 a2 0.00629f
C15 vdd b2 0.016874f
C16 p1/a_2_102# tb1 0.007791f
C17 tb0 p0/a_2_102# 0.007791f
C18 p0 tb0 0.095832f
C19 p1/a_2_102# b1 0.011031f
C20 a2 gb2 0.049227f
C21 t2/a_9_102# b2 0.002402f
C22 b0 gb0 0.021749f
C23 vdd b3 0.016874f
C24 p0/a_2_102# b0 0.011031f
C25 tb3 p3 0.100182f
C26 vdd tb0 0.022882f
C27 a3 gb3 0.049227f
C28 vdd tb3 0.022882f
C29 vdd b0 0.016874f
C30 t0/a_9_102# a0 0.002967f
C31 p2 pb2 0.054789f
C32 p1/a_2_102# a1 0.007147f
C33 p2/a_2_102# tb2 0.007791f
C34 vdd p3/a_2_102# 4.83e-20
C35 vdd pb1 0.013214f
C36 p2 tb2 0.100182f
C37 vdd p1/a_2_102# 4.83e-20
C38 tb3 b3 0.191155f
C39 tb1 p1 0.100182f
C40 vdd a2 0.016448f
C41 t3/a_9_102# b3 0.002402f
C42 tb0 b0 0.191155f
C43 p3/a_2_102# b3 0.011031f
C44 t2/a_9_102# a2 0.002967f
C45 a0 gb0 0.049227f
C46 vdd a3 0.016448f
C47 b2 a2 0.299744f
C48 p0/a_2_102# a0 0.007147f
C49 b1 tb1 0.191155f
C50 p3/a_2_102# tb3 0.007791f
C51 vdd a0 0.016448f
C52 b3 a3 0.299744f
C53 t1/a_9_102# b1 0.002402f
C54 b1 gb1 0.021749f
C55 vdd pb2 0.013214f
C56 vdd p2/a_2_102# 4.83e-20
C57 vdd p1 0.013027f
C58 vdd p2 0.013027f
C59 vdd tb2 0.022882f
C60 tb3 a3 0.00629f
C61 tb1 a1 0.00629f
C62 p2/a_2_102# b2 0.011031f
C63 b1 a1 0.299744f
C64 vdd gb2 0.02071f
C65 tb2 b2 0.191155f
C66 t3/a_9_102# a3 0.002967f
C67 t1/a_9_102# a1 0.002967f
C68 tb0 a0 0.00629f
C69 p3/a_2_102# a3 0.007147f
C70 vdd tb1 0.022882f
C71 a1 gb1 0.049227f
C72 vdd gb3 0.02071f
C73 vdd b1 0.016874f
C74 b2 gb2 0.021749f
C75 b0 a0 0.299744f
.ends

.subckt aoi22_x1 a b c d y vdd gnd a_25_42# a_2_102# a_9_42#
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
C0 vdd c 0.018245f
C1 d gnd 7.27e-19
C2 d y 0.097766f
C3 a_2_102# y 0.556713f
C4 b gnd 7.27e-19
C5 a y 0.003594f
C6 vdd y 0.007936f
C7 c y 0.082878f
C8 a_2_102# d 7.27e-19
C9 a_2_102# a 0.007236f
C10 a_2_102# b 0.006509f
C11 vdd d 0.018633f
C12 a_2_102# vdd 1.49035f
C13 b a 0.217178f
C14 vdd a 0.018971f
C15 vdd b 0.01936f
C16 c d 0.217178f
C17 a_2_102# c 0.002302f
C18 a c 0.217177f
.ends

.subckt sum p0 p1 p3 pb1 s0 s1 s2 s3 s0/a_9_42# s2/a_25_42# s1/a_2_102# s1/a_9_42#
+ pb3 c1 c3 gnd s2/a_2_102# s2/a_9_42# s0/a_25_42# s0/d pb0 s2/d s1/d pb2 vdd p2 s3/a_2_102#
+ s3/d c0 s1/a_25_42# s0/a_2_102# c2
Xs0 p0 c0 pb0 s0/d s0 vdd gnd s0/a_25_42# s0/a_2_102# s0/a_9_42# aoi22_x1
Xs1 p1 c1 pb1 s1/d s1 vdd gnd s1/a_25_42# s1/a_2_102# s1/a_9_42# aoi22_x1
Xs2 p2 c2 pb2 s2/d s2 vdd gnd s2/a_25_42# s2/a_2_102# s2/a_9_42# aoi22_x1
Xs3 p3 c3 pb3 s3/d s3 vdd gnd s3/a_25_42# s3/a_2_102# s3/a_9_42# aoi22_x1
Xcb0 c0 s0/d vdd gnd inv_x2
Xcb1 c1 s1/d vdd gnd inv_x2
Xcb2 c2 s2/d vdd gnd inv_x2
Xcb3 c3 s3/d vdd gnd inv_x2
C0 s3/a_2_102# c3 0.007147f
C1 p1 s1/a_2_102# 0.011209f
C2 s1/d s1 0.061028f
C3 s0/d s0 0.061028f
C4 s0/a_2_102# s0 0.001367f
C5 vdd pb1 0.001046f
C6 s1 s1/a_2_102# 0.001367f
C7 vdd s0/d 0.017792f
C8 pb2 s2 0.004481f
C9 s1 p1 9.58e-21
C10 s0/a_2_102# vdd 4.83e-20
C11 p0 s0 9.58e-21
C12 s2/d s2 0.061028f
C13 vdd p0 0.002835f
C14 p3 s3/d 0.013782f
C15 vdd c0 0.007812f
C16 s2/a_2_102# pb2 0.001655f
C17 vdd pb2 0.001046f
C18 s3 s3/d 0.061028f
C19 vdd s1/d 0.017792f
C20 s2/a_2_102# s2/d 0.009329f
C21 s2/d c2 0.093995f
C22 vdd s2/d 0.017792f
C23 vdd s1/a_2_102# 4.83e-20
C24 pb2 p2 0.063711f
C25 pb3 s3/d 0.073676f
C26 vdd p1 0.002835f
C27 s2/d p2 0.013782f
C28 s1/d c1 0.093995f
C29 vdd s3/d 0.017792f
C30 pb0 s0 0.004481f
C31 c1 s1/a_2_102# 0.007147f
C32 c3 s3/d 0.093995f
C33 s0/a_2_102# s0/d 0.009329f
C34 s3 p3 9.58e-21
C35 c1 p1 0.063714f
C36 vdd pb0 0.001046f
C37 vdd s1 0.018789f
C38 pb3 p3 0.063711f
C39 p0 s0/d 0.013782f
C40 s3/a_2_102# s3/d 0.009329f
C41 s0/a_2_102# p0 0.011209f
C42 c0 s0/d 0.093995f
C43 s0/a_2_102# c0 0.007147f
C44 vdd p3 0.002835f
C45 s2/a_2_102# s2 0.001367f
C46 vdd s2 0.018789f
C47 pb3 s3 0.004481f
C48 s1/d pb1 0.073676f
C49 p3 c3 0.063714f
C50 c0 p0 0.063714f
C51 pb1 s1/a_2_102# 0.001655f
C52 vdd s3 0.018448f
C53 s2 p2 9.58e-21
C54 pb1 p1 0.063711f
C55 p3 s3/a_2_102# 0.011209f
C56 vdd pb3 0.001046f
C57 vdd s0 0.018789f
C58 s2/a_2_102# c2 0.007147f
C59 vdd s2/a_2_102# 4.83e-20
C60 vdd c2 0.007812f
C61 s3 s3/a_2_102# 0.001367f
C62 s2/a_2_102# p2 0.011209f
C63 vdd c3 0.007812f
C64 pb0 s0/d 0.073676f
C65 p2 c2 0.063714f
C66 s1 pb1 0.004481f
C67 s0/a_2_102# pb0 0.001655f
C68 vdd p2 0.002835f
C69 pb3 s3/a_2_102# 0.001655f
C70 s2/d pb2 0.073676f
C71 vdd c1 0.007812f
C72 s1/d s1/a_2_102# 0.009329f
C73 vdd s3/a_2_102# 4.83e-20
C74 s1/d p1 0.013782f
C75 p0 pb0 0.063711f
.ends

.subckt fig1i_pex da0 da1 da2 da3 db0 db1 db2 db3 dc0 clk so0 so1 so2 so3 cout vdd_ff
+ vdd_core gnd
Xrin dc0 da0 db0 da1 db1 da2 db2 da3 db3 clk c0 a0 b0 a1 b1 a2 b2 a3 b3 rin/fb3/m
+ rin/fb1/clki rin/fb3/mb rin/fa2/mb rin/fa1/s rin/fb1/clkb rin/fb0/s rin/fa2/clki
+ rin/fb2/clki rin/fa3/m rin/fb2/mb rin/fb2/m rin/fa2/clkb rin/fb2/clkb rin/fa3/clki
+ rin/fa0/s rin/fc0/sb rin/fb3/clki rin/fa3/mb rin/fb1/mb rin/fa3/clkb rin/fb3/clkb
+ rin/fa2/m vdd_ff rin/fc0/s gnd rin/fb1/m rin/fa0/sb regin
Xrout c4 s1 s2 s3 clk cout so0 so1 so2 so3 rout/fc4/clki rout/fs2/clkb rout/fs1/m
+ rout/fc4/clkb rout/fc4/m rout/fs0/clki rout/fs3/clkb rout/fs0/clkb rout/fs0/m rout/fs1/clki
+ vdd_ff gnd rout/fs1/clkb s0 regout
Xrcla c1 c4 rcla/xg30/a_57_102# rcla/xc4/a rcla/xt30/a_17_102# rcla/xg30/a_9_30# rcla/xc3/a_25_102#
+ rcla/xc4b/a_2_102# rcla/xg30/a_49_30# rcla/xg30/a_25_102# rcla/xc1/a_17_102# c2
+ rcla/xc2/a_17_102# rcla/xt30/a_25_102# tb2 rcla/xg30/y rcla/xg30/a_25_36# c0 rcla/xt30/y
+ rcla/xt30/a_9_102# rcla/xc2/a_41_102# rcla/xc3/a_17_102# gnd rcla/xg30/a_17_102#
+ c3 gb3 rcla/xc4b/a_9_42# gb2 tb3 rcla/xc3/a_57_102# gb1 vdd_core tb1 gb0 rcla/xc3/x0
+ tb0 cla
Xrpg gb0 gb1 gb2 tb1 tb3 p0 p1 pb0 pb2 rpg/p3/a_2_102# rpg/p0/a_2_102# rpg/t3/a_9_102#
+ rpg/t0/a_9_102# rpg/p1/a_9_42# rpg/p1/a_2_102# rpg/g2/a_9_36# rpg/t1/a_9_102# rpg/p2/a_9_42#
+ p3 tb0 pb1 gb3 b0 rpg/p2/a_2_102# rpg/g3/a_9_36# tb2 a0 pb3 b2 vdd_core a2 b1 rpg/t2/a_9_102#
+ rpg/p3/a_9_42# a1 p2 gnd b3 a3 rpg/g0/a_9_36# pg
Xrsum p0 p1 p3 pb1 s0 s1 s2 s3 rsum/s0/a_9_42# rsum/s2/a_25_42# rsum/s1/a_2_102# rsum/s1/a_9_42#
+ pb3 c1 c3 gnd rsum/s2/a_2_102# rsum/s2/a_9_42# rsum/s0/a_25_42# rsum/s0/d pb0 rsum/s2/d
+ rsum/s1/d pb2 vdd_core p2 rsum/s3/a_2_102# rsum/s3/d c0 rsum/s1/a_25_42# rsum/s0/a_2_102#
+ c2 sum
C0 rin/fa0/s a0 -8.37e-22
C1 tb2 c1 0.001894f
C2 gb3 p0 0.004425f
C3 clk da2 0.028492f
C4 gb3 b3 0.030357f
C5 tb3 pb0 0.004601f
C6 p2 c2 0.015193f
C7 vdd_core rsum/s1/d -4.01e-20
C8 rout/fs2/clkb s2 0.004883f
C9 pb1 vdd_core 0.080226f
C10 gb0 c4 2.75e-19
C11 a3 c0 1.64e-20
C12 rout/fc4/m c4 2.54e-19
C13 clk p0 0.004601f
C14 gb2 a2 1.47e-19
C15 vdd_core c2 0.05984f
C16 rcla/xc4b/a_2_102# c2 8.6e-20
C17 gb2 tb3 0.00479f
C18 pb2 pb0 0.06555f
C19 gb2 b2 0.030357f
C20 c2 s0 8.83e-19
C21 p0 c1 0.002391f
C22 b2 rpg/p3/a_9_42# 5.58e-20
C23 pb0 c3 0.004603f
C24 rcla/xt30/a_17_102# c1 0.001201f
C25 a2 p2 6.33e-20
C26 gb1 rcla/xc3/a_25_102# 0.00568f
C27 vdd_ff dc0 0.003116f
C28 clk c4 0.004542f
C29 tb3 p2 0.051662f
C30 tb0 c3 0.003001f
C31 b2 p2 0.002268f
C32 tb0 b0 0.005413f
C33 c4 rcla/xg30/y 0.001822f
C34 rout/fs1/clkb s1 3.64e-19
C35 c0 rpg/t0/a_9_102# 0.001499f
C36 a2 vdd_core 0.001713f
C37 gb2 c3 0.005273f
C38 clk rcla/xc3/a_57_102# 0.001429f
C39 rcla/xg30/a_57_102# c2 0.001149f
C40 c4 c1 7.48e-19
C41 tb2 p1 0.004947f
C42 vdd_core tb3 0.037097f
C43 b2 vdd_core 3.38e-19
C44 tb1 rcla/xc3/a_25_102# -9.35e-21
C45 gb1 gb0 -1.52e-19
C46 rsum/s2/d rsum/s2/a_2_102# -5.21e-20
C47 pb3 rsum/s3/a_2_102# 0.007417f
C48 rsum/s1/a_9_42# s1 6.93e-20
C49 p2 pb2 0.0379f
C50 vdd_core rsum/s3/d -4.01e-20
C51 rcla/xc3/a_57_102# c1 0.001168f
C52 vdd_core gnd 0.00309f
C53 c0 rpg/t2/a_9_102# 0.001499f
C54 p2 c3 0.004722f
C55 gnd s0 0.012259f
C56 vdd_core pb2 0.048923f
C57 a2 rpg/p2/a_2_102# 1.53e-20
C58 clk rin/fa2/clki 2.38e-19
C59 tb1 gb0 -5.07e-20
C60 gb3 gb1 0.015779f
C61 rcla/xc3/x0 tb1 9.45e-21
C62 rin/fb2/clkb b2 0.001664f
C63 vdd_core c3 0.076645f
C64 p0 p1 0.108328f
C65 vdd_core b0 0.003036f
C66 b2 rpg/p2/a_2_102# 0.001062f
C67 b3 p1 2.82e-19
C68 vdd_ff da2 0.003116f
C69 gb2 pb0 0.004542f
C70 rpg/g2/a_9_36# b1 2.45e-21
C71 rin/fb3/mb b3 3.04e-19
C72 clk gb1 0.004718f
C73 a3 tb3 0.001522f
C74 a3 b2 0.052585f
C75 tb1 gb3 0.005191f
C76 gb1 c1 0.001691f
C77 a3 gnd 0.003484f
C78 c0 a0 2.69e-19
C79 c4 rcla/xg30/a_9_30# 0.001623f
C80 rin/fb3/clki b3 3.49e-19
C81 rsum/s0/d rsum/s0/a_2_102# -3.8e-20
C82 clk tb1 0.004976f
C83 tb2 p0 0.009572f
C84 a3 pb2 5.5e-21
C85 rcla/xg30/a_57_102# c3 0.001201f
C86 vdd_core pb0 0.089891f
C87 tb1 c1 0.003206f
C88 s0 pb0 0.060134f
C89 c1 s1 2.75e-19
C90 rcla/xt30/a_9_102# c2 0.001203f
C91 b2 rpg/g3/a_9_36# 0.001429f
C92 tb0 vdd_core 0.019398f
C93 c0 gb0 0.009202f
C94 rcla/xc3/x0 c0 0.006015f
C95 gb2 vdd_core 0.027201f
C96 rout/fs0/m s0 2.54e-19
C97 c0 rsum/s0/a_2_102# 5.2e-21
C98 rsum/s0/d c1 0.002083f
C99 rcla/xc4/a c2 7.31e-19
C100 rpg/t2/a_9_102# tb3 9.82e-21
C101 gb0 rcla/xg30/a_25_102# -5.14e-20
C102 c0 gb3 0.069615f
C103 da0 vdd_ff 0.003116f
C104 rin/fa1/s a1 6.3e-22
C105 b1 p1 0.00227f
C106 rpg/t0/a_9_102# b0 1.2e-20
C107 a1 p0 0.012199f
C108 rcla/xc3/a_25_102# c2 0.00191f
C109 vdd_core p2 0.046951f
C110 vdd_ff db0 0.003116f
C111 rin/fa3/m a3 -1.26e-21
C112 pb3 rsum/s3/d 0.028102f
C113 clk c0 0.015413f
C114 c0 rcla/xg30/y -3.83e-20
C115 gb3 rcla/xg30/a_25_102# 0.003493f
C116 rsum/s3/d s3 -2.81e-20
C117 gnd s3 0.004638f
C118 pb2 pb3 0.051748f
C119 vdd_core s0 4.44e-19
C120 rpg/t3/a_9_102# p1 5.3e-19
C121 gb0 c2 0.005411f
C122 c0 c1 0.009977f
C123 pb1 rsum/s0/a_2_102# 1.86e-19
C124 vdd_ff db2 0.003116f
C125 rcla/xc3/x0 c2 0.001138f
C126 c2 rsum/s0/a_2_102# 0.001597f
C127 p1 s1 0.012515f
C128 clk rcla/xg30/a_25_102# 0.001577f
C129 clk rcla/xc2/a_17_102# 0.001651f
C130 gb1 tb2 0.004801f
C131 pb1 gb3 0.092745f
C132 rin/fb1/mb b1 3.04e-19
C133 rin/fa2/m a2 -1.26e-21
C134 a0 gnd 0.004444f
C135 rcla/xg30/a_25_102# c1 0.001702f
C136 rcla/xt30/a_9_102# c3 0.001456f
C137 gb3 c2 0.004484f
C138 rcla/xc2/a_17_102# c1 0.001711f
C139 a3 p2 0.012195f
C140 clk rcla/xt30/y 0.002072f
C141 clk pb1 0.004484f
C142 b3 p3 0.003449f
C143 a3 vdd_core 0.001713f
C144 tb1 tb2 0.00455f
C145 c1 rsum/s1/d 0.010387f
C146 clk c2 0.005342f
C147 b0 a0 0.010601f
C148 rcla/xg30/y c2 0.002299f
C149 rcla/xc4/a c3 1.83e-21
C150 rcla/xt30/y c1 0.002394f
C151 b1 p0 0.021794f
C152 rout/fs3/clkb s3 2.69e-19
C153 gb1 p0 0.004738f
C154 gb0 tb3 -1.01e-19
C155 c2 c1 0.267384f
C156 b1 a1 0.031272f
C157 c0 p1 0.009319f
C158 tb1 p0 0.009696f
C159 gb1 a1 2.14e-20
C160 gb3 tb3 0.011792f
C161 gb3 b2 9.76e-19
C162 rout/fs0/clki s0 3.95e-19
C163 rsum/s1/a_2_102# c1 2.6e-21
C164 rsum/s2/a_2_102# s2 0.002006f
C165 gb0 c3 2.6e-19
C166 clk a2 0.004601f
C167 gb0 b0 0.045534f
C168 b3 rpg/p3/a_2_102# 0.001062f
C169 c0 rcla/xg30/a_17_102# -7.61e-20
C170 gb1 c4 2.71e-19
C171 rsum/s0/a_2_102# c3 0.001612f
C172 clk tb3 0.006213f
C173 clk b2 0.004601f
C174 rcla/xt30/a_25_102# c1 0.001201f
C175 rpg/t1/a_9_102# p0 0.001487f
C176 gb3 pb2 0.117236f
C177 tb1 a1 0.003806f
C178 clk gnd 0.009039f
C179 p2 pb3 0.00926f
C180 tb3 c1 0.00161f
C181 p0 rsum/s0/d 0.038417f
C182 gb3 c3 0.004601f
C183 tb0 a0 1.89e-21
C184 rout/fs1/m s1 2.54e-19
C185 c0 tb2 0.022116f
C186 tb1 c4 2.71e-19
C187 rin/fb0/s b0 6.3e-22
C188 p1 rsum/s1/d 0.038417f
C189 vdd_core pb3 0.027399f
C190 rpg/t1/a_9_102# a1 2.05e-21
C191 rcla/xc2/a_41_102# c2 9e-21
C192 pb1 p1 0.038134f
C193 vdd_ff da1 0.003116f
C194 tb0 rcla/xc3/a_25_102# -1.4e-20
C195 tb1 rcla/xc3/a_57_102# 1.23e-20
C196 clk c3 0.011102f
C197 c2 rsum/s2/a_2_102# 4.33e-21
C198 rsum/s2/d s2 0.027435f
C199 rcla/xg30/y c3 0.001744f
C200 p1 c2 0.005921f
C201 vdd_core s3 0.001553f
C202 tb2 rcla/xg30/a_25_102# -4.68e-21
C203 pb0 rsum/s0/a_2_102# 0.006927f
C204 c1 c3 0.0034f
C205 rin/fb1/clkb b1 0.001664f
C206 clk rcla/xc3/a_17_102# 9.79e-19
C207 rcla/xg30/a_17_102# c2 9.61e-19
C208 gb1 b1 0.0159f
C209 c0 p0 0.065296f
C210 clk rin/fa2/clkb 4.84e-19
C211 tb0 gb0 0.029084f
C212 rcla/xc3/x0 tb0 -4.19e-22
C213 rin/fb2/m b2 -1.26e-21
C214 gb2 gb0 -1.01e-19
C215 rsum/s0/a_25_42# s0 0.002156f
C216 p1 rsum/s1/a_2_102# 0.001809f
C217 gb3 pb0 0.004484f
C218 vdd_core a0 6.21e-19
C219 rcla/xc3/a_17_102# c1 0.001921f
C220 b2 rpg/p2/a_9_42# 9.68e-20
C221 pb1 tb2 0.004484f
C222 tb2 c2 0.001887f
C223 rcla/xc4/a s0 1.09e-19
C224 vdd_ff so3 0.003452f
C225 c0 a1 2.69e-19
C226 tb1 b1 0.011205f
C227 a2 p1 0.012201f
C228 tb1 gb1 0.01048f
C229 tb0 gb3 0.004425f
C230 clk pb0 0.004601f
C231 gb2 gb3 0.004997f
C232 rsum/s2/d c2 0.009484f
C233 tb3 p1 0.004962f
C234 b2 p1 0.021687f
C235 c4 rcla/xg30/a_25_36# 4.49e-19
C236 vdd_ff cout 0.003452f
C237 clk rout/fs0/m 1.71e-19
C238 rin/fb3/clkb b3 0.001664f
C239 c1 pb0 0.004552f
C240 clk tb0 0.004976f
C241 pb1 p0 0.009026f
C242 gb1 rpg/t1/a_9_102# 7.85e-20
C243 gb0 vdd_core 0.017623f
C244 clk gb2 0.007698f
C245 rcla/xc3/x0 vdd_core -4.99e-21
C246 rout/fs0/clkb s0 3.63e-19
C247 pb2 rsum/s2/a_2_102# 0.006927f
C248 p1 pb2 0.086762f
C249 p0 c2 0.005908f
C250 tb0 c1 0.043738f
C251 gb3 p2 0.004562f
C252 a2 tb2 0.001256f
C253 gb2 c1 0.001597f
C254 rsum/s2/a_2_102# c3 0.001632f
C255 s0 rsum/s0/a_2_102# 0.002006f
C256 p1 c3 0.004603f
C257 p3 rsum/s3/a_2_102# 0.001809f
C258 rcla/xt30/a_17_102# c2 0.00121f
C259 tb2 tb3 0.033439f
C260 b2 tb2 0.005197f
C261 gb3 vdd_core 0.053665f
C262 clk p2 0.01097f
C263 rcla/xg30/a_17_102# c3 9.61e-19
C264 a1 rpg/p1/a_2_102# -4.68e-21
C265 p3 s2 0.011925f
C266 clk vdd_core 0.089347f
C267 c4 c2 2.14e-20
C268 clk rcla/xc4b/a_2_102# 7.68e-19
C269 c0 b1 2.69e-19
C270 a2 p0 2.66e-19
C271 vdd_ff db1 0.003116f
C272 c0 gb1 0.019534f
C273 clk s0 0.156171f
C274 pb2 rsum/s2/d 0.02776f
C275 tb2 c3 0.028302f
C276 vdd_core c1 0.040486f
C277 rcla/xg30/y s0 6.34e-21
C278 tb3 p0 0.004601f
C279 rcla/xc3/a_57_102# c2 0.001174f
C280 rcla/xc4b/a_2_102# c1 0.002186f
C281 b2 p0 2.66e-19
C282 b3 tb3 0.005719f
C283 b2 b3 0.037979f
C284 rin/fa3/mb a3 3.04e-19
C285 s0 c1 0.006688f
C286 pb3 s3 0.002211f
C287 rsum/s2/d c3 1.83e-21
C288 b3 gnd 0.003893f
C289 c0 rpg/t3/a_9_102# 2.7e-20
C290 gb3 rcla/xg30/a_57_102# -2.58e-36
C291 a3 gb3 1.47e-19
C292 c0 tb1 0.010601f
C293 clk rpg/p2/a_2_102# 3.12e-20
C294 p0 pb2 0.008909f
C295 rin/fc0/sb c0 -2.47e-21
C296 b3 pb2 5.5e-21
C297 gb2 p1 0.004562f
C298 rin/fa3/clki a3 3.49e-19
C299 p0 c3 0.004603f
C300 a1 gnd 0.018557f
C301 vdd_ff so2 0.003452f
C302 pb1 b1 7.64e-21
C303 gb0 rpg/t0/a_9_102# 0.002033f
C304 c0 rpg/t1/a_9_102# 0.001499f
C305 tb1 rcla/xg30/a_25_102# -9.35e-21
C306 rin/fb1/clki b1 3.49e-19
C307 rin/fa2/mb a2 3.04e-19
C308 tb2 pb0 0.004601f
C309 rcla/xg30/a_57_102# c1 0.001197f
C310 rcla/xt30/a_17_102# c3 0.00123f
C311 b1 rpg/p1/a_2_102# 0.001072f
C312 gb1 c2 0.00537f
C313 c0 rsum/s0/d 0.009424f
C314 c4 gnd 0.006942f
C315 p2 rsum/s2/a_2_102# 0.002391f
C316 clk rout/fs0/clki 4.64e-19
C317 s1 rsum/s1/d 0.027481f
C318 gb2 tb2 0.010281f
C319 rin/fa2/clki a2 3.49e-19
C320 tb1 c2 0.022713f
C321 vdd_core p1 0.0769f
C322 pb1 s1 0.060134f
C323 tb1 rpg/p1/a_2_102# 5.96e-19
C324 c2 s1 0.001026f
C325 p0 pb0 0.0379f
C326 p1 s0 0.011925f
C327 b2 p3 5.26e-20
C328 a2 b1 8.4e-22
C329 p3 rsum/s3/d 0.038417f
C330 rpg/g0/a_9_36# a0 4.62e-20
C331 b2 b1 7.73e-19
C332 gb2 p0 0.020237f
C333 c2 rsum/s0/d 1.15e-19
C334 rsum/s1/a_2_102# s1 0.002006f
C335 p3 pb2 0.04968f
C336 p2 rsum/s2/d 0.02385f
C337 b1 gnd 0.00972f
C338 clk rcla/xc4b/a_9_42# 0.003219f
C339 b3 rpg/p3/a_9_42# 0.001634f
C340 gb0 a0 0.012349f
C341 tb2 vdd_core 0.016836f
C342 c0 rcla/xg30/a_25_102# -5.14e-20
C343 p3 c3 0.010123f
C344 vdd_core rsum/s2/d -3.93e-20
C345 rpg/t3/a_9_102# tb3 0.001476f
C346 a3 p1 2.71e-19
C347 clk s3 1.41e-19
C348 p0 p2 0.01104f
C349 tb3 rpg/p3/a_2_102# 7.76e-19
C350 gb1 c3 0.005786f
C351 b3 p2 0.021679f
C352 pb1 c0 0.009143f
C353 gb2 c4 2.74e-19
C354 gnd s1 0.010584f
C355 rcla/xt30/a_9_102# c1 0.001201f
C356 tb2 rpg/p2/a_2_102# 7.76e-19
C357 c0 c2 0.009636f
C358 vdd_core p0 0.080364f
C359 tb0 rpg/p0/a_2_102# 2.08e-19
C360 b3 vdd_core 3.38e-19
C361 gb1 rcla/xc3/a_17_102# 4.45e-20
C362 rcla/xc3/x0 gb0 0.002674f
C363 rout/fc4/clki c4 3.95e-19
C364 rsum/s0/a_9_42# s0 6.93e-20
C365 c2 s2 3.02e-21
C366 p0 s0 0.012515f
C367 clk rcla/xc4/a 0.00118f
C368 tb1 c3 0.008884f
C369 vdd_ff so1 0.003452f
C370 rout/fs1/clki s1 3.95e-19
C371 pb1 rcla/xg30/a_25_102# 1.16e-19
C372 clk rcla/xc3/a_25_102# 0.001755f
C373 rcla/xg30/a_25_102# c2 0.00166f
C374 rcla/xc4/a c1 0.003124f
C375 b1 rpg/p1/a_9_42# 9.68e-20
C376 vdd_core a1 1.13e-20
C377 clk rin/fa2/m 1.72e-19
C378 gb3 gb0 0.069615f
C379 rin/fb2/mb b2 3.04e-19
C380 gb1 pb0 0.015582f
C381 rcla/xc3/a_25_102# c1 0.001686f
C382 pb1 rsum/s1/d 0.02776f
C383 c4 vdd_core 0.004874f
C384 rcla/xc4b/a_2_102# c4 6.48e-21
C385 clk rout/fs0/clkb 4.72e-19
C386 a2 c0 2.69e-19
C387 rsum/s0/d c3 9.17e-22
C388 c2 rsum/s1/d 1.17e-19
C389 rsum/s3/a_2_102# rsum/s3/d -3.8e-20
C390 clk gb0 0.004729f
C391 rcla/xt30/y c2 0.002853f
C392 c4 s0 0.043191f
C393 rpg/t2/a_9_102# p1 5.07e-19
C394 pb1 c2 0.004781f
C395 clk rcla/xc3/x0 2.58e-19
C396 gb0 rcla/xg30/y -3.83e-20
C397 c0 tb3 0.082294f
C398 c0 b2 2.69e-19
C399 a3 b3 0.115239f
C400 tb0 gb1 0.007885f
C401 rin/fb1/m b1 -1.26e-21
C402 rin/fb2/clki b2 3.49e-19
C403 gb2 gb1 0.004445f
C404 rsum/s2/a_25_42# s2 0.002156f
C405 tb1 pb0 0.004718f
C406 gb0 c1 0.050429f
C407 c0 gnd 0.003581f
C408 rcla/xc3/x0 c1 0.005545f
C409 c4 rcla/xg30/a_49_30# 0.0019f
C410 rin/fb3/m b3 -1.26e-21
C411 c1 rsum/s0/a_2_102# 0.002655f
C412 rsum/s1/a_2_102# rsum/s1/d -3.8e-20
C413 rsum/s3/a_2_102# c3 5.2e-21
C414 gnd s2 0.003819f
C415 p2 p3 0.00926f
C416 clk gb3 0.077968f
C417 c0 pb2 0.008909f
C418 pb1 rsum/s1/a_2_102# 0.007065f
C419 gb3 rcla/xg30/y 0.002142f
C420 tb1 tb0 0.008919f
C421 gb2 tb1 0.007605f
C422 rsum/s1/a_2_102# c2 0.001636f
C423 pb2 s2 0.060134f
C424 gb3 c1 0.005843f
C425 c0 c3 0.00461f
C426 vdd_core p3 0.024585f
C427 c0 b0 1.35e-19
C428 rsum/s0/d pb0 0.02776f
C429 s1 rsum/s1/a_25_42# 0.002156f
C430 clk rcla/xg30/y 0.004644f
C431 rcla/xt30/a_25_102# c2 0.00121f
C432 vdd_ff da3 0.003116f
C433 vdd_core b1 3.28e-19
C434 gb1 vdd_core 0.025651f
C435 pb1 tb3 0.007399f
C436 c0 rcla/xc3/a_17_102# 9.6e-20
C437 clk c1 0.004601f
C438 rcla/xg30/a_25_102# c3 0.001717f
C439 tb3 c2 0.001603f
C440 rcla/xg30/y c1 0.004311f
C441 rpg/t3/a_9_102# p2 0.001476f
C442 rpg/t2/a_9_102# p0 0.001476f
C443 tb1 vdd_core 0.01596f
C444 c3 rsum/s1/d 9.17e-22
C445 rout/fc4/clkb c4 3.64e-19
C446 rcla/xt30/y c3 0.001269f
C447 vdd_core s1 4.44e-19
C448 c0 pb0 0.01392f
C449 b3 pb3 6.53e-19
C450 rcla/xc1/a_17_102# c1 0.001373f
C451 pb1 c3 0.004603f
C452 vdd_ff so0 0.003452f
C453 a3 p3 6.28e-20
C454 c2 c3 0.246311f
C455 gb0 rcla/xg30/a_17_102# -7.61e-20
C456 a2 b2 0.172084f
C457 c0 tb0 0.009951f
C458 gb2 c0 0.009766f
C459 vdd_core rsum/s0/d -4.01e-20
C460 rcla/xc3/a_17_102# c2 0.001921f
C461 gb3 p1 0.004308f
C462 a2 gnd 0.005365f
C463 b2 tb3 0.001236f
C464 rin/fa3/clkb a3 0.001664f
C465 rsum/s1/a_2_102# c3 0.001612f
C466 s0 rsum/s0/d 0.027481f
C467 b2 gnd 0.009996f
C468 gb0 tb2 -1.01e-19
C469 gb3 rcla/xg30/a_17_102# 0.003808f
C470 rcla/xc2/a_17_102# tb0 1.09e-19
C471 rcla/xc3/x0 tb2 -5.07e-20
C472 gb2 rcla/xg30/a_25_102# 0.0011f
C473 clk p1 0.004601f
C474 tb3 pb2 0.004425f
C475 rcla/xt30/a_25_102# c3 0.00123f
C476 pb1 pb0 0.162779f
C477 b2 pb2 7.64e-21
C478 rcla/xc2/a_41_102# c1 0.001187f
C479 c0 p2 0.009202f
C480 a3 rpg/p3/a_2_102# 1.53e-20
C481 rin/fa0/sb a0 -2.47e-21
C482 c2 pb0 0.004662f
C483 s2 rsum/s2/a_9_42# 1.15e-20
C484 tb3 c3 0.014043f
C485 p1 c1 0.002161f
C486 p2 s2 0.012512f
C487 gb3 tb2 0.015303f
C488 c0 vdd_core 0.112335f
C489 clk vdd_ff 0.005624f
C490 c3 rsum/s3/d 0.009424f
C491 rin/fa2/clkb a2 0.001664f
C492 gb2 pb1 0.154757f
C493 b0 gnd 0.016578f
C494 rin/fc0/s c0 -8.37e-22
C495 rcla/xg30/a_17_102# c1 0.001913f
C496 vdd_core s2 4.44e-19
C497 tb0 c2 0.011439f
C498 c0 s0 2.19e-19
C499 rcla/xc4/a c4 0.017449f
C500 gb2 c2 0.0016f
C501 pb2 c3 0.004722f
C502 p0 rsum/s0/a_2_102# 0.001809f
C503 p3 pb3 0.148115f
C504 clk tb2 0.008661f
C505 vdd_ff db3 0.003116f
.ends

