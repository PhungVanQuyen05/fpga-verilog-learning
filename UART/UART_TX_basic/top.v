module UART_TX_basic (
    input wire clk,
    input wire rst,
    input wire start,
    input wire [7:0] data_in,
    output reg tx,
    output reg busy,
    output reg done 
);
localparam  IDLE =3'b000 ;
localparam  START =3'b001 ;
localparam  RUN = 3'b010;
localparam  STOP=3'b011 ;
localparam  DONE=3'b100 ;
reg [2:0] state,next_state;
reg [7:0] shift_reg;
reg [2:0] count;

// khối trạng thái
always @(posedge clk) begin
    if (rst) begin
        state<=IDLE;
    end
    else begin
        state<=next_state;
    end
end

// Khối đếm+ bit đầu ra
 always @(posedge clk) begin
        if (rst) begin
            count<=3'b000;
            shift_reg<=8'b00000000;
            tx<=1'b1;
        end
        else begin
            case (state)
               IDLE:begin
                count<=3'b000;
                tx<=1'b1;
                if(start)
                shift_reg<=data_in;
               end
               START:begin
                tx<=1'b0;
               end
               RUN:begin
                tx<=shift_reg[0];
                shift_reg<=shift_reg>>1;
                if(count==7)
                begin
                    count<=3'b000;
                end
                else begin
                    count<=count+1'b1;
                end
               end
               STOP:begin
                tx<=1'b1;
               end
               DONE:begin
                tx<=1'b1;
                count<=3'b000;
               end
                default: begin
                    shift_reg<=8'b00000000;
                    count<=3'b000;
                end
            endcase
        end
 end

 // khối logic
 always @(*) begin
    next_state=state;
    case (state)
      IDLE: begin
        if(start)
        next_state=START;
      end 
      START:begin
        next_state=RUN;
      end
      RUN:begin
        if(count==7) begin
            next_state=STOP;
        end
        end
      STOP: begin
        next_state=DONE;
      end
      DONE: begin
        next_state=IDLE;
      end
        default: begin
            next_state=IDLE;
        end
    endcase
 end

 // khối trạng thái đầu ra
 always @(*) begin
    busy=1'b0;
    done=1'b0;
    case (state)
       START: begin
            busy=1'b1;
            done=1'b0;
        end
        RUN: begin
            busy=1'b1;
            done=1'b0;
        end
        STOP: begin
            busy=1'b1;
            done=1'b0;
        end
        DONE: begin
            busy=1'b0;
            done=1'b1;
        end
    endcase
 end
endmodule