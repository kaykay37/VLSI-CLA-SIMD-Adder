* ============================================================================
* dff.sp : positive-edge static TG master-slave D flip-flop (22 transistors)
* Karthik Karanam, 2025102038, VLSI Design course project, Monsoon 2026
* Sizes from the sizing study in 02_spice/blocks/dff
*
*   CLK --IC1--> clkb --IC2--> clki          (local clock phases)
*   D --TG1--> m --I2--> mb --TG3--> s --I5--> Q
*              ^          |           ^   |
*              +---FB1----+           +FB2<--I4--+  (sb)
*   TG1 conducts when CLK = 0 (master transparent), TG3 when CLK = 1 (slave
*   transparent). FB1 (clocked inverter mb -> m) drives only when CLK = 1,
*   FB2 (clocked inverter sb -> s) only when CLK = 0, so a latch's feedback is
*   off while that latch is being written (no contention, ratioless sizing).
*   Q comes from its own inverter I5, so the load on Q is outside the slave loop.
*
* Widths in lambda (L = 2 lambda for all devices). Diffusion area/perimeter as
* in the class tutorial (Softwares/Tutorial_MAGIC/inverter.sp):
*   AS = AD = 5*W*LAMBDA, PS = PD = 10*LAMBDA + 2*W
* The sizes are global parameters so a sizing variant is one `alterparam`.
* ============================================================================
.param LAMBDA=0.09u
* clock inverters IC1, IC2
.param WN_CK=10 WP_CK=28
* transmission gates TG1, TG3
.param WN_TG=10 WP_TG=20
* master forward inverter I2
.param WN_FW=10 WP_FW=28
* output inverter I5
.param WN_OUT=12 WP_OUT=34
* feedback: slave inverter I4 and both clocked inverters FB1, FB2 (each device)
.param WN_FB=6 WP_FB=12

.subckt dff d clk q vdd gnd
* ---- local clock buffer: clkb = not CLK, clki = CLK delayed
MIC1p clkb clk  vdd vdd CMOSP W={WP_CK*LAMBDA} L={2*LAMBDA} AS={5*WP_CK*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP_CK*LAMBDA} AD={5*WP_CK*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP_CK*LAMBDA}
MIC1n clkb clk  gnd gnd CMOSN W={WN_CK*LAMBDA} L={2*LAMBDA} AS={5*WN_CK*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN_CK*LAMBDA} AD={5*WN_CK*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN_CK*LAMBDA}
MIC2p clki clkb vdd vdd CMOSP W={WP_CK*LAMBDA} L={2*LAMBDA} AS={5*WP_CK*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP_CK*LAMBDA} AD={5*WP_CK*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP_CK*LAMBDA}
MIC2n clki clkb gnd gnd CMOSN W={WN_CK*LAMBDA} L={2*LAMBDA} AS={5*WN_CK*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN_CK*LAMBDA} AD={5*WN_CK*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN_CK*LAMBDA}

* ---- master latch (transparent while CLK = 0)
* TG1: nMOS gate clkb, pMOS gate clki
MTG1n d clkb m gnd CMOSN W={WN_TG*LAMBDA} L={2*LAMBDA} AS={5*WN_TG*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN_TG*LAMBDA} AD={5*WN_TG*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN_TG*LAMBDA}
MTG1p d clki m vdd CMOSP W={WP_TG*LAMBDA} L={2*LAMBDA} AS={5*WP_TG*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP_TG*LAMBDA} AD={5*WP_TG*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP_TG*LAMBDA}
* I2: m -> mb
MI2p mb m vdd vdd CMOSP W={WP_FW*LAMBDA} L={2*LAMBDA} AS={5*WP_FW*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP_FW*LAMBDA} AD={5*WP_FW*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP_FW*LAMBDA}
MI2n mb m gnd gnd CMOSN W={WN_FW*LAMBDA} L={2*LAMBDA} AS={5*WN_FW*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN_FW*LAMBDA} AD={5*WN_FW*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN_FW*LAMBDA}
* FB1: clocked inverter mb -> m, drives while CLK = 1 (nMOS clki, pMOS clkb)
MFB1p1 fb1p mb   vdd  vdd CMOSP W={WP_FB*LAMBDA} L={2*LAMBDA} AS={5*WP_FB*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP_FB*LAMBDA} AD={5*WP_FB*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP_FB*LAMBDA}
MFB1p2 m    clkb fb1p vdd CMOSP W={WP_FB*LAMBDA} L={2*LAMBDA} AS={5*WP_FB*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP_FB*LAMBDA} AD={5*WP_FB*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP_FB*LAMBDA}
MFB1n2 m    clki fb1n gnd CMOSN W={WN_FB*LAMBDA} L={2*LAMBDA} AS={5*WN_FB*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN_FB*LAMBDA} AD={5*WN_FB*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN_FB*LAMBDA}
MFB1n1 fb1n mb   gnd  gnd CMOSN W={WN_FB*LAMBDA} L={2*LAMBDA} AS={5*WN_FB*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN_FB*LAMBDA} AD={5*WN_FB*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN_FB*LAMBDA}

* ---- slave latch (transparent while CLK = 1)
* TG3: nMOS gate clki, pMOS gate clkb
MTG3n mb clki s gnd CMOSN W={WN_TG*LAMBDA} L={2*LAMBDA} AS={5*WN_TG*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN_TG*LAMBDA} AD={5*WN_TG*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN_TG*LAMBDA}
MTG3p mb clkb s vdd CMOSP W={WP_TG*LAMBDA} L={2*LAMBDA} AS={5*WP_TG*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP_TG*LAMBDA} AD={5*WP_TG*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP_TG*LAMBDA}
* I4: s -> sb (feeds FB2 only)
MI4p sb s vdd vdd CMOSP W={WP_FB*LAMBDA} L={2*LAMBDA} AS={5*WP_FB*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP_FB*LAMBDA} AD={5*WP_FB*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP_FB*LAMBDA}
MI4n sb s gnd gnd CMOSN W={WN_FB*LAMBDA} L={2*LAMBDA} AS={5*WN_FB*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN_FB*LAMBDA} AD={5*WN_FB*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN_FB*LAMBDA}
* FB2: clocked inverter sb -> s, drives while CLK = 0 (nMOS clkb, pMOS clki)
MFB2p1 fb2p sb   vdd  vdd CMOSP W={WP_FB*LAMBDA} L={2*LAMBDA} AS={5*WP_FB*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP_FB*LAMBDA} AD={5*WP_FB*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP_FB*LAMBDA}
MFB2p2 s    clki fb2p vdd CMOSP W={WP_FB*LAMBDA} L={2*LAMBDA} AS={5*WP_FB*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP_FB*LAMBDA} AD={5*WP_FB*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP_FB*LAMBDA}
MFB2n2 s    clkb fb2n gnd CMOSN W={WN_FB*LAMBDA} L={2*LAMBDA} AS={5*WN_FB*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN_FB*LAMBDA} AD={5*WN_FB*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN_FB*LAMBDA}
MFB2n1 fb2n sb   gnd  gnd CMOSN W={WN_FB*LAMBDA} L={2*LAMBDA} AS={5*WN_FB*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN_FB*LAMBDA} AD={5*WN_FB*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN_FB*LAMBDA}

* ---- output inverter I5: s -> q
MI5p q s vdd vdd CMOSP W={WP_OUT*LAMBDA} L={2*LAMBDA} AS={5*WP_OUT*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP_OUT*LAMBDA} AD={5*WP_OUT*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP_OUT*LAMBDA}
MI5n q s gnd gnd CMOSN W={WN_OUT*LAMBDA} L={2*LAMBDA} AS={5*WN_OUT*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN_OUT*LAMBDA} AD={5*WN_OUT*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN_OUT*LAMBDA}
.ends dff
