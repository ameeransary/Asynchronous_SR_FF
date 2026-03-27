`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.09.2025 11:21:57
// Design Name: 
// Module Name: SR_FF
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


module SR_FF(input CLK,S,R, output reg Q);
always @(posedge CLK or posedge S or negedge R)
begin
if (R && ~S)
Q <= 1'b0;          
else if (S && ~R)
Q <= 1'b1;          
else if (S && R)
Q <= 1'bx;          
else
Q <= Q;       
end
endmodule
