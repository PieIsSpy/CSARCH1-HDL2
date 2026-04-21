// Karl Deejay Q. Omandac S13
module even_counter_testbench();
    wire [3:0] state;
    reg Y, clk, rst;

    even_counter counter(state, Y, clk, rst);

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst = 1'b0;
        #10 rst = 1'b1;
    end

    initial begin
        Y = 1'b0;
        #95;
        Y = 1'b1;
        #105
        $finish;
    end

    initial begin
        $display("Written by Karl Deejay Q. Omandac");
        $display("Structural even up-down Binary counter using JK Flip Flop");
        $display("| Time | Reset | Y | Count | Binary |");
        $monitor("| %4t | %5b | %b | %5d | %3d%d%d%d |", $time, rst, Y, state, state[3], state[2], state[1], state[0]);
    end
endmodule