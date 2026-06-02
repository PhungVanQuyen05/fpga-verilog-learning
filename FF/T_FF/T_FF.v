module T_ff ( 
    input wire clk,
    input wire t,
    input wire rst,
    output reg q
);
always @(posedge clk or posedge rst) begin
    if(rst)
        q<=1'b0;
    else
        q<=q^t;
end
endmodule