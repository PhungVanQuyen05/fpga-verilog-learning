module Serial_sender_8bit(
    input wire clk,
    input wire rst,
    input wire start,
    input wire [7:0] data_in,
    output reg Serial_out,
    output reg busy,
    output reg done
);

localparam IDLE = 2'b00;
localparam RUN = 2'b01;
localparam DONE = 2'b10;

reg [1:0] state, next_state;
reg [7:0] shift_reg;
reg [2:0] count;

// Khối trạng thái
always @(posedge clk) begin
    if(rst)
        state<=IDLE;
    else
        state<=next_state;
end

// Khối logic
always @(*) begin
    next_state=state;
    case (state)
      IDLE: begin
        if(start)
        next_state=RUN;
      end
      RUN: begin
        if(count== 3'd7)
        next_state=DONE;
      end
      DONE:begin
        next_state=IDLE;
      end
      default:begin
        next_state=IDLE;
      end
    endcase
end

// Khối đếm + bit đầu ra
always @(posedge clk) begin
    if(rst) begin
        count<=3'b000;
        shift_reg<=8'b00000000;
        
    end
    else
        begin
            case (state)
             IDLE: begin
                count<=3'b000;
                Serial_out <= 1'b0;
                if(start)
                    shift_reg<=data_in;
             end
             RUN: begin
                    Serial_out<=shift_reg[0];
                    shift_reg<=shift_reg >> 1;
                if(count==3'd7)
                    count<=3'b000;
                else
                    count<=count + 3'd1;
             end
             DONE: begin
                count<= 3'd0;
                Serial_out <= 1'b0;
            end
            default: begin
                    count<=3'b000;
                    shift_reg<=8'b00000000;
                end
            endcase
        end
end

// Khối trạng thái đầu ra
 
always @(*) begin
    busy= 1'b0;
    done = 1'b0;
    case (state)
      RUN:begin
        busy=1'b1;
        done=1'b0;
      end
      DONE:begin
        busy=1'b0;
        done=1'b1;
      end
        default: begin
            busy=1'b0;
            done=1'b0;
        end
    endcase
end
endmodule