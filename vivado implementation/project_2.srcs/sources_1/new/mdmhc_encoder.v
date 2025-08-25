`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.03.2025 20:36:24
// Design Name: 
// Module Name: mdmhc_encoder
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


module MDMHC_Encoder(
    input clock,
    input reset,
    input [31:0] data_in,
    output [67:0] data_out
);
    // Matrix representation (2x4 matrix with 4-bit symbols)
    wire matrix [0:1][0:3];
    
    // Horizontal parity bits (5 bits to handle overflow)
    reg [7:0] h_parity;
       
    // Hamming code parity bits (3 bits per 4-bit symbol)
    reg [2:0] hamming_parity [0:7];
    
    wire [67:0] encoded_data;
    
    // Matrix mapping - organize 32-bit data into 2x4 matrix of 4-bit symbols
    assign matrix[0][0] = data_in[3:0];
    assign matrix[0][1] = data_in[7:4];
    assign matrix[0][2] = data_in[11:8];
    assign matrix[0][3] = data_in[15:12];
    assign matrix[1][0] = data_in[19:16];
    assign matrix[1][1] = data_in[23:20];
    assign matrix[1][2] = data_in[27:24];
    assign matrix[1][3] = data_in[31:28];
    
    // Calculate horizontal parity bits using adder operations
    always @(*) begin
        h_parity[0] = matrix[0][0] + matrix[0][2];
        h_parity[1] = matrix[0][1] + matrix[0][3];
        h_parity[2] = matrix[1][0] + matrix[1][2];
        h_parity[3] = matrix[1][1] + matrix[1][3];
    end
    
    // Calculate vertical parity bits using XOR operations
	reg [15:0] vertical_parity;
	integer i;
 
    always @(*) begin
	for( i=0; i< 16; i = i + 1) begin
		vertical_parity[i] = data_in[i] ^ data_in[i+16];
	end
        
    end
    
	assign encoded_data = {vertical_parity, h_parity, data_in};
    
    // For simplicity, in this implementation we just pass through the data
    // In a full implementation, we would append all parity bits
    assign data_out = encoded_data;
    
endmodule
