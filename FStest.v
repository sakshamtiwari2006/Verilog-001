`include "FS.v"
`timescale 10ns/1ns

module FStest;
    wire C,D;
    reg x,y,z;

    FS F(.A(x),.B(y),.Cin(z),.Cout(C),.D(D));

    initial 
    begin
        
        $monitor($time," x=%b,y=%b,z=%b,C=%b,D=%b",x,y,z,C,D);
        #5 x = 1'b0; y =1'b0 ; z =1'b0;
        #5 x = 1'b1; y =1'b1 ; z =1'b1;
        #5 x = 1'b0; y =1'b1 ; z =1'b0;
        #5 $finish;
    end
endmodule