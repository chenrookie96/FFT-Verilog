// Butterfly Unit - Variable Width Version
// Output width = Input width + 1 (prevent overflow)

`timescale 1ns / 1ps

module butterfly #(
    parameter IWIDTH = 17  // Input bit width
)(
    input  signed [IWIDTH-1:0] x_real,
    input  signed [IWIDTH-1:0] x_imag,
    input  signed [IWIDTH-1:0] y_real,
    input  signed [IWIDTH-1:0] y_imag,
    input  signed [16:0] w_real,      // Twiddle factor fixed at 17-bit Q4.12
    input  signed [16:0] w_imag,
    
    output signed [IWIDTH:0] p_real,
    output signed [IWIDTH:0] p_imag,
    output signed [IWIDTH:0] q_real,
    output signed [IWIDTH:0] q_imag
);

// Compute Y * W (complex multiplication)
wire signed [IWIDTH+16:0] ar_br = y_real * w_real;
wire signed [IWIDTH+16:0] ai_bi = y_imag * w_imag;
wire signed [IWIDTH+16:0] ar_bi = y_real * w_imag;
wire signed [IWIDTH+16:0] ai_br = y_imag * w_real;

wire signed [IWIDTH+16:0] temp_real = ar_br - ai_bi;
wire signed [IWIDTH+16:0] temp_imag = ar_bi + ai_br;

// Right shift by 12 bits to adjust Q4.12 format
wire signed [IWIDTH-1:0] yw_real = temp_real >>> 12;
wire signed [IWIDTH-1:0] yw_imag = temp_imag >>> 12;

// Compute P = X + Y*W and Q = X - Y*W
// Output automatically extends to IWIDTH+1 bits
assign p_real = x_real + yw_real;
assign p_imag = x_imag + yw_imag;
assign q_real = x_real - yw_real;
assign q_imag = x_imag - yw_imag;

endmodule
