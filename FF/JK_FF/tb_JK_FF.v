module tb_JKff;

reg clk, j,k , rst;
wire q;

JK_ff uut (
    .clk(clk),
    .j(j),
    .k(k),
    .rst(rst),
    .q(q)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("jkff.vcd");
    $dumpvars(0, tb_JKff);

   clk = 0;
    rst = 1;
    j = 0;
    k=0;

    #12 rst = 0;  
    #8  j=0;k=0;
    #20 j = 0;k=1;
    #20 j=1;k=0;
    #20 j=1;k=1;
    #20 $finish;
end

endmodule