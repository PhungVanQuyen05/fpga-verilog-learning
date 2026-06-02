module tb_Mod_6;
reg clk;
reg  rst;
wire [2:0] result;
Mod_6 uut(.clk(clk),.rst(rst),.result(result));

always #5 clk = ~clk;
initial begin
    $dumpfile("Mod_6.vcd");
    $dumpvars(0, tb_Mod_6);

   clk = 0;
    rst = 1;
    #12 rst = 0;  
    #120 $finish;
end
endmodule