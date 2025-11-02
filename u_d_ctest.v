`include "up_down_counter.v"
`timescale 10ns/1ns

module u_d_ctest;
    reg clr,ld,mode,clk;
    reg [7:0] d_in;
    wire [7:0] count;

    up_down_counter u(mode,clr,ld,d_in,clk,count);

    initial begin
     clk = 1'b0;
    end
    always  #5 clk = ~clk;

    initial begin
        $monitor($time,"mode = %b,clr = %b, ld = %b,d_in = %b,count = %b",mode,clr,ld,d_in,count);
    end

    initial 
    begin
        #5 mode =1'b1; ld =1'b0; clr = 1'b0; d_in = 8'b00000100; 
        #20 mode = 1'b0;
        #10 clr = 1'b1;
        #10 ld = 1'b1; clr = 1'b0; mode = 1'b1;
        #10 $finish;
    end

endmodule