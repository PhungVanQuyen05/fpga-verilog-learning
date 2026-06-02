module Serial_sender_4bit (
    input  wire       clk,
    input  wire       rst,
    input  wire       start,
    input  wire [3:0] data_in,

    output reg        serial_out,
    output reg        busy,
    output reg        done
);

    localparam IDLE = 2'b00;
    localparam SEND = 2'b01;
    localparam DONE = 2'b10;

    reg [1:0] state, next_state;
    reg [3:0] shift_reg;
    reg [1:0] bit_count;

    // 1. State register
    always @(posedge clk) begin
        if (rst)
            state <= IDLE;
        else
            state <= next_state;
    end

    // 2. Next-state logic
    always @(*) begin
        next_state = state;

        case (state)
            IDLE: begin
                if (start)
                    next_state = SEND;
            end

            SEND: begin
                if (bit_count == 2'd3)
                    next_state = DONE;
            end

            DONE: begin
                next_state = IDLE;
            end

            default: begin
                next_state = IDLE;
            end
        endcase
    end

    // 3. Datapath: shift_reg, bit_count, serial_out
    always @(posedge clk) begin
        if (rst) begin
            shift_reg  <= 4'b0000;
            bit_count  <= 2'd0;
            serial_out <= 1'b0;
        end else begin
            case (state)
                IDLE: begin
                    serial_out <= 1'b0;
                    bit_count  <= 2'd0;

                    if (start) begin
                        shift_reg <= data_in;
                    end
                end

                SEND: begin
                    serial_out <= shift_reg[0];
                    shift_reg  <= shift_reg >> 1;

                    if (bit_count == 2'd3)
                        bit_count <= 2'd0;
                    else
                        bit_count <= bit_count + 2'd1;
                end

                DONE: begin
                    serial_out <= 1'b0;
                    bit_count  <= 2'd0;
                end

                default: begin
                    shift_reg  <= 4'b0000;
                    bit_count  <= 2'd0;
                    serial_out <= 1'b0;
                end
            endcase
        end
    end

    // 4. Output logic
    always @(*) begin
        busy = 1'b0;
        done = 1'b0;

        case (state)
            SEND: begin
                busy = 1'b1;
                done = 1'b0;
            end

            DONE: begin
                busy = 1'b0;
                done = 1'b1;
            end

            default: begin
                busy = 1'b0;
                done = 1'b0;
            end
        endcase
    end

endmodule