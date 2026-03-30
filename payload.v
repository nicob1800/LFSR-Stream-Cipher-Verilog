`timescale 1ns/1ps
module payload(
    input wire [15:0] cipher,
    input wire[7:0] message,
    output wire[7:0] cipherText
);

wire [7:0] ciphIn;
wire [7:0] enc;

assign ciphIn = cipher[7:0];
assign enc = ciphIn ^ message;
assign cipherText = enc;



endmodule