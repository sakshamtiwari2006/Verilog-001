module FA(A,B,C,S,Cy);
    input A,B,C;
    output S,Cy;

    assign S = A^B^C;
    assign Cy= (A&B)|(B&C)|(C&A);
endmodule