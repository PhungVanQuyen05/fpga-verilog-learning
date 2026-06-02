`timescale 1ns / 1ps

module tb_UART_TX;

    reg clk;
    reg rst;
    reg start;
    reg [7:0] data_in;

    wire baud_tick;
    wire tx;
    wire busy;
    wire done;

    // Gọi baud_gen
    // Dùng CLK_FREQ = 100, BAUD_RATE = 10 để mô phỏng dễ nhìn
    // => cứ 10 chu kỳ clk thì baud_tick nháy 1 lần
    baud_gen #(
        .CLK_FREQ(100),
        .BAUD_RATE(10)
    ) u_baud_gen (
        .clk(clk),
        .rst(rst),
        .baud_tick(baud_tick)
    );

    // Gọi UART_TX
    UART_TX u_uart_tx (
        .clk(clk),
        .rst(rst),
        .start(start),
        .baud_tick(baud_tick),
        .data_in(data_in),
        .tx(tx),
        .busy(busy),
        .done(done)
    );

    // Tạo clock chu kỳ 10ns
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("UART_TX.vcd");
        $dumpvars(0, tb_UART_TX);

        // Giá trị ban đầu
        rst = 1;
        start = 0;
        data_in = 8'b0000_0000;

        #30;
        rst = 0;

        // Gửi byte 1010_1101
        // UART sẽ gửi LSB trước: 1 0 1 1 0 1 0 1
        data_in = 8'b1010_1101;

        #20;
        start = 1;
        #10;
        start = 0;

        // Đợi truyền xong
        #1500;

        $finish;
    end

endmodule