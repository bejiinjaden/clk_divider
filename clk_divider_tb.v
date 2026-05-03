`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.05.2026 22:52:00
// Design Name: 
// Module Name: clk_divider_tb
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


module clk_divider_tb;

reg clk;
reg rst;
wire clk_out;

clk_divider uut(
.clk(clk),
.rst(rst),
.clk_out(clk_out));

always #5 clk = ~clk;

initial begin
 clk = 0;
 rst = 1;
 
 #20;
 rst = 0;
 
 #1000000;
 
 $stop;
 end
endmodule
