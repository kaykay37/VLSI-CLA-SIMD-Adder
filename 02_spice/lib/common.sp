* ============================================================================
* common.sp : cells shared by every testbench of the project
* Karthik Karanam, 2025102038, VLSI Design course project, Monsoon 2026
*
*   inv_drv  : driver inverter, Wn/Wp = 10/28 lambda (ratio 2.8 gives equal
*              tpHL and tpLH for this model file)
*   drv      : standard input driver = two inv_drv in series. Every data and
*              clock input in every testbench is: ideal source -> drv -> input
*   inv_load : the handout's load inverter, Wp/Wn = 20/10 lambda, L = 2 lambda
*
* Supplies are ports (no .global), so drivers, loads and the circuit under test
* can sit on separate sources for power measurement.
* Diffusion area/perimeter as in the class tutorial (inverter.sp):
*   AS = AD = 5*W*LAMBDA, PS = PD = 10*LAMBDA + 2*W
* ============================================================================
.param LAMBDA=0.09u

.subckt inv_drv a y vdd gnd
M1p y a vdd vdd CMOSP W={28*LAMBDA} L={2*LAMBDA} AS={5*28*LAMBDA*LAMBDA} PS={10*LAMBDA+2*28*LAMBDA} AD={5*28*LAMBDA*LAMBDA} PD={10*LAMBDA+2*28*LAMBDA}
M1n y a gnd gnd CMOSN W={10*LAMBDA} L={2*LAMBDA} AS={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends inv_drv

.subckt drv a y vdd gnd
X1 a ya vdd gnd inv_drv
X2 ya y vdd gnd inv_drv
.ends drv

.subckt inv_load a y vdd gnd
M1p y a vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA} AS={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
M1n y a gnd gnd CMOSN W={10*LAMBDA} L={2*LAMBDA} AS={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends inv_load
