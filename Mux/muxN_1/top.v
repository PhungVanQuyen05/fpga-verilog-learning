module muxN_1 #(parameter N=3) (
    input wire [N-1:0] s,
    input wire [2**N-1:0] x,
    output wire z
);
assign z= x[s];
endmodule
