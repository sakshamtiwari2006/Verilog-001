`include "generate_ex.v"
`timescale 10ns/1ns

module generate_t;
    reg [15:0] x,y;
    wire [15:0] out;

    generate_ex G(.f(out),.a(x),.b(y));

    initial begin
        $monitor($time," out = %h, y = %h, x = %h",out,x,y);
        x = 16'haaaa; y = 16'h00ff;
        #10 x = 16'h0f0f; y = 16'h3333;
        #20 $finish;
    end
endmodule