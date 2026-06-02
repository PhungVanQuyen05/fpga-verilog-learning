module tb_Dff;

reg clk, d, rst;
wire q;

Dff uut (
    .clk(clk),
    .d(d),
    .rst(rst),
    .q(q)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("dff.vcd");
    $dumpvars(0, tb_Dff);

   clk = 0;
    rst = 1;
    d = 0;

    #12 rst = 0;  
    #8  d = 1;
    #10 d = 0;
    #10 d = 1;
    #10 $finish;
end

endmodule