`timescale 10ns/1ns
`include "mux16to1.v"
module MUXtest;
    reg[15:0] A;
    reg[3:0] S;
    wire F;
    mux16to1 M(.in(A),.sel(S),.out(F));

    initial
        begin
            $monitor($time," A = %h, S=%h, F=%b",A,S,F);
            #5 A = 16'h1c9b; S=4'h0;
            #5 S = 4'h1;
            #5 S = 4'h6;
            #5 S = 4'hc;
            #5 $finish;
        end
endmodule