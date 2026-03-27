`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.09.2025 11:29:20
// Design Name: 
// Module Name: SR_FF_tb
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


module SR_FF_tb;
reg CLK=0,S,R;
wire Q;
SR_FF dut(.CLK(CLK),.S(S),.R(R),.Q(Q));
always  #10 CLK=~CLK;
initial
begin
S=0;R=0;
#10 S=0;R=1;
#10 S=1;R=0;
#10 S=1;R=1;
$finish;
$monitor("time=%ot,S=%0b,R=%0b,CLK=%0b,Q=%0b",$time,S,R,CLK,Q);
end
endmodule
