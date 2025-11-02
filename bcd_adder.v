module bcd_add(input a,b,c, output cout,sum);
    wire temp;
    assign temp = a+b+c;
    always @(*)
    	begin
            if(temp >9)
                begin
                	cout = 1;
                    sum = temp + 4'd6;
                end
            else 
                begin
                	cout = 0;
                    sum = temp;
                end
        end
endmodule

module top_module( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );
    
    //reg [99:0] a1,b1,sum1;
    reg [99:0] cout1;
    
    /*always @(*)
        begin
            for(int i=0; i<100; i=i+1)
                begin
                    a1[i] = a[4*i]+a[4*i +1]*2+a[4*i+2]*4+a[4*i+3]*8;
                    b1[i] = b[4*i]+b[4*i +1]*2+b[4*i+2]*4+b[4*i+3]*8;
                end
        end*/
    
    genvar i; 
    generate 
        for(i = 0; i<100; i=i+1) 
            begin:bcd_adder 
                if(i == 0) 
                    bcd_add b(a[4*i: 4*i+3],b[4*i : 4*i+3],cin,cout1[i],sum[4*i : 4*i+3]); 
                else 
                    bcd_add b(a[4*i : 4*i+3],b[4*i : 4*i+3],cout1[i-1],cout1[i],sum[4*i : 4*i+3]); 
            end
    endgenerate
    assign cout = cout1[99];
    
    /*always @(*)
        begin 
            for(int i=0; i<100; i=i+1)
                begin
                    while(sum1[i]!=0)
                        begin
                            if(sum1[i]>=8)
                                begin
                                    sum[4*i+3] = 1;
                                    sum1[i] = sum1[i]-8;
                                end
                            else if(sum1[i]>=4)
                                begin
                                    sum[4*i+2] = 1;
                                    sum1[i] = sum1[i]-4;
                                end
                            else if(sum1[i]>=2)                       
                                begin
                                    sum[4*i+1] = 1;
                                    sum1[i] = sum1[i]-2;
                                end
                            else 
                                begin
                                    sum[4*i] = 1;
                                    sum1[i] = sum1[i]-1;
                                end
                        end
                end
        end*/
endmodule