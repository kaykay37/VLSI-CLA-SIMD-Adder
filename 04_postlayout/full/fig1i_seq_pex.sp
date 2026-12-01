* Karthik-2025102038 I.8 full circuit of Fig. 1(i), post-layout (extracted full layout, I.8c/I.10/I.11): 24-vector sequence
* Vector i (a, b, c0) is applied to the input DFF D pins half a period before clock edge i
* (edge i at TD + i*T), captured at edge i, added during the cycle, captured by the output
* DFFs at edge i+1, so it appears on so[3:0], cout one cycle after it was captured (Fig. 1(iii)).
* Sequence: the I.6b sequence of fig1i_func_*.sp with vectors 0 and 1 replaced, so that the
* first transition is the post-layout worst case 33 -> 496 (tpd 716.01 ps to C4 at the
* worst clock phase). Its start state comes from the DC operating point, as in the delay sweeps.
*   i :  0    1    2    3    4    5    6    7    8    9   10   11   12   13   14   15   16   17   18   19   20   21   22   23
*   a : 0000 1000 1111 1111 1111 1111 0000 0000 0100 1010 0110 1001 0011 1100 0101 1110 0001 1011 1111 1011 0000 0000 0001 1000
*   b : 0001 1111 0000 0000 0000 1111 0000 0100 0100 0101 0011 0111 1100 1010 1011 0001 0001 0001 0001 0110 1111 0000 0000 1111
*   c0:  1    0    0    1    0    1    0    1    1    0    1    0    1    0    1    1    0    0    0    1    1    0    0    0
* 0->1 is 33 -> 496 (a=0000 b=0001 c0=1 -> a=1000 b=1111 c0=0, C4 rises), 2->3 the handout case
* (a = 1111, b = 0000, c0 0->1), 5 all ones, 6 all zeros, 7->8 and 17->18 two slow single-input
* changes of the sizing critical set, 22->23 = 2 -> 496 (the schematic worst case, the post-layout
* critical cycle of the I.6b sequence); the rest are random. Every output rises and falls.
.include ../../01_tech/TSMC_180nm.txt
.include ../../02_spice/lib/common.sp
.include ../../03_magic/top/fig1i_pex.sp
.param T=2n TD=0.5n
Vff vdd_ff 0 1.8
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Vclk clk_src 0 PULSE(0 1.8 {TD} 50p 50p {T/2-50p} {T})
Va0 a0_src 0 PWL(0 0.0
+ {TD+1.5*T} 0.0 {TD+1.5*T+50p} 1.8
+ {TD+5.5*T} 1.8 {TD+5.5*T+50p} 0.0
+ {TD+10.5*T} 0.0 {TD+10.5*T+50p} 1.8
+ {TD+12.5*T} 1.8 {TD+12.5*T+50p} 0.0
+ {TD+13.5*T} 0.0 {TD+13.5*T+50p} 1.8
+ {TD+14.5*T} 1.8 {TD+14.5*T+50p} 0.0
+ {TD+15.5*T} 0.0 {TD+15.5*T+50p} 1.8
+ {TD+19.5*T} 1.8 {TD+19.5*T+50p} 0.0
+ {TD+21.5*T} 0.0 {TD+21.5*T+50p} 1.8
+ {TD+22.5*T} 1.8 {TD+22.5*T+50p} 0.0 )
Va1 a1_src 0 PWL(0 0.0
+ {TD+1.5*T} 0.0 {TD+1.5*T+50p} 1.8
+ {TD+5.5*T} 1.8 {TD+5.5*T+50p} 0.0
+ {TD+8.5*T} 0.0 {TD+8.5*T+50p} 1.8
+ {TD+10.5*T} 1.8 {TD+10.5*T+50p} 0.0
+ {TD+11.5*T} 0.0 {TD+11.5*T+50p} 1.8
+ {TD+12.5*T} 1.8 {TD+12.5*T+50p} 0.0
+ {TD+14.5*T} 0.0 {TD+14.5*T+50p} 1.8
+ {TD+15.5*T} 1.8 {TD+15.5*T+50p} 0.0
+ {TD+16.5*T} 0.0 {TD+16.5*T+50p} 1.8
+ {TD+19.5*T} 1.8 {TD+19.5*T+50p} 0.0 )
Va2 a2_src 0 PWL(0 0.0
+ {TD+1.5*T} 0.0 {TD+1.5*T+50p} 1.8
+ {TD+5.5*T} 1.8 {TD+5.5*T+50p} 0.0
+ {TD+7.5*T} 0.0 {TD+7.5*T+50p} 1.8
+ {TD+8.5*T} 1.8 {TD+8.5*T+50p} 0.0
+ {TD+9.5*T} 0.0 {TD+9.5*T+50p} 1.8
+ {TD+10.5*T} 1.8 {TD+10.5*T+50p} 0.0
+ {TD+12.5*T} 0.0 {TD+12.5*T+50p} 1.8
+ {TD+15.5*T} 1.8 {TD+15.5*T+50p} 0.0
+ {TD+17.5*T} 0.0 {TD+17.5*T+50p} 1.8
+ {TD+18.5*T} 1.8 {TD+18.5*T+50p} 0.0 )
Va3 a3_src 0 PWL(0 0.0
+ {TD+0.5*T} 0.0 {TD+0.5*T+50p} 1.8
+ {TD+5.5*T} 1.8 {TD+5.5*T+50p} 0.0
+ {TD+8.5*T} 0.0 {TD+8.5*T+50p} 1.8
+ {TD+9.5*T} 1.8 {TD+9.5*T+50p} 0.0
+ {TD+10.5*T} 0.0 {TD+10.5*T+50p} 1.8
+ {TD+11.5*T} 1.8 {TD+11.5*T+50p} 0.0
+ {TD+12.5*T} 0.0 {TD+12.5*T+50p} 1.8
+ {TD+13.5*T} 1.8 {TD+13.5*T+50p} 0.0
+ {TD+14.5*T} 0.0 {TD+14.5*T+50p} 1.8
+ {TD+15.5*T} 1.8 {TD+15.5*T+50p} 0.0
+ {TD+16.5*T} 0.0 {TD+16.5*T+50p} 1.8
+ {TD+19.5*T} 1.8 {TD+19.5*T+50p} 0.0
+ {TD+22.5*T} 0.0 {TD+22.5*T+50p} 1.8 )
Vb0 b0_src 0 PWL(0 1.8
+ {TD+1.5*T} 1.8 {TD+1.5*T+50p} 0.0
+ {TD+4.5*T} 0.0 {TD+4.5*T+50p} 1.8
+ {TD+5.5*T} 1.8 {TD+5.5*T+50p} 0.0
+ {TD+8.5*T} 0.0 {TD+8.5*T+50p} 1.8
+ {TD+11.5*T} 1.8 {TD+11.5*T+50p} 0.0
+ {TD+13.5*T} 0.0 {TD+13.5*T+50p} 1.8
+ {TD+18.5*T} 1.8 {TD+18.5*T+50p} 0.0
+ {TD+19.5*T} 0.0 {TD+19.5*T+50p} 1.8
+ {TD+20.5*T} 1.8 {TD+20.5*T+50p} 0.0
+ {TD+22.5*T} 0.0 {TD+22.5*T+50p} 1.8 )
Vb1 b1_src 0 PWL(0 0.0
+ {TD+0.5*T} 0.0 {TD+0.5*T+50p} 1.8
+ {TD+1.5*T} 1.8 {TD+1.5*T+50p} 0.0
+ {TD+4.5*T} 0.0 {TD+4.5*T+50p} 1.8
+ {TD+5.5*T} 1.8 {TD+5.5*T+50p} 0.0
+ {TD+9.5*T} 0.0 {TD+9.5*T+50p} 1.8
+ {TD+11.5*T} 1.8 {TD+11.5*T+50p} 0.0
+ {TD+12.5*T} 0.0 {TD+12.5*T+50p} 1.8
+ {TD+14.5*T} 1.8 {TD+14.5*T+50p} 0.0
+ {TD+18.5*T} 0.0 {TD+18.5*T+50p} 1.8
+ {TD+20.5*T} 1.8 {TD+20.5*T+50p} 0.0
+ {TD+22.5*T} 0.0 {TD+22.5*T+50p} 1.8 )
Vb2 b2_src 0 PWL(0 0.0
+ {TD+0.5*T} 0.0 {TD+0.5*T+50p} 1.8
+ {TD+1.5*T} 1.8 {TD+1.5*T+50p} 0.0
+ {TD+4.5*T} 0.0 {TD+4.5*T+50p} 1.8
+ {TD+5.5*T} 1.8 {TD+5.5*T+50p} 0.0
+ {TD+6.5*T} 0.0 {TD+6.5*T+50p} 1.8
+ {TD+9.5*T} 1.8 {TD+9.5*T+50p} 0.0
+ {TD+10.5*T} 0.0 {TD+10.5*T+50p} 1.8
+ {TD+12.5*T} 1.8 {TD+12.5*T+50p} 0.0
+ {TD+18.5*T} 0.0 {TD+18.5*T+50p} 1.8
+ {TD+20.5*T} 1.8 {TD+20.5*T+50p} 0.0
+ {TD+22.5*T} 0.0 {TD+22.5*T+50p} 1.8 )
Vb3 b3_src 0 PWL(0 0.0
+ {TD+0.5*T} 0.0 {TD+0.5*T+50p} 1.8
+ {TD+1.5*T} 1.8 {TD+1.5*T+50p} 0.0
+ {TD+4.5*T} 0.0 {TD+4.5*T+50p} 1.8
+ {TD+5.5*T} 1.8 {TD+5.5*T+50p} 0.0
+ {TD+11.5*T} 0.0 {TD+11.5*T+50p} 1.8
+ {TD+14.5*T} 1.8 {TD+14.5*T+50p} 0.0
+ {TD+19.5*T} 0.0 {TD+19.5*T+50p} 1.8
+ {TD+20.5*T} 1.8 {TD+20.5*T+50p} 0.0
+ {TD+22.5*T} 0.0 {TD+22.5*T+50p} 1.8 )
Vc0 c0_src 0 PWL(0 1.8
+ {TD+0.5*T} 1.8 {TD+0.5*T+50p} 0.0
+ {TD+2.5*T} 0.0 {TD+2.5*T+50p} 1.8
+ {TD+3.5*T} 1.8 {TD+3.5*T+50p} 0.0
+ {TD+4.5*T} 0.0 {TD+4.5*T+50p} 1.8
+ {TD+5.5*T} 1.8 {TD+5.5*T+50p} 0.0
+ {TD+6.5*T} 0.0 {TD+6.5*T+50p} 1.8
+ {TD+8.5*T} 1.8 {TD+8.5*T+50p} 0.0
+ {TD+9.5*T} 0.0 {TD+9.5*T+50p} 1.8
+ {TD+10.5*T} 1.8 {TD+10.5*T+50p} 0.0
+ {TD+11.5*T} 0.0 {TD+11.5*T+50p} 1.8
+ {TD+12.5*T} 1.8 {TD+12.5*T+50p} 0.0
+ {TD+13.5*T} 0.0 {TD+13.5*T+50p} 1.8
+ {TD+15.5*T} 1.8 {TD+15.5*T+50p} 0.0
+ {TD+18.5*T} 0.0 {TD+18.5*T+50p} 1.8
+ {TD+20.5*T} 1.8 {TD+20.5*T+50p} 0.0 )
.include core_pex.sp
.tran 1p {TD+25.2*T} 0 2p
.end
