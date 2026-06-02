module tb_Even_Counter;
reg clk;
reg rst;
wire [2:0]result;
Even_Counter utt(
    .clk(clk),
    .rst(rst),
    .result(result)
);
always #5 clk = ~clk;
initial begin
    $dumpfile("even_mod.vcd");
    $dumpvars(0, tb_Even_Counter);

   clk = 0;
    rst = 1;
    #12 rst = 0;  
    #120 $finish;
end
endmodule