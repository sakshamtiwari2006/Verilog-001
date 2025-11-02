`timescale 10ns/1ns
`include "counter4bit.v"

module test;
   reg rst,clk;
    wire [3:0] c;
   initial 
   begin
    clk = 1'b0;
   end
   always  #5 clk = ~clk;

    counter4bit C(.clk(clk),.reset(rst),.count(c));

    initial begin
        $monitor($time," rst=%b,c=%h",rst,c); 
    end

    initial begin
        #5 rst=1;
        #10 rst =0;
        #10 rst =0;
        #10 rst =0;
        #10 rst =0;
        #10 rst =0;
        #10 rst =0;
        #10 rst =0;
        #10 rst =0;
        #10 rst =0;
        #10 rst =0;
        #10 rst =0;
        #10 rst =1;
        #10 rst =0;
        #10 rst =0;
        #10 $finish;
    end
endmodule