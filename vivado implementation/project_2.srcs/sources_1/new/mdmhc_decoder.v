`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.03.2025 22:25:22
// Design Name: 
// Module Name: mdmhc_decoder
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


module MDMHC_Decoder(
    input clock,
    input reset,
    input [67:0] data_in,
    output [31:0] data_out
);
    // Matrix representation for received data
    wire matrix [0:1][0:3];
    
    // Horizontal and vertical parity recalculation
    reg [19:0] h_receiver ;
    reg [15:0] v_receiver ;
    
    // Matrix mapping - organize 32-bit data into 2x4 matrix of 4-bit symbols
    assign matrix[0][0] = data_in[3:0];
    assign matrix[0][1] = data_in[7:4];
    assign matrix[0][2] = data_in[11:8];
    assign matrix[0][3] = data_in[15:12];
    assign matrix[1][0] = data_in[19:16];
    assign matrix[1][1] = data_in[23:20];
    assign matrix[1][2] = data_in[27:24];
    assign matrix[1][3] = data_in[31:28];
    
    // Recalculate horizontal parity bits
    always @(*) begin
        h_receiver[0] = matrix[0][0] + matrix[0][2];
        h_receiver[1] = matrix[0][1] + matrix[0][3];
        h_receiver[2] = matrix[1][0] + matrix[1][2];
        h_receiver[3] = matrix[1][1] + matrix[1][3];
    end
    
    // Calculate vertical parity bits using XOR operations
	integer i;
 
    always @(*) begin
	for(i=0; i< 16; i = i+1) begin
		v_receiver[i] = data_in[i] ^ data_in[i+16];
	end
        
    end

	//symbolic vector
	wire [19:0] sym_vec_h;
	assign sym_vec_h = h_receiver ^ data_in[51:32];
	wire [15:0] sym_vec_v;
	assign sym_vec_v = v_receiver ^ data_in[67:52];

	reg [31:0] corrected_data;

    always @(*) begin
    corrected_data <= data_in;
	for(i=0; i< 16; i = i+1) begin
		corrected_data[i] = data_in[i] ^ sym_vec_v[i];
	end
        
    	end
    // For simplicity in this implementation, we're not including full error correction.
    // In a complete implementation, we would extract the sender's parity bits,
    // calculate syndromes, and correct errors based on the horizontal and vertical parity.
    assign data_out = corrected_data;
    
endmodule

