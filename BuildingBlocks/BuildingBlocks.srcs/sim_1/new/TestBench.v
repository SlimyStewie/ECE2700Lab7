`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 12:20:14 PM
// Design Name: 
// Module Name: TestBench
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


module TestBench(


    );
    
wire [15:0] sw;//swtiches represented
wire [15:0] led;// lights for output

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
.y(led[15:0])
);
endmodule
