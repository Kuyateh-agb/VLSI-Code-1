`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Alfred Kuyateh
module alu_tb;
reg [31:0] A,B;
reg [2:0] ALU;
wire [31:0] COUT;

alu myALU(A,B,ALU,COUT);
   initial
    begin
    $monitor("ALU = %b, A = %d, B = %d, Cout = %d",ALU,A,B,COUT);
    ALU = 000; A = 32'd4; B = 32'd4;   #10
    ALU = 001; A = 32'd3; B = 32'd4;   #10
    ALU = 010; A = 32'd12; B = 32'd8;  #10
    ALU = 111; A = 32'd10; B = 32'd12; #10
    ALU = 110; A = 32'd15; B = 32'd15; #10
    ALU = 010; A = 32'd5;  B = 32'd7;  #10
    ALU = 110; A = 32'd9; B = 32'd7;   #10
    ALU = 001; A = 32'd6; B = 32'd5;   #10
    $finish;
    end
endmodule
