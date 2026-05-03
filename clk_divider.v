`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.04.2026 13:16:00
// Design Name: 
// Module Name: clk_divider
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


module clk_divider(
 input clk,
 input rst,
 output reg clk_out );
 
 reg [25:0]count;
 
always @(posedge clk or posedge rst) begin

if(rst) begin
count<=0;
clk_out<=0;
end else begin if(count==2499999) begin
count <= 0;
clk_out <= ~clk_out;
end else begin
count<=count+1;
end
end
end
 endmodule
