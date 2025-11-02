module pr(a,b,out,sel);
    input [3:0] a,b;
    input sel;
    output [3:0] out;

    assign out = sel? a:b;
endmodule