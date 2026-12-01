// cla4_top.v
// Karthik Karanam (2025102038), VLSI Design course project, Part III Q1/Q2
// Fig. 1(i) of the handout: a, b and c0 go through input D flip-flops (9 flops; c0 is registered
// All nine inputs (a, b, and c0) are registered for synchronous operation,
// the 4-bit CLA adds them, and sum and cout go through five output flip-flops.
// output D flip-flops (5 flops).
// Timing (Fig. 1(iii)): inputs set up before rising edge k are captured at edge k, and the
// result appears on sum_q / cout_q at edge k+1.
// en is a clock enable (tie to 1 for a plain clock). On the FPGA the registers run on the
// 100 MHz board clock and en pulses once per slow clock period.
`timescale 1ns/1ps
module cla4_top (
    input  wire       clk,
    input  wire       en,
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       c0,
    output reg  [3:0] sum_q  = 4'd0,
    output reg        cout_q = 1'b0
);
    reg  [3:0] a_q = 4'd0, b_q = 4'd0;   // input register (9 flops with c0_q)
    reg        c0_q = 1'b0;
    wire [3:0] s;
    wire       co;

    cla4 adder (.a(a_q), .b(b_q), .cin(c0_q), .sum(s), .cout(co));

    always @(posedge clk) begin
        if (en) begin
            a_q    <= a;
            b_q    <= b;
            c0_q   <= c0;
            sum_q  <= s;     // output register
            cout_q <= co;
        end
    end
endmodule
