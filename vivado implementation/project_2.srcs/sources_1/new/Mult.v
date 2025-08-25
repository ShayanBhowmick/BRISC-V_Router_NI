`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.03.2025 11:53:00
// Design Name: 
// Module Name: Mult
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


module Mult(
     input [31:0] a,
     input [31:0] b,
     input [31:0] c,
     input [1:0] select_line,
     output reg [31:0] mux_output
    );

   always @(a,b,c,select_line)
   begin
   if(select_line ==2'b10 )
   mux_output = c;
   else if(select_line ==2'b01 )
   mux_output = b;
   else
   mux_output = a;
   
   $display("time:%d,value:%d",$time,mux_output);
   end
endmodule