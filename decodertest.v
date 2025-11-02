`include "decoder2to4.v"
`timescale 10ns/1ns

module d_test;
    reg I;
    reg [1:0] S;
    wire [3:0] O;

    decoder2to4 D(.out(O), .in(I), .sel(S));

    initial begin
        $monitor($time, " O = %b, S = %b, I = %b", O, S, I);
        #5 I = 1'b1; S = 2'b10;
        #5 I = 1'b0; S = 2'b01;
        #5 I = 1'b1; S = 2'b11;
        #5 I = 1'b1; S = 2'b00;
        #5 $finish;
    end
endmodule
