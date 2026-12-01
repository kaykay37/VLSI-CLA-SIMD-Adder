// top_part1.v
// Karthik Karanam (2025102038), VLSI Design course project, Part III Q2
// Boolean board (XC7S50) top for the Part I circuit: the registered 4-bit CLA of Fig. 1(i)
// (cla4_top: 9 input flops for a, b, c0 and 5 output flops), plus test logic around it.
//
// The adder registers run on the 100 MHz board clock with a clock enable from tick_gen, which is
// the same as clocking them at the slow rate. slow_clk (PMOD) shows that slow clock: its rising
// edge is the edge at which the adder's registers update.
//
// Run modes (btn[2] steps 0 -> 1 -> 3 -> 4 -> 0; the mode number is the leftmost digit):
//   0 MAN   : a = sw[3:0], b = sw[7:4], c0 = sw[8]; clock 1 kHz.
//   1 CARRY : a = 1111, b = 0000, c0 toggles every clock (handout worst-case vector, both
//             directions). sum_q alternates 1111 / 0000 and cout_q 0 / 1, one clock after c0.
//             Clock 1 MHz, or 1 Hz while sw[0] = 1 (to watch it on the LEDs).
//   3 CHECK : exhaustive self-check. A 9-bit counter applies every (c0, b, a) at 25 MHz, a
//             reference model (a + b + c0 with the '+' operator) runs alongside, and any
//             mismatch sets the sticky ERR flag. PASS lights after a full 512-vector sweep with no
//             error. Holding btn[1] corrupts the reference (bit 0), which must light ERR: this
//             proves the checker is live.
//   4 PINID : every PMOD pin outputs a different square wave (pin k: 781.25 kHz / 2^k) so the
//             header position of each pin can be identified with the scope.
// btn[3]: reset (clears ERR/PASS and the pattern generator). Changing mode also clears them.
// The checker also runs in modes 0 and 1.
//
// LEDs: [3:0] sum_q, [4] cout_q, [12] slow clock, [13] c0 (applied), [14] PASS, [15] ERR.
// Display 1: mode, a, b, c0 (the values held in the adder's input flops).
// Display 0: cout, sum (the output flops). Digit order assumes AN[3] is the leftmost digit.
// PMOD JA (index = board-file pin pmoda_1..8, find the header position in mode 4); JB = same:
//   ja[0] slow_clk  ja[1] c0_q (adder's C0)  ja[2] cout_q  ja[3] sum_q[3]  ja[4] sum_q[0]  ja[5] ERR
//   ja[6] sweep mark (high while the first 32 vectors of each sweep are applied)  ja[7] sum_q[1]
`timescale 1ns/1ps
module top_part1 #(
    parameter DIV_MAN   = 100000,      // 1 kHz
    parameter DIV_SCOPE = 100,         // 1 MHz
    parameter DIV_SLOW  = 100000000,   // 1 Hz
    parameter DIV_CHECK = 4,           // 25 MHz
    parameter DEB_N     = 1000000      // 10 ms debounce
) (
    input  wire        clk,            // 100 MHz, pin F14
    input  wire [15:0] sw,
    input  wire [3:0]  btn,
    output reg  [15:0] led = 16'd0,
    output wire [3:0]  D0_AN,
    output wire [7:0]  D0_SEG,
    output wire [3:0]  D1_AN,
    output wire [7:0]  D1_SEG,
    output reg  [7:0]  ja = 8'd0,
    output reg  [7:0]  jb = 8'd0
);
    localparam [2:0] M_MAN = 3'd0, M_CARRY = 3'd1, M_CHECK = 3'd3, M_PINID = 3'd4;

    // ---------------- inputs
    wire [15:0] sws;
    sync2 #(16) u_sw (.clk(clk), .d(sw), .q(sws));
    wire [3:0] bl, bp;
    genvar gi;
    generate for (gi = 0; gi < 4; gi = gi + 1) begin : g_btn
        btn_debounce #(DEB_N) u_b (.clk(clk), .din(btn[gi]), .level(bl[gi]), .press(bp[gi]));
    end endgenerate

    reg  [2:0] mode = M_MAN;
    reg        mode_chg = 1'b0;
    always @(posedge clk) begin
        mode_chg <= bp[2];
        if (bp[2])
            case (mode)
                M_MAN:   mode <= M_CARRY;
                M_CARRY: mode <= M_CHECK;
                M_CHECK: mode <= M_PINID;
                default: mode <= M_MAN;
            endcase
    end
    wire rst = bl[3] | mode_chg;

    // ---------------- slow clock (clock enable)
    reg [26:0] div;
    always @* begin
        case (mode)
            M_MAN:   div = DIV_MAN;
            M_CARRY: div = sws[0] ? DIV_SLOW : DIV_SCOPE;
            M_CHECK: div = DIV_CHECK;
            default: div = DIV_SCOPE;
        endcase
    end
    wire en, slow_clk;
    tick_gen u_tick (.clk(clk), .rst(rst), .div(div), .en(en), .slow_clk(slow_clk));

    // ---------------- pattern generator (drives the adder's input flops)
    reg [3:0] g_a = 4'd0, g_b = 4'd0;
    reg       g_c0 = 1'b0;
    reg [8:0] cnt = 9'd0;
    reg       swept = 1'b0;     // a full 512-vector sweep has been applied in CHECK mode
    reg       mark = 1'b0;
    always @(posedge clk) begin
        if (rst) begin
            g_a <= 4'd0; g_b <= 4'd0; g_c0 <= 1'b0; cnt <= 9'd0; swept <= 1'b0; mark <= 1'b0;
        end else if (en) begin
            mark <= 1'b0;
            case (mode)
                M_MAN:   begin g_a <= sws[3:0]; g_b <= sws[7:4]; g_c0 <= sws[8]; end
                M_CARRY: begin g_a <= 4'hF;     g_b <= 4'h0;     g_c0 <= ~g_c0;  end
                M_CHECK: begin
                    {g_c0, g_b, g_a} <= cnt;
                    mark <= (cnt < 9'd32);          // first 32 vectors: 1.28 us wide at 25 MHz
                    cnt  <= cnt + 9'd1;
                    if (cnt == 9'd511) swept <= 1'b1;
                end
                default: ;
            endcase
        end
    end

    // ---------------- device under test: Fig. 1(i)
    wire [3:0] sum_q;
    wire       cout_q;
    (* keep_hierarchy = "yes" *)
    cla4_top dut (.clk(clk), .en(en), .a(g_a), .b(g_b), .c0(g_c0), .sum_q(sum_q), .cout_q(cout_q));

    // ---------------- reference model and checker (same register timing as the DUT)
    reg [3:0] r_a = 4'd0, r_b = 4'd0;
    reg       r_c0 = 1'b0;
    reg [4:0] expv = 5'd0;
    reg [1:0] vcnt = 2'd0;      // enabled edges since reset; results are valid after 2
    reg       err = 1'b0, pass = 1'b0;
    wire      fault = bl[1] & (mode == M_CHECK);
    wire [4:0] expf = expv ^ {4'b0000, fault};
    always @(posedge clk) begin
        if (en) begin
            r_a  <= g_a; r_b <= g_b; r_c0 <= g_c0;
            expv <= r_a + r_b + r_c0;
        end
        if (rst) begin
            vcnt <= 2'd0; err <= 1'b0; pass <= 1'b0;
        end else if (en) begin
            if (vcnt != 2'd2) vcnt <= vcnt + 2'd1;
            if (vcnt == 2'd2 && mode != M_PINID && {cout_q, sum_q} != expf) err <= 1'b1;
            // PASS once the sweep's last result has been compared (two edges after it was applied)
            pass <= (mode == M_CHECK) & swept & (cnt >= 9'd2);
        end
    end

    // ---------------- outputs
    reg [15:0] pc = 16'd0;      // free-running counter for the pin-ID mode
    always @(posedge clk) pc <= pc + 16'd1;

    wire [7:0] probe = {sum_q[1], mark, err, sum_q[0], sum_q[3], cout_q, r_c0, slow_clk};
    always @(posedge clk) begin
        ja  <= (mode == M_PINID) ? pc[13:6] : probe;
        jb  <= (mode == M_PINID) ? pc[13:6] : probe;
        led <= {err, pass & ~err, r_c0, slow_clk, 7'd0, cout_q, sum_q};
    end

    sevenseg8 u_7seg (.clk(clk),
        .hex({1'b0, mode, r_a, r_b, 3'b000, r_c0, 8'h00, 3'b000, cout_q, sum_q}),
        .blank(8'b0000_1100),
        .an0(D0_AN), .seg0(D0_SEG), .an1(D1_AN), .seg1(D1_SEG));
endmodule
