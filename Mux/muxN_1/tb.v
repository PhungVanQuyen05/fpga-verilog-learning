module tb_muxN_1  #( parameter N=3);
reg [N-1:0] s;
reg [2**N-1:0] x;
wire z;
muxN_1 uut (.s(s),.x(x),.z(z));
initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb_muxN_1);
     x = 8'b10110010; s = 3'b000; #10;
x = 8'b10110010; s = 3'b001; #10;
x = 8'b10110010; s = 3'b010; #10;
x = 8'b10110010; s = 3'b011; #10;
x = 8'b10110010; s = 3'b100; #10;
x = 8'b10110010; s = 3'b101; #10;
x = 8'b10110010; s = 3'b110; #10;
x = 8'b10110010; s = 3'b111; #10;
end
endmodule
