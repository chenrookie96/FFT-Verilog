// Complex Multiplier
// Computes: (a_real + j*a_imag) * (b_real + j*b_imag)
// Fixed-point format: Q4.12 (1 sign bit + 4 integer bits + 12 fractional bits)
// Range: -16.0 to +15.999755859375

`timescale 1ns / 1ps

module complex_mult(
    input  signed [16:0] a_real,    // Input A real part (Q4.12)
    input  signed [16:0] a_imag,    // Input A imaginary part (Q4.12)
    input  signed [16:0] b_real,    // Input B real part (Q4.12, twiddle factor)
    input  signed [16:0] b_imag,    // Input B imaginary part (Q4.12)
    output signed [16:0] p_real,    // Output P real part (Q4.12)
    output signed [16:0] p_imag     // Output P imaginary part (Q4.12)
);

// Intermediate results (34-bit because 17-bit x 17-bit = 34-bit)
wire signed [33:0] ar_br;  // a_real * b_real
wire signed [33:0] ai_bi;  // a_imag * b_imag
wire signed [33:0] ar_bi;  // a_real * b_imag
wire signed [33:0] ai_br;  // a_imag * b_real

// Perform four multiplications
assign ar_br = a_real * b_real;
assign ai_bi = a_imag * b_imag;
assign ar_bi = a_real * b_imag;
assign ai_br = a_imag * b_real;

// Complex multiplication formula:
// Real part = a_real*b_real - a_imag*b_imag
// Imag part = a_real*b_imag + a_imag*b_real

// Adjust decimal point (divide by 4096 = 2^12 for Q4.12 format)
wire signed [33:0] temp_real;
wire signed [33:0] temp_imag;

assign temp_real = ar_br - ai_bi;
assign temp_imag = ar_bi + ai_br;

// Right shift by 12 bits to adjust for Q4.12 format (equivalent to dividing by 4096)
// Use arithmetic right shift to preserve sign
assign p_real = temp_real >>> 12;
assign p_imag = temp_imag >>> 12;

endmodule
