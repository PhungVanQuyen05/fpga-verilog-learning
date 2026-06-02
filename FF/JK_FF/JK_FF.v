module JK_ff ( 
    input wire clk,
    input wire j,
    input wire k,
    input wire rst,
    output reg q
);
always @(posedge clk or posedge rst) begin
    if(rst)
        q<=1'b0;
    else
        q<=(~q&j) | (q&~k);
end
endmodule