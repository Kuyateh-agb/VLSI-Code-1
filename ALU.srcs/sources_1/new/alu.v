`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Alfred Kuyateh
module alu( A,B, ALU, COUT);
input [31:0] A, B;
input [2:0] ALU;
output reg [31:0] COUT;

// ALU with case
always @(*)
    begin
    case(ALU)
    3'b000: COUT = A & B;
    3'b001: COUT = A | B;
    3'b010: COUT = A + B;
    3'b110: COUT = A - B;
    3'b111: COUT = (A<B)? 32'd1:32'd0;
    default: COUT = 1'b0;
    endcase
    end
endmodule
