`timescale 1ns/1ps

module tb_Serial_sender_4bit;

    reg clk;
    reg rst;
    reg start;
    reg [3:0] data_in;

    wire serial_out;
    wire busy;
    wire done;

    Serial_sender_4bit uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .data_in(data_in),
        .serial_out(serial_out),
        .busy(busy),
        .done(done)
    );

    // Clock chu kỳ 10ns
    always #5 clk = ~clk;

    // Tạo xung start dài 1 chu kỳ clock
    task pulse_start;
    begin
        @(negedge clk);
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;
    end
    endtask

    initial begin
        $dumpfile("Serial_sender_4bit.vcd");
        $dumpvars(0, tb_Serial_sender_4bit);

        clk = 0;
        rst = 1;
        start = 0;
        data_in = 4'b0000;

        // Reset 2 chu kỳ
        repeat (2) @(posedge clk);
        rst = 0;

        @(negedge clk);

        // ==========================
        // Test 1: data_in = 1011
        // Gửi LSB trước:
        // data_in[0] = 1
        // data_in[1] = 1
        // data_in[2] = 0
        // data_in[3] = 1
        // serial_out kỳ vọng: 1, 1, 0, 1
        // ==========================
        data_in = 4'b1011;
        pulse_start();

        // Chờ gửi xong
        repeat (8) @(negedge clk);

        // ==========================
        // Test 2: data_in = 0101
        // LSB trước: 1, 0, 1, 0
        // ==========================
        data_in = 4'b0101;
        pulse_start();

        repeat (8) @(negedge clk);

        // ==========================
        // Test 3: data_in = 1110
        // LSB trước: 0, 1, 1, 1
        // ==========================
        data_in = 4'b1110;
        pulse_start();

        repeat (8) @(negedge clk);

        $finish;
    end

    initial begin
        $monitor("time=%0t | rst=%b | start=%b | data_in=%b | state=%0d | next_state=%0d | shift_reg=%b | bit_count=%0d | serial_out=%b | busy=%b | done=%b",
                 $time, rst, start, data_in,
                 uut.state, uut.next_state, uut.shift_reg, uut.bit_count,
                 serial_out, busy, done);
    end

endmodule