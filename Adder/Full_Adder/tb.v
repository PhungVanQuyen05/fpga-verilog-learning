module tb_full_adder;
     reg a,b,c;
     wire S, Cout;
Full_Adder uut (.a(a),.b(b),.cin(c),.S(S),.Cout(Cout));
initial begin
   $dumpfile("wave.vcd");
    $dumpvars(0, tb_full_adder);
    a=0,b=0,c=0;
    #10
    a=0,b=0,c=1;
    #10
    a=0,b=1,c=0;
    #10
    a=0,b=1,c=1;
    #10
    a=1,b=0,c=0;
    #10
    a=1,b=0,c=1;
    #10
    a=1,b=1,c=0;
    #10
    a=1,b=1,c=1;
    #10
    $finish
    end
endmodule
