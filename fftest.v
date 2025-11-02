`include "sync_rsff.v"
`timescale 10ns/1ns

module fftest;
    wire q,qbar;
    reg S,R,qprev,clk;
    initial 
    begin
        clk = 1'b0;
    end
    always #5 clk = ~clk;

    sync_rsff F(.set(S),.reset(R),.qprev(qprev),.q(q),.qbar(qbar),.clk(clk));

    initial begin
        $monitor($time," S=%b R=%b qprev=%b => q=%b qbar=%b", S, R, qprev, q, qbar);
    end

    initial 
    begin
      #5 S= 1'b0; R =1'b0; qprev = 1'b0; 
      #10 S= 1'b1; R =1'b0; 
      #10 S= 1'b0; R =1'b1; 
      #10 S= 1'b1; R =1'b1; 
      #10 $finish;
    end
endmodule