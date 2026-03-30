`timescale 1ns/1ps
module top_level(
    input wire[7:0] message,
    input wire reset_n,
    input wire clk,
    output wire [7:0] encrypted    
);


wire [15:0] cipherWire;

wire [7:0] encrypted_messageWire;


assign encrypted = encrypted_messageWire;

LFSR u_lfsr(.r(cipherWire), .clk(clk), .reset_n(reset_n));
payload u_payload(.cipher(cipherWire), .message(message), .cipherText(encrypted_messageWire));



endmodule
