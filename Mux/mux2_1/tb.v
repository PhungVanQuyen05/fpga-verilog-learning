module tb_mux2_1;
reg  a,x,y;
wire z;
mux2_1 utt (.a(a),.x(x),.y(y),.z(z));
initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb_mux2_1);
    a=0;x=0;y=1;
    #10
    a=0;x=1;y=0;
    #10
    a=1;x=1;y=0;
    #10;
end
endmodule