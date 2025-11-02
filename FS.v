module FS(A,B,Cin,Cout,D);

    input A,B,Cin;
    output Cout,D;

    assign D = A^B^Cin;
    assign Cout =  (~(Cin)&(A^B))|(~(A)&B);
endmodule