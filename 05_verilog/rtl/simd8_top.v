// simd8_top.v
// Karthik Karanam (2025102038), VLSI Design course project, Part III Q2
// Registered wrapper of the SIMD adder in the same style as Fig. 1(i): a, b, cin0 and simd_mode
// are registered (cin0 like C0 in Part I; simd_mode too, so the mode switches cleanly at a
// clock edge), and sum, cout0 and cout1 are registered. One clock of latency from the
// input register to the output register. en is a clock enable (tie to 1 for a plain clock).
`timescale 1ns/1ps
module simd8_top (
    input  wire       clk,
    input  wire       en,
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin0,
    input  wire       simd_mode,
    output reg  [7:0] sum_q   = 8'd0,
    output reg        cout0_q = 1'b0,
    output reg        cout1_q = 1'b0
);
    reg  [7:0] a_q = 8'd0, b_q = 8'd0;
    reg        cin0_q = 1'b0, mode_q = 1'b0;
    wire [7:0] s;
    wire       c0o, c1o;

    simd_adder8 adder (.a(a_q), .b(b_q), .cin0(cin0_q), .simd_mode(mode_q),
                       .sum(s), .cout0(c0o), .cout1(c1o));

    always @(posedge clk) begin
        if (en) begin
            a_q     <= a;
            b_q     <= b;
            cin0_q  <= cin0;
            mode_q  <= simd_mode;
            sum_q   <= s;
            cout0_q <= c0o;
            cout1_q <= c1o;
        end
    end
endmodule
