module C_mod4(
    input  wire clk,
    input  wire rst,
    output wire [1:0] result
);

wire d1, d2;
wire q1,q2;
assign d1 = ~q1;
assign d2 = q1 ^ q2;

Dff D1 (
    .clk(clk),
    .d(d1),
    .rst(rst),
    .q(q1)
);

Dff D2 (
    .clk(clk),
    .d(d2),
    .rst(rst),
    .q(q2)
);
assign result ={q2,q1};
endmodule