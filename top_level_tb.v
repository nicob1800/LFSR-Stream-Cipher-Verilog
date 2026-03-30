`timescale 1ns/1ps
module top_level_tb();

reg clk;
reg reset_n;
reg [7:0] message;

wire [7:0] encrypted;

initial begin
    $dumpfile("top_level_tb.vcd");
    $dumpvars(0, top_level_tb);
    clk = 0;
    reset_n = 1;
    message = 8'h41;
    #5 reset_n = 0;
    #5 reset_n = 1;
    $monitor("Time: %0t | Reset: %b | Msg: %h | Enc: %h", $time, reset_n, message, encrypted);
    #200 $finish;
end

always #5 clk = ~clk;

top_level u_top_level(.clk(clk), .reset_n(reset_n), .message(message), .encrypted(encrypted));



endmodule