// carry_gate.v
// Karthik Karanam (2025102038), VLSI Design course project, Part III Q1
// Carry-gating cell of the SIMD adder (Part II Q2): cin1 = cout0 AND NOT simd_mode.
// simd_mode = 0: the carry passes (one 8-bit add). simd_mode = 1: the carry is forced to 0.
`timescale 1ns/1ps
module carry_gate (
    input  wire cout0,
    input  wire simd_mode,
    output reg  cin1
);
    always @* begin
        if (simd_mode) cin1 = 1'b0;
        else           cin1 = cout0;
    end
endmodule
