# CSARCH1 HDL2
This is a Hardware Description of an even up-down binary counter, which is implemented through structural modelling using JK flip flops.

### Prerequisites
To run the compiled project, you will need to install `iverilog`

### Compilling and Running
To compile and run the project, you may run the `make.bat` file or alternatively run these lines into the CLI:
```
iverilog -o AOmaK.vvp AOmaK.v AOmaK_tb.v

vvp AOmaK.vvp
```