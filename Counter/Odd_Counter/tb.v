module tb_Odd_Counter;
reg clk;
reg rst;
wire [3:0] result;
Odd_Counter utt(
    .clk(clk),
    .rst(rst),
    .result(result)
);
always #5 clk = ~clk;
initial begin
    $dumpfile("Odd_Counter.vcd");
    $dumpvars(0, tb_Odd_Counter);

   clk = 0;
    rst = 1;
    #12 rst = 0;  
    #120 $finish;
end
endmodule