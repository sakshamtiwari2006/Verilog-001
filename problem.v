
    input [1023:0] in,
    input [7:0] sel,
    output [3:0] out );
    
    reg [255:0] in1;
   
    //assign out =in[4*sel+3:4*sel];
    
    always @(*)
        begin 
            integer i;
            for(i=0;i<256;i=i+1)
                in1[i] = in[4*i]+10*in[4*i+1]+100*in[4*i+2]+1000*in[4*i+3];
        end
    
    always @(*)
        begin 
            out = in1[sel];
        end
               
endmodule