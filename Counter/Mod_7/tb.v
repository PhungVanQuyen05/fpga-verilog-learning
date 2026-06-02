module tb_Mod_7;
reg clk;
reg rst;
wire [2:0]result;
Mod_7 uut(
    .clk(clk),
    .rst(rst),
    .result(result)
);
always #5 clk = ~clk;
initial begin
    $dumpfile("Mod_7.vcd");
    $dumpvars(0, tb_Mod_7);

   clk = 0;
    rst = 1;
    #12 rst = 0;  
    #120 $finish;
end
endmodule