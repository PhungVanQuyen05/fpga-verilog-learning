module RS_ff ( 
    input wire clk,
    input wire r,
    input wire s,
    input wire rst,
    output reg q
);

always @(posedge clk or posedge rst) begin
    if (rst)
        q <= 1'b0;
    else if (r)
        q <= 1'b0;
    else if (s)
        q <= 1'b1;
    else
        q <= q;
end

endmodule