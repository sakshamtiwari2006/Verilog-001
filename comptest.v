`include "comparator2bit.v"
`timescale 10ns/1ns

module comptest;
    reg a1,a0,b1,b0;
    wire lt,gt,eq;

    comparator2bit C2(.A1(a1),.A0(a0),.B1(b1),.B0(b0),.lt(lt),.gt(gt),.eq(eq));
    initial 
    begin
        $monitor($time," a1 = %b,a0 = %b,b1 = %b,b0 = %b,lt = %b,gt = %b,eq = %b",a1,a0,b1,b0,eq,lt,gt);
    end
    
    initial 
    begin
        #5 a1 = 1'b1; a0 = 1'b1; b1 = 1'b1; b0 = 1'b0;
    end
endmodule