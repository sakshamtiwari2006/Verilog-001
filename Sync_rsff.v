module sync_rsff(q,qbar,set, reset,clk,qprev);
    input qprev,set,reset,clk;
    output reg q;
    output qbar;
    
    assign qbar = ~q;

    always @(posedge clk) 
    begin
        if(set==0 && reset == 0)
            q <= qprev;
        else if(reset == 1 && set == 0)
            q <= 0;
        else if(set==1 && reset == 0)
            q<=1;
        else
            $display ("indeterminant");
    end
endmodule