module Mod_7(
    input wire clk,
    input wire rst,
    output [2:0] result
);
wire [3:1] q;
wire [3:1] t;
assign t[3]= (q[2]&q[1]) | (q[3]&q[2]);
assign t[2]= q[1] | (q[3]&q[2]);
assign t[1]= ~q[3] | ~q[2];
T_ff t1(
    .clk(clk),
    .t(t[1]),
    .rst(rst),
    .q(q[1])
);
T_ff t2(
    .clk(clk),
    .t(t[2]),
    .rst(rst),
    .q(q[2])
);
T_ff t3(
    .clk(clk),
    .t(t[3]),
    .rst(rst),
    .q(q[3])
);
assign result={q[3],q[2],q[1]};
endmodule
