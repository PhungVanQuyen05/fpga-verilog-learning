module tb_RSff;

reg clk, r, s, rst;
wire q;

RS_ff uut (
    .clk(clk),
    .r(r),
    .s(s),
    .rst(rst),
    .q(q)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("rsff.vcd");
    $dumpvars(0, tb_RSff);

    clk = 0;
    rst = 1;
    r = 0;
    s = 0;

    #12 rst = 0;

    #20 s = 0; r = 0;   // hold
    #20 s = 1; r = 0;   // set
    #20 s = 0; r = 1;   // reset
    #20 s = 1; r = 1;   // invalid / forbidden

    #20 $finish;
end

endmodule