// tb_simd8_top.v
// Karthik Karanam (2025102038), Part III Q1: self-checking test of the registered SIMD adder
// (simd8_top). Same timing as tb_cla4_top: a, b, cin0 and simd_mode (all registered) change at
// the falling edge before the capturing rising edge, result checked at the next rising edge.
// Phase 1: 11 directed vectors (VCD). Phase 2: all 2^18 combinations of
// (simd_mode, cin0, a, b) in a scrambled order, index = (40503*i + 12345) mod 2^18; the TB counts
// repeats to confirm that every combination is applied exactly once, so the
// mode also switches between random neighbouring vectors.
`timescale 1ns/1ps
module tb_simd8_top;
    reg        clk = 0;
    reg  [7:0] a = 0, b = 0;
    reg        cin0 = 0, mode = 0;
    wire [7:0] sum_q;
    wire       cout0_q, cout1_q;
    integer    errors = 0, nchk = 0, i, idx, nmode1 = 0;
    reg  [9:0] exp_next;
    reg        have_exp = 0;
    reg        seen [0:262143];
    integer    dup = 0;
    reg  [4:0] lo, hi;
    reg  [8:0] full;

    always #5 clk = ~clk;

    simd8_top dut (.clk(clk), .en(1'b1), .a(a), .b(b), .cin0(cin0), .simd_mode(mode),
                   .sum_q(sum_q), .cout0_q(cout0_q), .cout1_q(cout1_q));

    task cycle(input [7:0] ta, input [7:0] tb_, input tc, input tm, input verbose);
        begin
            @(negedge clk); a = ta; b = tb_; cin0 = tc; mode = tm;
            @(posedge clk); #1;
            if (have_exp) begin
                nchk = nchk + 1;
                if ({cout1_q, cout0_q, sum_q} !== exp_next) begin
                    errors = errors + 1;
                    if (errors <= 20)
                        $display("ERROR t=%0t got cout1=%b cout0=%b sum=%h expected %b", $time, cout1_q, cout0_q, sum_q, exp_next);
                end
            end
            lo = ta[3:0] + tb_[3:0] + tc;
            if (!tm) begin full = ta + tb_ + tc; exp_next = {full[8], lo[4], full[7:0]}; end
            else     begin hi = ta[7:4] + tb_[7:4]; exp_next = {hi[4], lo[4], hi[3:0], lo[3:0]}; end
            have_exp = 1;
            if (verbose)
                $display("VEC edge_t=%0d mode=%b a=%h b=%h cin0=%b -> expected at next edge {cout1,cout0,sum}={%b,%b,%h}",
                         $time - 1, tm, ta, tb_, tc, exp_next[9], exp_next[8], exp_next[7:0]);
        end
    endtask

    initial begin
        $dumpfile("simd8_top.vcd");
        $dumpvars(0, tb_simd8_top);
`ifdef POSTSYNTH
        #200;   // post-synthesis netlist: wait until Vivado's global set/reset (100 ns) has ended
`endif
        cycle(8'hFF, 8'h00, 1'b0, 1'b0, 1);
        cycle(8'hFF, 8'h00, 1'b1, 1'b0, 1);
        cycle(8'hFF, 8'h00, 1'b1, 1'b1, 1);
        cycle(8'h0F, 8'h01, 1'b0, 1'b0, 1);
        cycle(8'h0F, 8'h01, 1'b0, 1'b1, 1);
        cycle(8'h3F, 8'h41, 1'b0, 1'b0, 1);
        cycle(8'h3F, 8'h41, 1'b0, 1'b1, 1);
        cycle(8'hA5, 8'h5A, 1'b1, 1'b0, 1);
        cycle(8'hA5, 8'h5A, 1'b1, 1'b1, 1);
        cycle(8'h00, 8'h00, 1'b0, 1'b0, 1);
        cycle(8'h00, 8'h00, 1'b0, 1'b0, 1);   // lets the last directed result reach the VCD
        $dumpoff;
        for (i = 0; i < 262144; i = i + 1) begin
            idx = (40503 * i + 12345) & 262143;   // = mod 2^18 (bitwise, no overflow issue)
            if (seen[idx]) dup = dup + 1; seen[idx] = 1'b1;
            if (idx[17]) nmode1 = nmode1 + 1;
            cycle(idx[15:8], idx[7:0], idx[16], idx[17], 0);
        end
        cycle(8'h00, 8'h00, 1'b0, 1'b0, 0);
        $display("RESULT tb_simd8_top: %0d registered results checked (11 directed + all 262144 combinations of mode, cin0, a, b; %0d in mode 1, %0d repeated indices), %0d errors", nchk, nmode1, dup, errors);
        $finish;
    end
endmodule
