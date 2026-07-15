`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.07.2026 22:51:24
// Design Name: 
// Module Name: srff_tb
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


module srff_tb;

reg clk;
reg rst;
reg s;
reg r;

wire q;
wire qbar;

srff dut (
    .clk(clk),
    .rst(rst),
    .s(s),
    .r(r),
    .q(q),
    .qbar(qbar)
);

// Clock Generation
initial
begin
    clk = 1'b0;
    forever #10 clk = ~clk;
end

// Test Stimulus
initial
begin

    // Initialize
    rst = 1'b1;
    s   = 1'b0;
    r   = 1'b0;

    // Asynchronous Reset
    #20 rst = 1'b0;
    #20 rst = 1'b1;

    // Hold
    #20 s = 1'b0; r = 1'b0;

    // Set
    #20 s = 1'b1; r = 1'b0;

    // Hold
    #20 s = 1'b0; r = 1'b0;

    // Reset
    #20 s = 1'b0; r = 1'b1;

    // Invalid Condition
    #20 s = 1'b1; r = 1'b1;

    // Hold
    #20 s = 1'b0; r = 1'b0;

    #150 $finish;

end

// Monitor
initial
begin
    $monitor("Time=%0t | rst=%b | clk=%b | S=%b | R=%b | Q=%b | Qbar=%b",
              $time, rst, clk, s, r, q, qbar);
end

endmodule