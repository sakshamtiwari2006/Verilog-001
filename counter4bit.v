module counter4bit(count,reset,clk);
    input reset,clk;
    output reg[3:0] count;

    always @(posedge clk)
    begin
      if(reset)
        count <= 0;
    else 
        count <= count+1;
    end
endmodule