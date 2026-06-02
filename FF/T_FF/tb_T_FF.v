module tb_Tff;

reg clk, t, rst;
wire q;

T_ff uut (
    .clk(clk),
    .t(t),
    .rst(rst),
    .q(q)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("tff.vcd");
    $dumpvars(0, tb_Tff);

   clk = 0;
    rst = 1;
    t = 0;

    #12 rst = 0;  
    #8  t = 1;
    #10 t = 0;
    #10 t = 1;
    #10 $finish;
end

endmodule