`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.07.2026 22:50:45
// Design Name: 
// Module Name: srff
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module srff (
    input  wire clk,
    input  wire rst,
    input  wire s,
    input  wire r,
    output reg  q,
    output wire qbar
);

always @(posedge clk or negedge rst)
begin
    if (!rst)
        q <= 1'b0;
    else
    begin
        case ({s, r})
            2'b00: q <= q;      // Hold
            2'b01: q <= 1'b0;   // Reset
            2'b10: q <= 1'b1;   // Set
            2'b11: q <= 1'bx;   // Invalid State
        endcase
    end
end

assign qbar = ~q;

endmodule