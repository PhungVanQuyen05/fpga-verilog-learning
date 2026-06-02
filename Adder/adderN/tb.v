`timescale 1ns / 1ps

module tb_adderN;

parameter N = 4;

reg  [N-1:0] a;
reg  [N-1:0] b;
reg          cin;

wire [N-1:0] sum;
wire         cout;
wire [N:0]   result;

adderN #(
    .N(N)
) uut (
    .a      (a),
    .b      (b),
    .cin    (cin),
    .sum    (sum),
    .cout   (cout),
    .result (result)
);

initial begin
    $dumpfile("adderN.vcd");
    $dumpvars(0, tb_adderN);
end

initial begin
    a   = 4'b0000;
    b   = 4'b0000;
    cin = 1'b0;
    #10;

    // 5 + 3 + 0 = 8
    a   = 4'b0101;
    b   = 4'b0011;
    cin = 1'b0;
    #10;

    // 15 + 1 + 0 = 16
    a   = 4'b1111;
    b   = 4'b0001;
    cin = 1'b0;
    #10;

    // 10 + 5 + 1 = 16
    a   = 4'b1010;
    b   = 4'b0101;
    cin = 1'b1;
    #10;

    // 15 + 15 + 1 = 31
    a   = 4'b1111;
    b   = 4'b1111;
    cin = 1'b1;
    #10;

    $finish;
end

endmodule