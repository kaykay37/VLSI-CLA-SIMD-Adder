// fpga_common.v
// Karthik Karanam (2025102038), VLSI Design course project, Part III Q2
// Small helper blocks for the Boolean board tops (100 MHz board clock):
//   tick_gen     : clock-enable divider. en pulses once every div clock cycles; slow_clk is a
//                  square wave of the same period whose rising edge is the clock edge at which
//                  the enabled registers update, so it can be probed as "the clock" of the adder.
//   sync2        : two-flop synchroniser for the slide switches.
//   btn_debounce : synchroniser + debouncer for a push button, with a one-cycle press pulse.
//   sevenseg8    : drives the two 4-digit common-anode displays (all signals active low).
`timescale 1ns/1ps

module tick_gen (
    input  wire        clk,
    input  wire        rst,
    input  wire [26:0] div,          // period in clock cycles, >= 2
    output wire        en,
    output reg         slow_clk = 1'b0
);
    reg  [26:0] cnt = 27'd0;
    // div - 1 and div/2 - 1 are registered, so the compare below sees only flip-flop outputs
    // (the first Vivado run failed 100 MHz timing on the muxed div -> subtract -> compare path).
    // A new div takes effect one cycle later; a mode change also resets the divider (rst).
    reg  [26:0] div_m1  = 27'd1;
    reg  [26:0] half_m1 = 27'd0;
    wire        last = (cnt >= div_m1);
    assign en = last & ~rst;
    always @(posedge clk) begin
        div_m1  <= div - 27'd1;
        half_m1 <= (div >> 1) - 27'd1;
        if (rst || last) cnt <= 27'd0;
        else             cnt <= cnt + 27'd1;
        // high for the first div/2 cycles after each enabled edge (cnt + 1 < div/2)
        if (rst || last) slow_clk <= 1'b1;
        else             slow_clk <= (cnt < half_m1);
    end
endmodule

module sync2 #(parameter W = 1) (
    input  wire         clk,
    input  wire [W-1:0] d,
    output reg  [W-1:0] q = {W{1'b0}}
);
    reg [W-1:0] m = {W{1'b0}};
    always @(posedge clk) begin
        m <= d;
        q <= m;
    end
endmodule

module btn_debounce #(parameter N = 1000000) (   // 1e6 cycles = 10 ms at 100 MHz
    input  wire clk,
    input  wire din,
    output reg  level = 1'b0,
    output reg  press = 1'b0
);
    reg        s0 = 1'b0, s1 = 1'b0;
    reg [23:0] c  = 24'd0;
    always @(posedge clk) begin
        s0    <= din;
        s1    <= s0;
        press <= 1'b0;
        if (s1 == level) c <= 24'd0;
        else if (c == N - 1) begin
            level <= s1;
            press <= s1;
            c     <= 24'd0;
        end else c <= c + 24'd1;
    end
endmodule

// hex[31:28] is shown on the leftmost digit of display 1 ... hex[3:0] on the rightmost digit of
// display 0, assuming AN[3] is the leftmost digit of each display (to be confirmed on the board).
// blank[i] = 1 turns digit i (same numbering as the hex nibbles) off.
module sevenseg8 (
    input  wire        clk,
    input  wire [31:0] hex,
    input  wire [7:0]  blank,
    output reg  [3:0]  an0  = 4'hF,
    output reg  [7:0]  seg0 = 8'hFF,
    output reg  [3:0]  an1  = 4'hF,
    output reg  [7:0]  seg1 = 8'hFF
);
    reg [17:0] rc = 18'd0;        // 100 MHz / 2^16 per digit -> about 380 Hz refresh per digit
    always @(posedge clk) rc <= rc + 18'd1;
    wire [1:0] d = rc[17:16];

    function [7:0] enc;            // active-low segments, bit 0 = a ... bit 6 = g, bit 7 = dp (off)
        input [3:0] h;
        reg   [6:0] on;
        begin
            case (h)
                4'h0: on = 7'h3F; 4'h1: on = 7'h06; 4'h2: on = 7'h5B; 4'h3: on = 7'h4F;
                4'h4: on = 7'h66; 4'h5: on = 7'h6D; 4'h6: on = 7'h7D; 4'h7: on = 7'h07;
                4'h8: on = 7'h7F; 4'h9: on = 7'h6F; 4'hA: on = 7'h77; 4'hB: on = 7'h7C;
                4'hC: on = 7'h39; 4'hD: on = 7'h5E; 4'hE: on = 7'h79; default: on = 7'h71;
            endcase
            enc = {1'b1, ~on};
        end
    endfunction

    wire [3:0] n0 = hex[4*d +: 4];          // display 0 digit d
    wire [3:0] n1 = hex[16 + 4*d +: 4];     // display 1 digit d
    always @(posedge clk) begin
        an0  <= ~(4'b0001 << d) | {4{blank[d]}};
        an1  <= ~(4'b0001 << d) | {4{blank[4 + d]}};
        seg0 <= enc(n0);
        seg1 <= enc(n1);
    end
endmodule
