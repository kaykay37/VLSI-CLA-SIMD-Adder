// top_part2.v
// Karthik Karanam (2025102038), VLSI Design course project, Part III Q2
// Boolean board (XC7S50) top for the Part II circuit: the SIMD-reconfigurable 8-bit adder
// (simd8_top: a, b, cin0, simd_mode registered; sum, cout0, cout1 registered), plus test logic.
// Same clocking scheme as top_part1 (100 MHz clock + clock enable; slow_clk on PMOD).
//
// Run modes (btn[2] steps 0 -> 1 -> 2 -> 3 -> 4 -> 0; mode number on display 0, leftmost digit):
//   0 MAN   : a = sw[7:0], b = sw[15:8]; btn[0] toggles cin0, btn[1] toggles SIMD_MODE
//             (LED 11 / LED 10 show them). Clock 1 kHz.
//   1 CARRY : 8-bit worst case of Part II Q4(a): a = FF, b = 00, SIMD_MODE = 0, cin0 toggles
//             every clock. sum_q alternates FF / 00 (S7 toggles) and cout1_q follows cin0.
//   2 GATE  : a = 0F, b = 01, cin0 = 0, SIMD_MODE toggles every clock. cout0 = 1 always;
//             S4 = 1 in mode 0 (carry passes) and 0 in mode 1 (carry blocked).
//             Modes 1 and 2: clock 1 MHz, or 1 Hz while sw[0] = 1.
//   3 CHECK : exhaustive self-check of all 2^18 (SIMD_MODE, cin0, b, a) at 25 MHz (10.5 ms per
//             sweep) against a reference model; sticky ERR, PASS after a clean sweep; holding
//             btn[1] corrupts the reference (bit 0) and must light ERR.
//   4 PINID : every PMOD pin outputs a different square wave (pin k: 781.25 kHz / 2^k).
// btn[3]: reset (clears ERR/PASS and the generator). Changing mode also clears them.
//
// LEDs: [7:0] sum_q, [8] cout0_q, [9] cout1_q, [10] SIMD_MODE, [11] cin0 (both as held in the
//       input flops), [12] slow clock, [14] PASS, [15] ERR.
// Display 1: a, b (input flops). Display 0: mode, SIMD_MODE, sum (output flops).
// PMOD (index = board-file pin pmoda_1..8 / pmodb_1..8; find the header positions in mode 4):
//   ja[0] slow_clk  ja[1] cin0_q  ja[2] mode_q  ja[3] sum_q[7]  ja[4] sum_q[4]  ja[5] cout1_q
//   ja[6] ERR       ja[7] sweep mark (high while the first 4096 vectors of each sweep are applied)
//   jb[0] cout0_q   jb[1] sum_q[0] jb[2] sum_q[3] jb[3] sum_q[5] jb[4] sum_q[6] jb[5] sum_q[1]
//   jb[6] sum_q[2]  jb[7] slow_clk
`timescale 1ns/1ps
module top_part2 #(
    parameter DIV_MAN   = 100000,
    parameter DIV_SCOPE = 100,
    parameter DIV_SLOW  = 100000000,
    parameter DIV_CHECK = 4,
    parameter DEB_N     = 1000000
) (
    input  wire        clk,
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
    localparam [2:0] M_MAN = 3'd0, M_CARRY = 3'd1, M_GATE = 3'd2, M_CHECK = 3'd3, M_PINID = 3'd4;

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
        if (bp[2]) mode <= (mode >= M_PINID) ? M_MAN : mode + 3'd1;
    end
    wire rst = bl[3] | mode_chg;

    // manual cin0 / SIMD_MODE toggles
    reg t_cin = 1'b0, t_mode = 1'b0;
    always @(posedge clk) begin
        if (mode == M_MAN && bp[0]) t_cin  <= ~t_cin;
        if (mode == M_MAN && bp[1]) t_mode <= ~t_mode;
    end

    reg [26:0] div;
    always @* begin
        case (mode)
            M_MAN:           div = DIV_MAN;
            M_CARRY, M_GATE: div = sws[0] ? DIV_SLOW : DIV_SCOPE;
            M_CHECK:         div = DIV_CHECK;
            default:         div = DIV_SCOPE;
        endcase
    end
    wire en, slow_clk;
    tick_gen u_tick (.clk(clk), .rst(rst), .div(div), .en(en), .slow_clk(slow_clk));

    // pattern generator
    reg [7:0]  g_a = 8'd0, g_b = 8'd0;
    reg        g_cin = 1'b0, g_mode = 1'b0;
    reg [17:0] cnt = 18'd0;
    reg        swept = 1'b0, mark = 1'b0;
    always @(posedge clk) begin
        if (rst) begin
            g_a <= 8'd0; g_b <= 8'd0; g_cin <= 1'b0; g_mode <= 1'b0;
            cnt <= 18'd0; swept <= 1'b0; mark <= 1'b0;
        end else if (en) begin
            mark <= 1'b0;
            case (mode)
                M_MAN:   begin g_a <= sws[7:0]; g_b <= sws[15:8]; g_cin <= t_cin;  g_mode <= t_mode;  end
                M_CARRY: begin g_a <= 8'hFF;    g_b <= 8'h00;     g_cin <= ~g_cin; g_mode <= 1'b0;    end
                M_GATE:  begin g_a <= 8'h0F;    g_b <= 8'h01;     g_cin <= 1'b0;   g_mode <= ~g_mode; end
                M_CHECK: begin
                    {g_mode, g_cin, g_b, g_a} <= cnt;
                    mark <= (cnt < 18'd4096);       // first 4096 vectors: 164 us wide at 25 MHz
                    cnt  <= cnt + 18'd1;
                    if (cnt == 18'h3FFFF) swept <= 1'b1;
                end
                default: ;
            endcase
        end
    end

    // device under test
    wire [7:0] sum_q;
    wire       cout0_q, cout1_q;
    (* keep_hierarchy = "yes" *)
    simd8_top dut (.clk(clk), .en(en), .a(g_a), .b(g_b), .cin0(g_cin), .simd_mode(g_mode),
                   .sum_q(sum_q), .cout0_q(cout0_q), .cout1_q(cout1_q));

    // reference model and checker
    reg [7:0] r_a = 8'd0, r_b = 8'd0;
    reg       r_cin = 1'b0, r_mode = 1'b0;
    reg [9:0] expv = 10'd0;               // {cout1, cout0, sum}
    wire [4:0] lo   = r_a[3:0] + r_b[3:0] + r_cin;
    wire [4:0] hi   = r_a[7:4] + r_b[7:4];
    wire [8:0] full = r_a + r_b + r_cin;
    reg [1:0] vcnt = 2'd0;
    reg       err = 1'b0, pass = 1'b0;
    wire      fault = bl[1] & (mode == M_CHECK);
    wire [9:0] expf = expv ^ {9'd0, fault};
    always @(posedge clk) begin
        if (en) begin
            r_a <= g_a; r_b <= g_b; r_cin <= g_cin; r_mode <= g_mode;
            expv <= r_mode ? {hi[4], lo[4], hi[3:0], lo[3:0]} : {full[8], lo[4], full[7:0]};
        end
        if (rst) begin
            vcnt <= 2'd0; err <= 1'b0; pass <= 1'b0;
        end else if (en) begin
            if (vcnt != 2'd2) vcnt <= vcnt + 2'd1;
            if (vcnt == 2'd2 && mode != M_PINID && {cout1_q, cout0_q, sum_q} != expf) err <= 1'b1;
            pass <= (mode == M_CHECK) & swept & (cnt >= 18'd2);
        end
    end

    reg [15:0] pc = 16'd0;
    always @(posedge clk) pc <= pc + 16'd1;

    wire [7:0] probe_a = {mark, err, cout1_q, sum_q[4], sum_q[7], r_mode, r_cin, slow_clk};
    wire [7:0] probe_b = {slow_clk, sum_q[2], sum_q[1], sum_q[6], sum_q[5], sum_q[3], sum_q[0], cout0_q};
    always @(posedge clk) begin
        ja  <= (mode == M_PINID) ? pc[13:6] : probe_a;
        jb  <= (mode == M_PINID) ? pc[13:6] : probe_b;
        led <= {err, pass & ~err, 1'b0, slow_clk, r_cin, r_mode, cout1_q, cout0_q, sum_q};
    end

    sevenseg8 u_7seg (.clk(clk),
        .hex({r_a, r_b, 1'b0, mode, 3'b000, r_mode, sum_q}),
        .blank(8'b0000_0000),
        .an0(D0_AN), .seg0(D0_SEG), .an1(D1_AN), .seg1(D1_SEG));
endmodule
