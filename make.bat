@REM compile the source code
iverilog -o AOmaK.vvp AOmaK.v AOmaK_tb.v

@REM run the code
vvp AOmaK.vvp