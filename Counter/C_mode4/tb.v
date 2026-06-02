module tb_C_mode4;
reg clk;
reg  rst;
wire [1:0] result;
C_mod4 uut(.clk(clk),.rst(rst),.result(result));

always #5 clk = ~clk;
initial begin
    $dumpfile("C_mode4.vcd");
    $dumpvars(0, tb_C_mode4);

   clk = 0;
    rst = 1;
    #12 rst = 0;  
    #30 $finish;
end
endmodule