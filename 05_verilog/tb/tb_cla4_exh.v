// tb_cla4_exh.v
// Karthik Karanam (2025102038), Part III Q1: exhaustive self-checking test of cla4.
// Applies all 2^9 = 512 combinations of (cin, a, b). For each one it checks sum and cout
// against the reference a + b + cin, and also checks every internal carry c1..c4 against
// the carry of the corresponding lower-bit sum, so each look-ahead equation is tested.
`timescale 1ns/1ps
module tb_cla4_exh;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum;
    wire       cout;
    integer    i, k, errors, nvec;
    reg  [4:0] ref_sum;
    reg  [4:0] ref_c;   // ref_c[k] = carry into bit k
    reg  [4:0] part;

    cla4 dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        errors = 0; nvec = 0;
        for (i = 0; i < 512; i = i + 1) begin
            {cin, a, b} = i[8:0];
            #1;
            ref_sum = a + b + cin;
            for (k = 0; k <= 4; k = k + 1) begin
                part     = (a & ((5'd1 << k) - 1)) + (b & ((5'd1 << k) - 1)) + cin;
                ref_c[k] = part[k];
            end
            nvec = nvec + 1;
            if ({cout, sum} !== ref_sum) begin
                errors = errors + 1;
                $display("ERROR sum: a=%b b=%b cin=%b got cout=%b sum=%b expected %b",
                         a, b, cin, cout, sum, ref_sum);
            end
            if (dut.c !== ref_c) begin
                errors = errors + 1;
                $display("ERROR carries: a=%b b=%b cin=%b got c=%b expected %b",
                         a, b, cin, dut.c, ref_c);
            end
            #9;
        end
        $display("RESULT tb_cla4_exh: %0d vectors (all combinations of cin, a, b), %0d errors", nvec, errors);
        $finish;
    end
endmodule
