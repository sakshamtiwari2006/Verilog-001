`include "ALU.v"
`timescale 10ns/1ns

module test;
    reg [15:0] x;
    reg [15:0] y;
    wire [15:0] z;
    wire S, Cy, ZR, O, P;

    ALU adder(x,y,z,S,P,O,ZR,Cy);

    initial begin
        $monitor($time, "x= %h, y= %h, z= %h, S=%b, Cy=%b, ZR=%b, P=%b, O=%b", x, y, z, S, P, O,ZR,Cy);

        #5 x = 16'h8fff; y = 16'h8000;
        #5 x = 16'hfffe; y = 16'h0002;
        #5 x = 16'hAAAA; y = 16'h5555;
        #5 $finish;
    end
endmodule
