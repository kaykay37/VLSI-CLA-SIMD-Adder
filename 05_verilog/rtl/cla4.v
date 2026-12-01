// cla4.v
// Karthik Karanam (2025102038), VLSI Design course project, Part III Q1
// Behavioural 4-bit carry look-ahead adder.
//   p_i = a_i xor b_i,  g_i = a_i and b_i
//   every carry is written directly in terms of p, g and cin (two-level look-ahead),
//   so no carry depends on the carry before it
//   s_i = p_i xor c_i
`timescale 1ns/1ps
module cla4 (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output reg  [3:0] sum,
    output reg        cout
);
    reg [3:0] p, g;   // propagate and generate (P/G block)
    reg [4:0] c;      // c[0] = cin, c[4] = carry out (carry look-ahead block)

    always @* begin
        // P/G block
        p = a ^ b;
        g = a & b;

        // carry look-ahead block
        c[0] = cin;
        c[1] = g[0] | (p[0] & cin);
        c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & cin);
        c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & cin);
        c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0])
                    | (p[3] & p[2] & p[1] & p[0] & cin);

        // sum block
        sum  = p ^ c[3:0];
        cout = c[4];
    end
endmodule
