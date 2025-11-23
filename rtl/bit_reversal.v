// Bit Reversal Module for 32-point FFT
// Reorders input data in bit-reversed order
// Example: index 1 (00001) -> 16 (10000)
//          index 2 (00010) -> 8  (01000)

`timescale 1ns / 1ps

module bit_reversal(
    // Input data (natural order)
    input  signed [16:0] x_in_real_0,  input  signed [16:0] x_in_imag_0,
    input  signed [16:0] x_in_real_1,  input  signed [16:0] x_in_imag_1,
    input  signed [16:0] x_in_real_2,  input  signed [16:0] x_in_imag_2,
    input  signed [16:0] x_in_real_3,  input  signed [16:0] x_in_imag_3,
    input  signed [16:0] x_in_real_4,  input  signed [16:0] x_in_imag_4,
    input  signed [16:0] x_in_real_5,  input  signed [16:0] x_in_imag_5,
    input  signed [16:0] x_in_real_6,  input  signed [16:0] x_in_imag_6,
    input  signed [16:0] x_in_real_7,  input  signed [16:0] x_in_imag_7,
    input  signed [16:0] x_in_real_8,  input  signed [16:0] x_in_imag_8,
    input  signed [16:0] x_in_real_9,  input  signed [16:0] x_in_imag_9,
    input  signed [16:0] x_in_real_10, input  signed [16:0] x_in_imag_10,
    input  signed [16:0] x_in_real_11, input  signed [16:0] x_in_imag_11,
    input  signed [16:0] x_in_real_12, input  signed [16:0] x_in_imag_12,
    input  signed [16:0] x_in_real_13, input  signed [16:0] x_in_imag_13,
    input  signed [16:0] x_in_real_14, input  signed [16:0] x_in_imag_14,
    input  signed [16:0] x_in_real_15, input  signed [16:0] x_in_imag_15,
    input  signed [16:0] x_in_real_16, input  signed [16:0] x_in_imag_16,
    input  signed [16:0] x_in_real_17, input  signed [16:0] x_in_imag_17,
    input  signed [16:0] x_in_real_18, input  signed [16:0] x_in_imag_18,
    input  signed [16:0] x_in_real_19, input  signed [16:0] x_in_imag_19,
    input  signed [16:0] x_in_real_20, input  signed [16:0] x_in_imag_20,
    input  signed [16:0] x_in_real_21, input  signed [16:0] x_in_imag_21,
    input  signed [16:0] x_in_real_22, input  signed [16:0] x_in_imag_22,
    input  signed [16:0] x_in_real_23, input  signed [16:0] x_in_imag_23,
    input  signed [16:0] x_in_real_24, input  signed [16:0] x_in_imag_24,
    input  signed [16:0] x_in_real_25, input  signed [16:0] x_in_imag_25,
    input  signed [16:0] x_in_real_26, input  signed [16:0] x_in_imag_26,
    input  signed [16:0] x_in_real_27, input  signed [16:0] x_in_imag_27,
    input  signed [16:0] x_in_real_28, input  signed [16:0] x_in_imag_28,
    input  signed [16:0] x_in_real_29, input  signed [16:0] x_in_imag_29,
    input  signed [16:0] x_in_real_30, input  signed [16:0] x_in_imag_30,
    input  signed [16:0] x_in_real_31, input  signed [16:0] x_in_imag_31,
    
    // Output data (bit-reversed order)
    output signed [16:0] x_out_real_0,  output signed [16:0] x_out_imag_0,
    output signed [16:0] x_out_real_1,  output signed [16:0] x_out_imag_1,
    output signed [16:0] x_out_real_2,  output signed [16:0] x_out_imag_2,
    output signed [16:0] x_out_real_3,  output signed [16:0] x_out_imag_3,
    output signed [16:0] x_out_real_4,  output signed [16:0] x_out_imag_4,
    output signed [16:0] x_out_real_5,  output signed [16:0] x_out_imag_5,
    output signed [16:0] x_out_real_6,  output signed [16:0] x_out_imag_6,
    output signed [16:0] x_out_real_7,  output signed [16:0] x_out_imag_7,
    output signed [16:0] x_out_real_8,  output signed [16:0] x_out_imag_8,
    output signed [16:0] x_out_real_9,  output signed [16:0] x_out_imag_9,
    output signed [16:0] x_out_real_10, output signed [16:0] x_out_imag_10,
    output signed [16:0] x_out_real_11, output signed [16:0] x_out_imag_11,
    output signed [16:0] x_out_real_12, output signed [16:0] x_out_imag_12,
    output signed [16:0] x_out_real_13, output signed [16:0] x_out_imag_13,
    output signed [16:0] x_out_real_14, output signed [16:0] x_out_imag_14,
    output signed [16:0] x_out_real_15, output signed [16:0] x_out_imag_15,
    output signed [16:0] x_out_real_16, output signed [16:0] x_out_imag_16,
    output signed [16:0] x_out_real_17, output signed [16:0] x_out_imag_17,
    output signed [16:0] x_out_real_18, output signed [16:0] x_out_imag_18,
    output signed [16:0] x_out_real_19, output signed [16:0] x_out_imag_19,
    output signed [16:0] x_out_real_20, output signed [16:0] x_out_imag_20,
    output signed [16:0] x_out_real_21, output signed [16:0] x_out_imag_21,
    output signed [16:0] x_out_real_22, output signed [16:0] x_out_imag_22,
    output signed [16:0] x_out_real_23, output signed [16:0] x_out_imag_23,
    output signed [16:0] x_out_real_24, output signed [16:0] x_out_imag_24,
    output signed [16:0] x_out_real_25, output signed [16:0] x_out_imag_25,
    output signed [16:0] x_out_real_26, output signed [16:0] x_out_imag_26,
    output signed [16:0] x_out_real_27, output signed [16:0] x_out_imag_27,
    output signed [16:0] x_out_real_28, output signed [16:0] x_out_imag_28,
    output signed [16:0] x_out_real_29, output signed [16:0] x_out_imag_29,
    output signed [16:0] x_out_real_30, output signed [16:0] x_out_imag_30,
    output signed [16:0] x_out_real_31, output signed [16:0] x_out_imag_31
);

// Bit reversal mapping for 32 points (5 bits)
// Natural order -> Bit-reversed order
// 0  (00000) -> 0  (00000)
// 1  (00001) -> 16 (10000)
// 2  (00010) -> 8  (01000)
// 3  (00011) -> 24 (11000)
// ... and so on

assign x_out_real_0  = x_in_real_0;   assign x_out_imag_0  = x_in_imag_0;   // 0 -> 0
assign x_out_real_1  = x_in_real_16;  assign x_out_imag_1  = x_in_imag_16;  // 1 -> 16
assign x_out_real_2  = x_in_real_8;   assign x_out_imag_2  = x_in_imag_8;   // 2 -> 8
assign x_out_real_3  = x_in_real_24;  assign x_out_imag_3  = x_in_imag_24;  // 3 -> 24
assign x_out_real_4  = x_in_real_4;   assign x_out_imag_4  = x_in_imag_4;   // 4 -> 4
assign x_out_real_5  = x_in_real_20;  assign x_out_imag_5  = x_in_imag_20;  // 5 -> 20
assign x_out_real_6  = x_in_real_12;  assign x_out_imag_6  = x_in_imag_12;  // 6 -> 12
assign x_out_real_7  = x_in_real_28;  assign x_out_imag_7  = x_in_imag_28;  // 7 -> 28
assign x_out_real_8  = x_in_real_2;   assign x_out_imag_8  = x_in_imag_2;   // 8 -> 2
assign x_out_real_9  = x_in_real_18;  assign x_out_imag_9  = x_in_imag_18;  // 9 -> 18
assign x_out_real_10 = x_in_real_10;  assign x_out_imag_10 = x_in_imag_10;  // 10 -> 10
assign x_out_real_11 = x_in_real_26;  assign x_out_imag_11 = x_in_imag_26;  // 11 -> 26
assign x_out_real_12 = x_in_real_6;   assign x_out_imag_12 = x_in_imag_6;   // 12 -> 6
assign x_out_real_13 = x_in_real_22;  assign x_out_imag_13 = x_in_imag_22;  // 13 -> 22
assign x_out_real_14 = x_in_real_14;  assign x_out_imag_14 = x_in_imag_14;  // 14 -> 14
assign x_out_real_15 = x_in_real_30;  assign x_out_imag_15 = x_in_imag_30;  // 15 -> 30
assign x_out_real_16 = x_in_real_1;   assign x_out_imag_16 = x_in_imag_1;   // 16 -> 1
assign x_out_real_17 = x_in_real_17;  assign x_out_imag_17 = x_in_imag_17;  // 17 -> 17
assign x_out_real_18 = x_in_real_9;   assign x_out_imag_18 = x_in_imag_9;   // 18 -> 9
assign x_out_real_19 = x_in_real_25;  assign x_out_imag_19 = x_in_imag_25;  // 19 -> 25
assign x_out_real_20 = x_in_real_5;   assign x_out_imag_20 = x_in_imag_5;   // 20 -> 5
assign x_out_real_21 = x_in_real_21;  assign x_out_imag_21 = x_in_imag_21;  // 21 -> 21
assign x_out_real_22 = x_in_real_13;  assign x_out_imag_22 = x_in_imag_13;  // 22 -> 13
assign x_out_real_23 = x_in_real_29;  assign x_out_imag_23 = x_in_imag_29;  // 23 -> 29
assign x_out_real_24 = x_in_real_3;   assign x_out_imag_24 = x_in_imag_3;   // 24 -> 3
assign x_out_real_25 = x_in_real_19;  assign x_out_imag_25 = x_in_imag_19;  // 25 -> 19
assign x_out_real_26 = x_in_real_11;  assign x_out_imag_26 = x_in_imag_11;  // 26 -> 11
assign x_out_real_27 = x_in_real_27;  assign x_out_imag_27 = x_in_imag_27;  // 27 -> 27
assign x_out_real_28 = x_in_real_7;   assign x_out_imag_28 = x_in_imag_7;   // 28 -> 7
assign x_out_real_29 = x_in_real_23;  assign x_out_imag_29 = x_in_imag_23;  // 29 -> 23
assign x_out_real_30 = x_in_real_15;  assign x_out_imag_30 = x_in_imag_15;  // 30 -> 15
assign x_out_real_31 = x_in_real_31;  assign x_out_imag_31 = x_in_imag_31;  // 31 -> 31

endmodule
