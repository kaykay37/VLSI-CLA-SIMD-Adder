// tb_simd8_dir.v
// Karthik Karanam (2025102038), Part III Q1: directed test of simd_adder8 for readable
// waveforms: worst-case 8-bit carry, effect of SIMD_MODE on the inter-block carry, and lane
// independence. One vector every 10 ns, self-checked against the reference model.
`timescale 1ns/1ps
module tb_simd8_dir;
    reg  [7:0] a = 0, b = 0;
    reg        cin0 = 0, mode = 0;
    wire [7:0] sum;
    wire       cout0, cout1;
    integer    errors = 0, nvec = 0;
    reg  [4:0] lo, hi;
    reg  [8:0] full;
    reg  [9:0] expv;

    simd_adder8 dut (.a(a), .b(b), .cin0(cin0), .simd_mode(mode),
                     .sum(sum), .cout0(cout0), .cout1(cout1));

    task apply(input [7:0] ta, input [7:0] tb_, input tc, input tm, input [8*44:1] what);
        begin
            a = ta; b = tb_; cin0 = tc; mode = tm;
            #5;
            lo = ta[3:0] + tb_[3:0] + tc;
            if (!tm) begin full = ta + tb_ + tc; expv = {full[8], lo[4], full[7:0]}; end
            else     begin hi = ta[7:4] + tb_[7:4]; expv = {hi[4], lo[4], hi[3:0], lo[3:0]}; end
            nvec = nvec + 1;
            $display("VEC t=%0d mode=%b a=%h b=%h cin0=%b sum=%h cout0=%b cout1=%b expected={%b,%b,%h} %s | %0s",
                     $time - 5, mode, a, b, cin0, sum, cout0, cout1, expv[9], expv[8], expv[7:0],
                     ({cout1, cout0, sum} === expv) ? "ok" : "MISMATCH", what);
            if ({cout1, cout0, sum} !== expv) errors = errors + 1;
            #5;
        end
    endtask

    initial begin
        $dumpfile("simd8_dir.vcd");
        $dumpvars(0, tb_simd8_dir);
        apply(8'hFF, 8'h00, 1'b0, 1'b0, "mode 0, FF + 00, cin0 = 0");
        apply(8'hFF, 8'h00, 1'b1, 1'b0, "mode 0 worst case: cin0 0->1, S7 flips");
        apply(8'hFF, 8'h00, 1'b1, 1'b1, "same inputs, mode 1: carry blocked");
        apply(8'h0F, 8'h01, 1'b0, 1'b0, "0F + 01, mode 0: S4 = 1");
        apply(8'h0F, 8'h01, 1'b0, 1'b1, "0F + 01, mode 1: S4 = 0");
        apply(8'h3F, 8'h41, 1'b0, 1'b0, "3F + 41 = 80 in mode 0");
        apply(8'h3F, 8'h41, 1'b0, 1'b1, "mode 1: 3+4 = 7 and F+1 = 0, cout0 = 1");
        apply(8'hA5, 8'h5A, 1'b1, 1'b0, "A5 + 5A + 1 = 100 in mode 0");
        apply(8'hA5, 8'h5A, 1'b1, 1'b1, "mode 1: A+5 = F and 5+A+1 = 10");
        apply(8'hFF, 8'hFF, 1'b1, 1'b1, "mode 1: both lanes overflow");
        $display("RESULT tb_simd8_dir: %0d vectors, %0d errors", nvec, errors);
        $finish;
    end
endmodule
