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
input wire [15:0] sw,//swtiches represented
output wire [15:0] led// lights for output
    );
    
    
    //2 to 1 MUX
TwoOneMUX M1 (.i0(sw[0]),
.i1(sw[1]),
.sel(sw[2]),
.out(led[0])
);


//4 to 1 MUX
FourOneMUX M2 (.i(sw[6:3]),
.sel(sw[8:7]),
.out(led[1])
);


//three to eight decoder stuff MUX
ThreeEightDec D1 (.d(sw[11:9]),
.en(sw[12]),
.y(led[7:0])
);


FourSixteenDec D2 (.d(sw[15:12]),
.en(sw[12]),
.y(led[15:0])
);
    
    
endmodule

module TwoOneMUX
(
input wire i0, 
input wire i1, 
input wire sel,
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
input wire [2:0] d, 
input en,
output reg [7:0] y
    );
    
always @* 
    begin
        y <= 8'b00000000;
        if(en)
        y[d] = 1'b1;
    end
    
endmodule




module FourOneMUX
(
    input wire [3:0] i,
    input wire [1:0] sel,
    output wire out
);

    wire MUX0;
    wire MUX1;

    // First layer: Two 2-to-1 MUXes
    TwoOneMUX M1 (
        .i0(i[0]),
        .i1(i[1]),
        .sel(sel[0]),
        .out(MUX0)
    );

    TwoOneMUX M2 (
        .i0(i[2]),
        .i1(i[3]),
        .sel(sel[0]),
        .out(MUX1)
    );

    // Second layer: Final 2-to-1 MUX
    TwoOneMUX M3 (
        .i0(MUX0),
        .i1(MUX1),
        .sel(sel[1]),
        .out(out)
    );

endmodule



module FourSixteenDec(
input wire [3:0] d, 
input wire en,
output wire [15:0] y
    );
// Lower 8 outputs (0-7)
    ThreeEightDec low (
        .d(d[2:0]),
        .en(en & ~d[3]),
        .y(y[7:0])
    );

    // Upper 8 outputs (8-15)
    ThreeEightDec up (
        .d(d[2:0]),
        .en(en & d[3]),
        .y(y[15:8])
    );

    
endmodule

