module mux2_1 (
    input wire a,
    input wire x,
    input wire y,
    output wire z
);
    assign z=(a==0)?x:y;
endmodule