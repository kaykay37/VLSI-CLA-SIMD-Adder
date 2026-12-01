* Karthik-2025102038 I.6b full circuit of Fig. 1(i): functional simulation with 24 vectors
* Vector i (a, b, c0) is applied to the input DFF D pins half a period before clock edge i
* (edge i at TD + i*T), captured at edge i, added during the cycle, captured by the output
* DFFs at edge i+1, so it appears on so[3:0], cout one cycle after it was captured (Fig. 1(iii)).
*   i :  0    1    2    3    4    5    6    7    8    9   10   11   12   13   14   15   16   17   18   19   20   21   22   23
*   a : 0000 1100 1111 1111 1111 1111 0000 0000 0100 1010 0110 1001 0011 1100 0101 1110 0001 1011 1111 1011 0000 0000 0001 1000
*   b : 0000 1111 0000 0000 0000 1111 0000 0100 0100 0101 0011 0111 1100 1010 1011 0001 0001 0001 0001 0110 1111 0000 0000 1111
*   c0:  0    0    0    1    0    1    0    1    1    0    1    0    1    0    1    1    0    0    0    1    1    0    0    0
* 0->1 is the transition with the longest clock-to-last-output found by the worst-case search
* (861.7 ps to S3). It is the first transition so that, as in the delay sweeps, its start state
* comes from the DC operating point (internal stack nodes discharged, the slowest history).
* 2->3 is the handout's case (a = 1111, b = 0000, c0 0->1), 5 is all ones, 6 all zeros,
* 7->8 (a2 rises with b2 = 1) and 17->18 (a2 rises) are two slow single-input changes (to S3 and
* C4) from the sizing critical set, 22->23 is the slowest transition found (619.4 ps to C4,
* logs/p2/worst_case_summary.txt); the rest are random. Every output rises and falls several times.
.include ../../01_tech/TSMC_180nm.txt
.include ../lib/common.sp
.include ../lib/dff.sp
.include ../lib/gates.sp
.include ../lib/pg.sp
.include ../lib/cla.sp
.include ../lib/sum.sp
.include ../lib/cla4.sp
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
+ {TD+0.5*T} 0.0 {TD+0.5*T+50p} 1.8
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
Vb0 b0_src 0 PWL(0 0.0
+ {TD+0.5*T} 0.0 {TD+0.5*T+50p} 1.8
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
Vc0 c0_src 0 PWL(0 0.0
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
.include fig1i_core.sp
.tran 1p {TD+25.2*T} 0 2p
.end
