module tb_four_bit_adder;

reg  [3:0] a, b;
wire [4:0] result;

four_bit_adder uut (
    .a(a),
    .b(b),
    .result(result)
);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb_four_bit_adder);
    $monitor("t=%0t a=%b b=%b result=%b", $time, a, b, result);

    a = 4'b0000; b = 4'b0000; #10;  // 0 + 0 = 0
    a = 4'b0001; b = 4'b0010; #10;  // 1 + 2 = 3
    a = 4'b0011; b = 4'b0101; #10;  // 3 + 5 = 8
    a = 4'b0111; b = 4'b1000; #10;  // 7 + 8 = 15
    a = 4'b1111; b = 4'b0001; #10;  // 15 + 1 = 16
    a = 4'b1111; b = 4'b1111; #10;  // 15 + 15 = 30

    $finish;
end

endmodule