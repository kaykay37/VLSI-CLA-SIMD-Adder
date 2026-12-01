// simd_adder8.v
// Karthik Karanam (2025102038), VLSI Design course project, Part III Q1
// SIMD-reconfigurable 8-bit adder: two instances of the same cla4 (CLA0 = low nibble,
// CLA1 = high nibble) and the carry-gating cell on the carry between them.
//   simd_mode = 0: {cout1, sum} = a + b + cin0              (one 8-bit add)
//   simd_mode = 1: {cout0, sum[3:0]} = a[3:0] + b[3:0] + cin0 and
//                  {cout1, sum[7:4]} = a[7:4] + b[7:4]       (two independent 4-bit adds)
// cout0 (the lane-0 carry) is brought out in both modes so lane 0 keeps its carry in mode 1.
`timescale 1ns/1ps
module simd_adder8 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin0,
    input  wire       simd_mode,
    output wire [7:0] sum,
    output wire       cout0,
    output wire       cout1
);
    wire cin1;

    cla4       cla0 (.a(a[3:0]), .b(b[3:0]), .cin(cin0), .sum(sum[3:0]), .cout(cout0));
    carry_gate gate (.cout0(cout0), .simd_mode(simd_mode), .cin1(cin1));
    cla4       cla1 (.a(a[7:4]), .b(b[7:4]), .cin(cin1), .sum(sum[7:4]), .cout(cout1));
endmodule
