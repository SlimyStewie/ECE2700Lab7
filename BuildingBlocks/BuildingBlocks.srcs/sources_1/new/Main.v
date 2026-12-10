`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 11:10:04 PM
// Design Name: 
// Module Name: LightsAndSwitches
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


module LightsAndSwitches(

    );
endmodule

module TwoOneMUX
(
input i0, 
input i1, 
input sel,
output reg out
    );
  
always @* 
    begin
        if(sel)
          out <= i1;
        else
          out <= i0;
    end
endmodule


module ThreeEightDec(
input reg [2:0] d, 
input en,
output reg [7:0] y
    );
    
always @* 
    begin
        y <= 8'b00000000;
        y[d] = 1'b1;
    end
    
endmodule



module FourOneMUX
(
input i0, 
input i1, 
input i2, 
input i3, 
input sel[1:0],
output reg out
    );
  reg MUX0;
  reg MUX1;
  
always @* 
    begin
       MUX0 <= TwoOneMUX(i0,i1,sel[0]);
       MUX1 <= TwoOneMUX(i2,i3,sel[0]);
       out <= TwoOneMUX(MUX0,MUX1,sel[1]);
    end
endmodule
