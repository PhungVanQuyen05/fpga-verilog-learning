//Bộ đếm số chẵn 0-2-4-6 dùng 3 bit, 2 FF
module Even_Counter(
    input wire clk,
    input wire rst,
    output [2:0]result
);
wire [2:1] d;
wire [2:1] q;
assign d[2]=q[2]^q[1];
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
assign result={q[2],q[1],1'b0};
endmodule