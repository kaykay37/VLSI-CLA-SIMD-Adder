// tb_cla4_dir.v
// Karthik Karanam (2025102038), Part III Q1: directed test of cla4 for readable waveforms.
// One vector every 10 ns, self-checked against a + b + cin. Each vector is printed with its
// purpose so the waveform figure can be annotated from this log.
`timescale 1ns/1ps
module tb_cla4_dir;
    reg  [3:0] a = 0, b = 0;
    reg        cin = 0;
    wire [3:0] sum;
    wire       cout;
    integer    errors = 0, nvec = 0;
    reg  [4:0] ref_sum;

    cla4 dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    task apply(input [3:0] ta, input [3:0] tb_, input tc, input [8*40:1] what);
        begin
            a = ta; b = tb_; cin = tc;
            #5;
            ref_sum = ta + tb_ + tc;
            nvec = nvec + 1;
            $display("VEC t=%0d a=%b b=%b cin=%b sum=%b cout=%b expected=%b %s | %0s",
                     $time - 5, a, b, cin, sum, cout, ref_sum,
                     ({cout, sum} === ref_sum) ? "ok" : "MISMATCH", what);
            if ({cout, sum} !== ref_sum) errors = errors + 1;
            #5;
        end
    endtask

    initial begin
        $dumpfile("cla4_dir.vcd");
        $dumpvars(0, tb_cla4_dir);
        apply(4'b0000, 4'b0000, 1'b0, "all zeros");
        apply(4'b1111, 4'b0000, 1'b0, "all propagate, c0 = 0");
        apply(4'b1111, 4'b0000, 1'b1, "worst case: c0 0->1, S 1111->0000");
        apply(4'b1111, 4'b0000, 1'b0, "c0 1->0, S 0000->1111");
        apply(4'b1111, 4'b1111, 1'b1, "all ones");
        apply(4'b0001, 4'b1111, 1'b0, "g0 propagates to c4");
        apply(4'b1010, 4'b0101, 1'b0, "alternating bits, no carry");
        apply(4'b0110, 4'b0011, 1'b1, "6 + 3 + 1 = 10");
        apply(4'b1001, 4'b1100, 1'b1, "9 + 12 + 1 = 22");
        $display("RESULT tb_cla4_dir: %0d vectors, %0d errors", nvec, errors);
        $finish;
    end
endmodule
