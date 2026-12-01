// tb_simd8_exh.v
// Karthik Karanam (2025102038), Part III Q1: exhaustive self-checking test of simd_adder8.
// For simd_mode = 0 and 1, applies all 2^17 combinations of (cin0, a, b): 2 x 131072 vectors.
// Reference model:
//   mode 0: {cout1, sum} = a + b + cin0; cout0 = carry out of a[3:0] + b[3:0] + cin0
//   mode 1: {cout0, sum[3:0]} = a[3:0] + b[3:0] + cin0; {cout1, sum[7:4]} = a[7:4] + b[7:4]
// It also checks that the gated carry cin1 equals cout0 in mode 0 and 0 in mode 1.
`timescale 1ns/1ps
module tb_simd8_exh;
    reg  [7:0] a, b;
    reg        cin0, mode;
    wire [7:0] sum;
    wire       cout0, cout1;
    integer    i, m, errors, nvec, nerr_mode[0:1], nvec_mode[0:1];
    reg  [4:0] lo, hi;
    reg  [8:0] full;
    reg  [9:0] expv;   // {cout1, cout0, sum}

    simd_adder8 dut (.a(a), .b(b), .cin0(cin0), .simd_mode(mode),
                     .sum(sum), .cout0(cout0), .cout1(cout1));

    initial begin
        errors = 0; nvec = 0;
        nerr_mode[0] = 0; nerr_mode[1] = 0; nvec_mode[0] = 0; nvec_mode[1] = 0;
        for (m = 0; m < 2; m = m + 1) begin
            mode = m[0];
            for (i = 0; i < 131072; i = i + 1) begin
                {cin0, a, b} = i[16:0];
                #1;
                lo   = a[3:0] + b[3:0] + cin0;
                if (mode == 1'b0) begin
                    full = a + b + cin0;
                    expv = {full[8], lo[4], full[7:0]};
                end else begin
                    hi   = a[7:4] + b[7:4];
                    expv = {hi[4], lo[4], hi[3:0], lo[3:0]};
                end
                nvec = nvec + 1; nvec_mode[m] = nvec_mode[m] + 1;
                if ({cout1, cout0, sum} !== expv ||
                    dut.cin1 !== (mode ? 1'b0 : cout0)) begin
                    errors = errors + 1; nerr_mode[m] = nerr_mode[m] + 1;
                    if (errors <= 20)
                        $display("ERROR mode=%0d a=%h b=%h cin0=%b got cout1=%b cout0=%b sum=%h cin1=%b expected %b",
                                 mode, a, b, cin0, cout1, cout0, sum, dut.cin1, expv);
                end
                #1;
            end
        end
        $display("RESULT tb_simd8_exh: mode 0 %0d vectors %0d errors; mode 1 %0d vectors %0d errors",
                 nvec_mode[0], nerr_mode[0], nvec_mode[1], nerr_mode[1]);
        $display("RESULT tb_simd8_exh: %0d vectors in total, %0d errors", nvec, errors);
        $finish;
    end
endmodule
