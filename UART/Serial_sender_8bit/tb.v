`timescale 1ns/1ps

module tb_Serial_sender_8bit;

    reg clk;
    reg rst;
    reg start;
    reg [7:0] data_in;

    wire Serial_out;
    wire busy;
    wire done;

    // Gọi module cần test
    Serial_sender_8bit uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .data_in(data_in),
        .Serial_out(Serial_out),
        .busy(busy),
        .done(done)
    );

    // Tạo clock chu kỳ 10ns
    always #5 clk = ~clk;

    // Task tạo xung start dài 1 chu kỳ clock
    task pulse_start;
        input [7:0] data;
    begin
        @(negedge clk);
        data_in = data;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;
    end
    endtask

    initial begin
        $dumpfile("Serial_sender_8bit.vcd");
        $dumpvars(0, tb_Serial_sender_8bit);

        clk = 0;
        rst = 1;
        start = 0;
        data_in = 8'b0000_0000;

        // Reset 2 chu kỳ clock
        repeat (2) @(posedge clk);
        rst = 0;


        // Test 1
        // data_in = 1010_1101
        // Gửi LSB trước:
        // bit ra mong đợi: 1,0,1,1,0,1,0,1
        pulse_start(8'b1010_1101);
        repeat (12) @(negedge clk);

        // Test 2
        // data_in = 1100_0011
        // LSB trước:
        // bit ra mong đợi: 1,1,0,0,0,0,1,1
        pulse_start(8'b1100_0011);
        repeat (12) @(negedge clk);

        // Test 3
        // data_in = 1000_0000
        // LSB trước:
        // bit ra mong đợi: 0,0,0,0,0,0,0,1
        pulse_start(8'b1000_0000);
        repeat (12) @(negedge clk);

        $finish;
    end

    initial begin
        $monitor("time=%0t | rst=%b | start=%b | data_in=%b | state=%0d | next_state=%0d | shift_reg=%b | count=%0d | Serial_out=%b | busy=%b | done=%b",
                 $time, rst, start, data_in,
                 uut.state, uut.next_state, uut.shift_reg, uut.count,
                 Serial_out, busy, done);
    end

endmodule