module Mod_6(
    input wire clk,
    input wire rst,
    output [2:0] result
);
wire [3:1] j;
wire[3:1] k;
wire [3:1]q;
assign j[3]=q[2]&q[1];
assign k[3]=q[1];
assign j[2]=~q[3]&q[1];
assign k[2]=q[1];
assign j[1]=1'b1;
assign k[1]=1'b1;
JK_ff jk1(
    .clk(clk),
    .j(j[3]),
    .k(k[3]),
    .rst(rst),
    .q(q[3])
);
JK_ff jk2(
    .clk(clk),
    .j(j[2]),
    .k(k[2]),
    .rst(rst),
    .q(q[2])
);
JK_ff jk3(
    .clk(clk),
    .j(j[1]),
    .k(k[1]),
    .rst(rst),
    .q(q[1])
);
assign result={q[3],q[2],q[1]};
endmodule