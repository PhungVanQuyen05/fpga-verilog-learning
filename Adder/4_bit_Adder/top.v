module four_bit_adder (
    input  wire [3:0] a,
    input  wire [3:0] b,
    output wire [4:0] result
);

wire [3:0] s;
wire [3:0] c;

Full_Adder fa0 (.a(a[0]), .b(b[0]), .cin(1'b0), .S(s[0]), .Cout(c[0]));
Full_Adder fa1 (.a(a[1]), .b(b[1]), .cin(c[0]), .S(s[1]), .Cout(c[1]));
Full_Adder fa2 (.a(a[2]), .b(b[2]), .cin(c[1]), .S(s[2]), .Cout(c[2]));
Full_Adder fa3 (.a(a[3]), .b(b[3]), .cin(c[2]), .S(s[3]), .Cout(c[3]));

assign result = {c[3], s[3], s[2], s[1], s[0]};

endmodule