// Bộ đếm lẻ 1-3-5-7-11, dùng 4 bit và 3 FF
module Odd_Counter(
    input wire clk,
    input wire rst,
    output wire [3:0] result
);
wire [3:1] d;
wire [3:1] q;
assign d[3]= (q[3]&~q[1]) | (q[2]&q[1]);
assign d[2]= (~q[3]&~q[2]&q[1]) | (q[2]&~q[1]);
assign d[1]= ~q[1];
Dff d1(
    .clk(clk),
    .d(d[1]),
    .rst(rst),
    .q(q[1])
);
Dff d2(
    .clk(clk),
    .d(d[2]),
    .rst(rst),
    .q(q[2])
);
Dff d3(
    .clk(clk),
    .d(d[3]),
    .rst(rst),
    .q(q[3])
);
assign result={q[3],q[2],q[1],1'b1};
endmodule