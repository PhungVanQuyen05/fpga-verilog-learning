`timescale 1ns / 1ps

module tb_UART_LOOPBACK;

    reg clk;
    reg rst;
    reg rx;

    wire baud_tick;
    wire tx_out;

    // baud_gen dùng cho UART_TX
    // CLK_FREQ = 100, BAUD_RATE = 10
    // => 1 bit = 10 chu kỳ clk = 100ns
    baud_gen #(
        .CLK_FREQ(100),
        .BAUD_RATE(10)
    ) u_baud_gen (
        .clk(clk),
        .rst(rst),
        .baud_tick(baud_tick)
    );

    // Gọi top loopback
    UART_LOOPBACK uut (
        .clk(clk),
        .rst(rst),
        .rx(rx),
        .baud_tick(baud_tick),
        .tx_out(tx_out)
    );

    // Clock 10ns
    initial begin
        clk = 0;
    end

    always #5 clk = ~clk;

    // Gửi 1 bit UART vào chân rx
    task send_bit;
        input bit_value;
        begin
            rx = bit_value;
            #100;   // giữ 1 bit trong 100ns = 10 clock
        end
    endtask

    // Gửi 1 byte UART 8N1 vào rx
    task send_byte;
        input [7:0] data;
        integer i;
        begin
            // start bit
            send_bit(1'b0);

            // data bits, LSB first
            for (i = 0; i < 8; i = i + 1) begin
                send_bit(data[i]);
            end

            // stop bit
            send_bit(1'b1);
        end
    endtask

    initial begin
        $dumpfile("UART_LOOPBACK.vcd");
        $dumpvars(0, tb_UART_LOOPBACK);

        rst = 1;
        rx  = 1'b1;   // UART idle = 1

        #30;
        rst = 0;

        #50;

        // Gửi byte AD vào RX
        send_byte(8'b1010_1101);

        // Đợi TX gửi ngược lại
        #2000;

        $finish;
    end

endmodule