`timescale 1ns/1ps
module LFSR (
    input wire reset_n,
    input wire clk,
    output reg [15:0] r);

    wire temp;
    assign temp = r[10] ^ (r[12]^(r[14]^r[15]));

    always @ (posedge clk or negedge reset_n) begin
    
    if(!reset_n) begin
        r <= 16'hA5A5;
    end else begin
        r <= {temp, r[15:1]};
    end
        
    end
        

endmodule

    