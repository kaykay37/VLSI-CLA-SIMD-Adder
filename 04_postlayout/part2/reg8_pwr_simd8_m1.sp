* Karthik-2025102038 II.4b registered SIMD 8-bit block, post-layout: power sequence, SIMD_MODE = 1
* II.4b: the 8-bit fmax check and the 10-cycle power runs. 0->1 the worst transition, 2->3 the handout case
* (A = 0xFF, B = 0x00, cin0 0 -> 1), 4 all ones, 5 all zeros, 6..11 random (seed 2025102038). Power is averaged
* over clock edges 1..11 (10 whole cycles). The same A, B, cin0 for the baseline and both SIMD modes.
*   i :    0    1    2    3    4    5    6    7    8    9   10   11
*     A:   F0   B8   FF   FF   FF   00   B6   E4   A8   00   3E   E8
*     B:   00   0F   00   00   FF   00   D8   26   70   B2   72   37
*  cin0:    1    0    0    1    1    0    0    1    1    1    1    1
*  mode:    1    1    1    1    1    1    1    1    1    1    1    1
.include ../../01_tech/TSMC_180nm.txt
.include ../../02_spice/lib/common.sp
.include ../../03_magic/cells/dff_pex.sp
.include ../../03_magic/part2/simd8_pex.sp
.param T=2.5n TD=0.5n
Vff vdd_ff 0 1.8
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Vclk clk_src 0 PULSE(0 1.8 {TD} 50p 50p {T/2-50p} {T})
Va0 a0_src 0 PWL(0 0.0
+ {TD+1.5*T} 0.0 {TD+1.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0 )
Va1 a1_src 0 PWL(0 0.0
+ {TD+1.5*T} 0.0 {TD+1.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+5.5*T} 0.0 {TD+5.5*T+50p} 1.8
+ {TD+6.5*T} 1.8 {TD+6.5*T+50p} 0.0
+ {TD+9.5*T} 0.0 {TD+9.5*T+50p} 1.8
+ {TD+10.5*T} 1.8 {TD+10.5*T+50p} 0.0 )
Va2 a2_src 0 PWL(0 0.0
+ {TD+1.5*T} 0.0 {TD+1.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+5.5*T} 0.0 {TD+5.5*T+50p} 1.8
+ {TD+7.5*T} 1.8 {TD+7.5*T+50p} 0.0
+ {TD+9.5*T} 0.0 {TD+9.5*T+50p} 1.8
+ {TD+10.5*T} 1.8 {TD+10.5*T+50p} 0.0 )
Va3 a3_src 0 PWL(0 0.0
+ {TD+0.5*T} 0.0 {TD+0.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+7.5*T} 0.0 {TD+7.5*T+50p} 1.8
+ {TD+8.5*T} 1.8 {TD+8.5*T+50p} 0.0
+ {TD+9.5*T} 0.0 {TD+9.5*T+50p} 1.8 )
Va4 a4_src 0 PWL(0 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+5.5*T} 0.0 {TD+5.5*T+50p} 1.8
+ {TD+6.5*T} 1.8 {TD+6.5*T+50p} 0.0
+ {TD+9.5*T} 0.0 {TD+9.5*T+50p} 1.8
+ {TD+10.5*T} 1.8 {TD+10.5*T+50p} 0.0 )
Va5 a5_src 0 PWL(0 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+5.5*T} 0.0 {TD+5.5*T+50p} 1.8
+ {TD+8.5*T} 1.8 {TD+8.5*T+50p} 0.0
+ {TD+9.5*T} 0.0 {TD+9.5*T+50p} 1.8 )
Va6 a6_src 0 PWL(0 1.8
+ {TD+0.5*T} 1.8 {TD+0.5*T+50p} 0.0
+ {TD+1.5*T} 0.0 {TD+1.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+6.5*T} 0.0 {TD+6.5*T+50p} 1.8
+ {TD+7.5*T} 1.8 {TD+7.5*T+50p} 0.0
+ {TD+10.5*T} 0.0 {TD+10.5*T+50p} 1.8 )
Va7 a7_src 0 PWL(0 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+5.5*T} 0.0 {TD+5.5*T+50p} 1.8
+ {TD+8.5*T} 1.8 {TD+8.5*T+50p} 0.0
+ {TD+10.5*T} 0.0 {TD+10.5*T+50p} 1.8 )
Vb0 b0_src 0 PWL(0 0.0
+ {TD+0.5*T} 0.0 {TD+0.5*T+50p} 1.8
+ {TD+1.5*T} 1.8 {TD+1.5*T+50p} 0.0
+ {TD+3.5*T} 0.0 {TD+3.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+10.5*T} 0.0 {TD+10.5*T+50p} 1.8 )
Vb1 b1_src 0 PWL(0 0.0
+ {TD+0.5*T} 0.0 {TD+0.5*T+50p} 1.8
+ {TD+1.5*T} 1.8 {TD+1.5*T+50p} 0.0
+ {TD+3.5*T} 0.0 {TD+3.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+6.5*T} 0.0 {TD+6.5*T+50p} 1.8
+ {TD+7.5*T} 1.8 {TD+7.5*T+50p} 0.0
+ {TD+8.5*T} 0.0 {TD+8.5*T+50p} 1.8 )
Vb2 b2_src 0 PWL(0 0.0
+ {TD+0.5*T} 0.0 {TD+0.5*T+50p} 1.8
+ {TD+1.5*T} 1.8 {TD+1.5*T+50p} 0.0
+ {TD+3.5*T} 0.0 {TD+3.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+6.5*T} 0.0 {TD+6.5*T+50p} 1.8
+ {TD+7.5*T} 1.8 {TD+7.5*T+50p} 0.0
+ {TD+10.5*T} 0.0 {TD+10.5*T+50p} 1.8 )
Vb3 b3_src 0 PWL(0 0.0
+ {TD+0.5*T} 0.0 {TD+0.5*T+50p} 1.8
+ {TD+1.5*T} 1.8 {TD+1.5*T+50p} 0.0
+ {TD+3.5*T} 0.0 {TD+3.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+5.5*T} 0.0 {TD+5.5*T+50p} 1.8
+ {TD+6.5*T} 1.8 {TD+6.5*T+50p} 0.0 )
Vb4 b4_src 0 PWL(0 0.0
+ {TD+3.5*T} 0.0 {TD+3.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+5.5*T} 0.0 {TD+5.5*T+50p} 1.8
+ {TD+6.5*T} 1.8 {TD+6.5*T+50p} 0.0
+ {TD+7.5*T} 0.0 {TD+7.5*T+50p} 1.8 )
Vb5 b5_src 0 PWL(0 0.0
+ {TD+3.5*T} 0.0 {TD+3.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+6.5*T} 0.0 {TD+6.5*T+50p} 1.8 )
Vb6 b6_src 0 PWL(0 0.0
+ {TD+3.5*T} 0.0 {TD+3.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+5.5*T} 0.0 {TD+5.5*T+50p} 1.8
+ {TD+6.5*T} 1.8 {TD+6.5*T+50p} 0.0
+ {TD+7.5*T} 0.0 {TD+7.5*T+50p} 1.8
+ {TD+8.5*T} 1.8 {TD+8.5*T+50p} 0.0
+ {TD+9.5*T} 0.0 {TD+9.5*T+50p} 1.8
+ {TD+10.5*T} 1.8 {TD+10.5*T+50p} 0.0 )
Vb7 b7_src 0 PWL(0 0.0
+ {TD+3.5*T} 0.0 {TD+3.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+5.5*T} 0.0 {TD+5.5*T+50p} 1.8
+ {TD+6.5*T} 1.8 {TD+6.5*T+50p} 0.0
+ {TD+8.5*T} 0.0 {TD+8.5*T+50p} 1.8
+ {TD+9.5*T} 1.8 {TD+9.5*T+50p} 0.0 )
Vcin0 cin0_src 0 PWL(0 1.8
+ {TD+0.5*T} 1.8 {TD+0.5*T+50p} 0.0
+ {TD+2.5*T} 0.0 {TD+2.5*T+50p} 1.8
+ {TD+4.5*T} 1.8 {TD+4.5*T+50p} 0.0
+ {TD+6.5*T} 0.0 {TD+6.5*T+50p} 1.8 )
Vmode mode_src 0 PWL(0 1.8 )
.include reg8_simd8_core.sp
.tran 1p {TD+12.5*T} 0 2p
.end
