module tb_Register_4bit;

reg clk;
reg rst;
reg [3:0] d;
wire [3:0] q;

Register_4bit uut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("Register_4bit.vcd");
    $dumpvars(0, tb_Register_4bit);

    clk = 0;
    rst = 1;
    d = 4'b0000;

    #12 rst = 0;

    #8  d = 4'b1010;
    #10 d = 4'b1100;
    #10 d = 4'b0011;
    #10 d = 4'b1111;
    #10 d = 4'b0101;

    #30 $finish;
end

endmodule