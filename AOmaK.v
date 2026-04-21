// Karl Deejay Q. Omandac S13
module jk_ff (Q, J, K, clk, rst);
    output reg Q;
    input J, K;
    input clk, rst;

    always @(posedge clk, negedge rst)
    if (rst === 0) Q <= 0;
    else
        begin
            case({J, K})
                2'b00: Q <= Q;
                2'b01: Q <= 1'b0;
                2'b10: Q <= 1'b1;
                2'b11: Q <= ~Q;
            endcase
        end
endmodule

module even_counter(output [3:0]Q, 
                    input Y, clk, rst);

    wire A, B, C, D;
    wire JA, KA, 
         JB, KB, 
         JC, KC,
         JD, KD;

    assign Q = {A, B, C, D};

    assign JA = (~Y&~B&~C) | (Y&B&C);
    assign KA = (~Y&~B&~C) | (Y&B&C);
    assign JB = (~Y&~C) | (Y&C);
    assign KB = (~Y&~C) | (Y&C);
    assign JC = 1; 
    assign KC = 1;
    assign JD = 0; 
    assign KD = 0;

    jk_ff F1(A, JA, KA, clk, rst);
    jk_ff F2(B, JB, KB, clk, rst);
    jk_ff F3(C, JC, KC, clk, rst);
    jk_ff F4(D, JD, KD, clk, rst);
endmodule