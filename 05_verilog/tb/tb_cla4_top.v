// tb_cla4_top.v
// Karthik Karanam (2025102038), Part III Q1: self-checking test of the registered circuit
// of Fig. 1(i) (cla4_top), with the timing of Fig. 1(iii).
// a, b and c0 (all registered) change at the falling clock edge, i.e. they are ready
// before the rising edge k that captures them. At edge k+1 the result must be on sum_q / cout_q.
// Phase 1: 11 directed vectors (dumped to VCD for the waveform figure).
// Phase 2: all 512 combinations of (c0, a, b) in a scrambled order, index = (373*i + 101) mod
// 512 (a permutation because 373 is odd; the TB counts repeats to confirm it). Consecutive vectors differ in many bits.
`timescale 1ns/1ps
module tb_cla4_top;
    reg        clk = 0;
    reg  [3:0] a = 0, b = 0;
    reg        c0 = 0;
    wire [3:0] sum_q;
    wire       cout_q;
    integer    errors = 0, nchk = 0, i, idx;
    reg  [4:0] exp_next = 5'bx;   // result expected at the next rising edge
    reg        have_exp = 0;
    reg        seen [0:511];
    integer    dup = 0;

    always #5 clk = ~clk;   // 10 ns period, rising edges at 5, 15, 25, ...

    cla4_top dut (.clk(clk), .en(1'b1), .a(a), .b(b), .c0(c0), .sum_q(sum_q), .cout_q(cout_q));

    // one clock cycle per vector
    task cycle(input [3:0] ta, input [3:0] tb_, input tc, input verbose);
        begin
            @(negedge clk); a = ta; b = tb_; c0 = tc;   // inputs ready before the rising edge
            @(posedge clk); #1;
            if (have_exp) begin                   // check the vector launched one edge earlier
                nchk = nchk + 1;
                if ({cout_q, sum_q} !== exp_next) begin
                    errors = errors + 1;
                    $display("ERROR t=%0t got cout_q=%b sum_q=%b expected %b", $time, cout_q, sum_q, exp_next);
                end
            end
            exp_next = ta + tb_ + tc;
            have_exp = 1;
            if (verbose)
                $display("VEC edge_t=%0d a=%b b=%b c0=%b -> expected at next edge %b", $time - 1, ta, tb_, tc, exp_next);
        end
    endtask

    initial begin
        $dumpfile("cla4_top.vcd");
        $dumpvars(0, tb_cla4_top);
`ifdef POSTSYNTH
        #200;   // post-synthesis netlist: wait until Vivado's global set/reset (100 ns) has ended
`endif
        cycle(4'b0000, 4'b0000, 1'b0, 1);
        cycle(4'b1111, 4'b0000, 1'b0, 1);
        cycle(4'b1111, 4'b0000, 1'b1, 1);
        cycle(4'b1111, 4'b0000, 1'b0, 1);
        cycle(4'b1111, 4'b1111, 1'b1, 1);
        cycle(4'b0001, 4'b1111, 1'b0, 1);
        cycle(4'b1010, 4'b0101, 1'b0, 1);
        cycle(4'b0110, 4'b0011, 1'b1, 1);
        cycle(4'b1001, 4'b1100, 1'b1, 1);
        cycle(4'b0000, 4'b0000, 1'b0, 1);
        cycle(4'b0000, 4'b0000, 1'b0, 1);         // lets the last directed result reach the VCD
        $dumpoff;
        for (i = 0; i < 512; i = i + 1) begin
            idx = (373 * i + 101) & 511;
            if (seen[idx]) dup = dup + 1; seen[idx] = 1'b1;
            cycle(idx[7:4], idx[3:0], idx[8], 0);
        end
        cycle(4'b0000, 4'b0000, 1'b0, 0);         // flush: check the last vector
        $display("RESULT tb_cla4_top: %0d registered results checked (11 directed + all 512 combinations, %0d repeated indices), %0d errors", nchk, dup, errors);
        $finish;
    end
endmodule
