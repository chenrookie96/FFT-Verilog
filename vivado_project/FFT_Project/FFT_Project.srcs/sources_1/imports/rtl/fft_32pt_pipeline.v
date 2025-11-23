// 32-Point FFT Module with Pipeline (Radix-2 DIT)
// 5-stage pipeline design for improved timing
// Input: 17-bit, Output: 22-bit
// Latency: 5 clock cycles, Throughput: 1 FFT per cycle (after pipeline fills)

`timescale 1ns / 1ps

module fft_32pt_pipeline(
    input clk,
    input rst_n,
    input valid_in,
    
    // 32 complex inputs (17-bit)
    input  signed [16:0] x0_real,   input  signed [16:0] x0_imag,
    input  signed [16:0] x1_real,   input  signed [16:0] x1_imag,
    input  signed [16:0] x2_real,   input  signed [16:0] x2_imag,
    input  signed [16:0] x3_real,   input  signed [16:0] x3_imag,
    input  signed [16:0] x4_real,   input  signed [16:0] x4_imag,
    input  signed [16:0] x5_real,   input  signed [16:0] x5_imag,
    input  signed [16:0] x6_real,   input  signed [16:0] x6_imag,
    input  signed [16:0] x7_real,   input  signed [16:0] x7_imag,
    input  signed [16:0] x8_real,   input  signed [16:0] x8_imag,
    input  signed [16:0] x9_real,   input  signed [16:0] x9_imag,
    input  signed [16:0] x10_real,  input  signed [16:0] x10_imag,
    input  signed [16:0] x11_real,  input  signed [16:0] x11_imag,
    input  signed [16:0] x12_real,  input  signed [16:0] x12_imag,
    input  signed [16:0] x13_real,  input  signed [16:0] x13_imag,
    input  signed [16:0] x14_real,  input  signed [16:0] x14_imag,
    input  signed [16:0] x15_real,  input  signed [16:0] x15_imag,
    input  signed [16:0] x16_real,  input  signed [16:0] x16_imag,
    input  signed [16:0] x17_real,  input  signed [16:0] x17_imag,
    input  signed [16:0] x18_real,  input  signed [16:0] x18_imag,
    input  signed [16:0] x19_real,  input  signed [16:0] x19_imag,
    input  signed [16:0] x20_real,  input  signed [16:0] x20_imag,
    input  signed [16:0] x21_real,  input  signed [16:0] x21_imag,
    input  signed [16:0] x22_real,  input  signed [16:0] x22_imag,
    input  signed [16:0] x23_real,  input  signed [16:0] x23_imag,
    input  signed [16:0] x24_real,  input  signed [16:0] x24_imag,
    input  signed [16:0] x25_real,  input  signed [16:0] x25_imag,
    input  signed [16:0] x26_real,  input  signed [16:0] x26_imag,
    input  signed [16:0] x27_real,  input  signed [16:0] x27_imag,
    input  signed [16:0] x28_real,  input  signed [16:0] x28_imag,
    input  signed [16:0] x29_real,  input  signed [16:0] x29_imag,
    input  signed [16:0] x30_real,  input  signed [16:0] x30_imag,
    input  signed [16:0] x31_real,  input  signed [16:0] x31_imag,
    
    // 32 complex outputs (22-bit)
    output reg signed [21:0] y0_real,   output reg signed [21:0] y0_imag,
    output reg signed [21:0] y1_real,   output reg signed [21:0] y1_imag,
    output reg signed [21:0] y2_real,   output reg signed [21:0] y2_imag,
    output reg signed [21:0] y3_real,   output reg signed [21:0] y3_imag,
    output reg signed [21:0] y4_real,   output reg signed [21:0] y4_imag,
    output reg signed [21:0] y5_real,   output reg signed [21:0] y5_imag,
    output reg signed [21:0] y6_real,   output reg signed [21:0] y6_imag,
    output reg signed [21:0] y7_real,   output reg signed [21:0] y7_imag,
    output reg signed [21:0] y8_real,   output reg signed [21:0] y8_imag,
    output reg signed [21:0] y9_real,   output reg signed [21:0] y9_imag,
    output reg signed [21:0] y10_real,  output reg signed [21:0] y10_imag,
    output reg signed [21:0] y11_real,  output reg signed [21:0] y11_imag,
    output reg signed [21:0] y12_real,  output reg signed [21:0] y12_imag,
    output reg signed [21:0] y13_real,  output reg signed [21:0] y13_imag,
    output reg signed [21:0] y14_real,  output reg signed [21:0] y14_imag,
    output reg signed [21:0] y15_real,  output reg signed [21:0] y15_imag,
    output reg signed [21:0] y16_real,  output reg signed [21:0] y16_imag,
    output reg signed [21:0] y17_real,  output reg signed [21:0] y17_imag,
    output reg signed [21:0] y18_real,  output reg signed [21:0] y18_imag,
    output reg signed [21:0] y19_real,  output reg signed [21:0] y19_imag,
    output reg signed [21:0] y20_real,  output reg signed [21:0] y20_imag,
    output reg signed [21:0] y21_real,  output reg signed [21:0] y21_imag,
    output reg signed [21:0] y22_real,  output reg signed [21:0] y22_imag,
    output reg signed [21:0] y23_real,  output reg signed [21:0] y23_imag,
    output reg signed [21:0] y24_real,  output reg signed [21:0] y24_imag,
    output reg signed [21:0] y25_real,  output reg signed [21:0] y25_imag,
    output reg signed [21:0] y26_real,  output reg signed [21:0] y26_imag,
    output reg signed [21:0] y27_real,  output reg signed [21:0] y27_imag,
    output reg signed [21:0] y28_real,  output reg signed [21:0] y28_imag,
    output reg signed [21:0] y29_real,  output reg signed [21:0] y29_imag,
    output reg signed [21:0] y30_real,  output reg signed [21:0] y30_imag,
    output reg signed [21:0] y31_real,  output reg signed [21:0] y31_imag,
    
    output reg valid_out
);

`include "twiddle_32pt.vh"

// Valid signal pipeline
reg valid_s1, valid_s2, valid_s3, valid_s4, valid_s5;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        valid_s1 <= 1'b0;
        valid_s2 <= 1'b0;
        valid_s3 <= 1'b0;
        valid_s4 <= 1'b0;
        valid_s5 <= 1'b0;
        valid_out <= 1'b0;
    end else begin
        valid_s1 <= valid_in;
        valid_s2 <= valid_s1;
        valid_s3 <= valid_s2;
        valid_s4 <= valid_s3;
        valid_s5 <= valid_s4;
        valid_out <= valid_s5;
    end
end

// ============================================================
// Bit Reversal (Input Reordering)
// ============================================================
wire signed [16:0] s0_0_real  = x0_real;   wire signed [16:0] s0_0_imag  = x0_imag;  // x0 -> br0
wire signed [16:0] s0_1_real  = x16_real;   wire signed [16:0] s0_1_imag  = x16_imag;  // x16 -> br1
wire signed [16:0] s0_2_real  = x8_real;   wire signed [16:0] s0_2_imag  = x8_imag;  // x8 -> br2
wire signed [16:0] s0_3_real  = x24_real;   wire signed [16:0] s0_3_imag  = x24_imag;  // x24 -> br3
wire signed [16:0] s0_4_real  = x4_real;   wire signed [16:0] s0_4_imag  = x4_imag;  // x4 -> br4
wire signed [16:0] s0_5_real  = x20_real;   wire signed [16:0] s0_5_imag  = x20_imag;  // x20 -> br5
wire signed [16:0] s0_6_real  = x12_real;   wire signed [16:0] s0_6_imag  = x12_imag;  // x12 -> br6
wire signed [16:0] s0_7_real  = x28_real;   wire signed [16:0] s0_7_imag  = x28_imag;  // x28 -> br7
wire signed [16:0] s0_8_real  = x2_real;   wire signed [16:0] s0_8_imag  = x2_imag;  // x2 -> br8
wire signed [16:0] s0_9_real  = x18_real;   wire signed [16:0] s0_9_imag  = x18_imag;  // x18 -> br9
wire signed [16:0] s0_10_real  = x10_real;   wire signed [16:0] s0_10_imag  = x10_imag;  // x10 -> br10
wire signed [16:0] s0_11_real  = x26_real;   wire signed [16:0] s0_11_imag  = x26_imag;  // x26 -> br11
wire signed [16:0] s0_12_real  = x6_real;   wire signed [16:0] s0_12_imag  = x6_imag;  // x6 -> br12
wire signed [16:0] s0_13_real  = x22_real;   wire signed [16:0] s0_13_imag  = x22_imag;  // x22 -> br13
wire signed [16:0] s0_14_real  = x14_real;   wire signed [16:0] s0_14_imag  = x14_imag;  // x14 -> br14
wire signed [16:0] s0_15_real  = x30_real;   wire signed [16:0] s0_15_imag  = x30_imag;  // x30 -> br15
wire signed [16:0] s0_16_real  = x1_real;   wire signed [16:0] s0_16_imag  = x1_imag;  // x1 -> br16
wire signed [16:0] s0_17_real  = x17_real;   wire signed [16:0] s0_17_imag  = x17_imag;  // x17 -> br17
wire signed [16:0] s0_18_real  = x9_real;   wire signed [16:0] s0_18_imag  = x9_imag;  // x9 -> br18
wire signed [16:0] s0_19_real  = x25_real;   wire signed [16:0] s0_19_imag  = x25_imag;  // x25 -> br19
wire signed [16:0] s0_20_real  = x5_real;   wire signed [16:0] s0_20_imag  = x5_imag;  // x5 -> br20
wire signed [16:0] s0_21_real  = x21_real;   wire signed [16:0] s0_21_imag  = x21_imag;  // x21 -> br21
wire signed [16:0] s0_22_real  = x13_real;   wire signed [16:0] s0_22_imag  = x13_imag;  // x13 -> br22
wire signed [16:0] s0_23_real  = x29_real;   wire signed [16:0] s0_23_imag  = x29_imag;  // x29 -> br23
wire signed [16:0] s0_24_real  = x3_real;   wire signed [16:0] s0_24_imag  = x3_imag;  // x3 -> br24
wire signed [16:0] s0_25_real  = x19_real;   wire signed [16:0] s0_25_imag  = x19_imag;  // x19 -> br25
wire signed [16:0] s0_26_real  = x11_real;   wire signed [16:0] s0_26_imag  = x11_imag;  // x11 -> br26
wire signed [16:0] s0_27_real  = x27_real;   wire signed [16:0] s0_27_imag  = x27_imag;  // x27 -> br27
wire signed [16:0] s0_28_real  = x7_real;   wire signed [16:0] s0_28_imag  = x7_imag;  // x7 -> br28
wire signed [16:0] s0_29_real  = x23_real;   wire signed [16:0] s0_29_imag  = x23_imag;  // x23 -> br29
wire signed [16:0] s0_30_real  = x15_real;   wire signed [16:0] s0_30_imag  = x15_imag;  // x15 -> br30
wire signed [16:0] s0_31_real  = x31_real;   wire signed [16:0] s0_31_imag  = x31_imag;  // x31 -> br31

// ============================================================
// Stage 1: 16 butterflies, 17-bit input -> 18-bit output
// ============================================================
wire signed [17:0] s1_0_real,  s1_0_imag,  s1_1_real,  s1_1_imag,  s1_2_real,  s1_2_imag,  s1_3_real,  s1_3_imag,  
                   s1_4_real,  s1_4_imag,  s1_5_real,  s1_5_imag,  s1_6_real,  s1_6_imag,  s1_7_real,  s1_7_imag,  
                   s1_8_real,  s1_8_imag,  s1_9_real,  s1_9_imag,  s1_10_real,  s1_10_imag,  s1_11_real,  s1_11_imag,  
                   s1_12_real,  s1_12_imag,  s1_13_real,  s1_13_imag,  s1_14_real,  s1_14_imag,  s1_15_real,  s1_15_imag,  
                   s1_16_real,  s1_16_imag,  s1_17_real,  s1_17_imag,  s1_18_real,  s1_18_imag,  s1_19_real,  s1_19_imag,  
                   s1_20_real,  s1_20_imag,  s1_21_real,  s1_21_imag,  s1_22_real,  s1_22_imag,  s1_23_real,  s1_23_imag,  
                   s1_24_real,  s1_24_imag,  s1_25_real,  s1_25_imag,  s1_26_real,  s1_26_imag,  s1_27_real,  s1_27_imag,  
                   s1_28_real,  s1_28_imag,  s1_29_real,  s1_29_imag,  s1_30_real,  s1_30_imag,  s1_31_real,  s1_31_imag;

butterfly #(.IWIDTH(17)) bf_s1_0 (.x_real(s0_0_real), .x_imag(s0_0_imag), .y_real(s0_1_real), .y_imag(s0_1_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_0_real), .p_imag(s1_0_imag), .q_real(s1_1_real), .q_imag(s1_1_imag));
butterfly #(.IWIDTH(17)) bf_s1_1 (.x_real(s0_2_real), .x_imag(s0_2_imag), .y_real(s0_3_real), .y_imag(s0_3_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_2_real), .p_imag(s1_2_imag), .q_real(s1_3_real), .q_imag(s1_3_imag));
butterfly #(.IWIDTH(17)) bf_s1_2 (.x_real(s0_4_real), .x_imag(s0_4_imag), .y_real(s0_5_real), .y_imag(s0_5_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_4_real), .p_imag(s1_4_imag), .q_real(s1_5_real), .q_imag(s1_5_imag));
butterfly #(.IWIDTH(17)) bf_s1_3 (.x_real(s0_6_real), .x_imag(s0_6_imag), .y_real(s0_7_real), .y_imag(s0_7_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_6_real), .p_imag(s1_6_imag), .q_real(s1_7_real), .q_imag(s1_7_imag));
butterfly #(.IWIDTH(17)) bf_s1_4 (.x_real(s0_8_real), .x_imag(s0_8_imag), .y_real(s0_9_real), .y_imag(s0_9_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_8_real), .p_imag(s1_8_imag), .q_real(s1_9_real), .q_imag(s1_9_imag));
butterfly #(.IWIDTH(17)) bf_s1_5 (.x_real(s0_10_real), .x_imag(s0_10_imag), .y_real(s0_11_real), .y_imag(s0_11_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_10_real), .p_imag(s1_10_imag), .q_real(s1_11_real), .q_imag(s1_11_imag));
butterfly #(.IWIDTH(17)) bf_s1_6 (.x_real(s0_12_real), .x_imag(s0_12_imag), .y_real(s0_13_real), .y_imag(s0_13_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_12_real), .p_imag(s1_12_imag), .q_real(s1_13_real), .q_imag(s1_13_imag));
butterfly #(.IWIDTH(17)) bf_s1_7 (.x_real(s0_14_real), .x_imag(s0_14_imag), .y_real(s0_15_real), .y_imag(s0_15_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_14_real), .p_imag(s1_14_imag), .q_real(s1_15_real), .q_imag(s1_15_imag));
butterfly #(.IWIDTH(17)) bf_s1_8 (.x_real(s0_16_real), .x_imag(s0_16_imag), .y_real(s0_17_real), .y_imag(s0_17_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_16_real), .p_imag(s1_16_imag), .q_real(s1_17_real), .q_imag(s1_17_imag));
butterfly #(.IWIDTH(17)) bf_s1_9 (.x_real(s0_18_real), .x_imag(s0_18_imag), .y_real(s0_19_real), .y_imag(s0_19_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_18_real), .p_imag(s1_18_imag), .q_real(s1_19_real), .q_imag(s1_19_imag));
butterfly #(.IWIDTH(17)) bf_s1_10 (.x_real(s0_20_real), .x_imag(s0_20_imag), .y_real(s0_21_real), .y_imag(s0_21_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_20_real), .p_imag(s1_20_imag), .q_real(s1_21_real), .q_imag(s1_21_imag));
butterfly #(.IWIDTH(17)) bf_s1_11 (.x_real(s0_22_real), .x_imag(s0_22_imag), .y_real(s0_23_real), .y_imag(s0_23_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_22_real), .p_imag(s1_22_imag), .q_real(s1_23_real), .q_imag(s1_23_imag));
butterfly #(.IWIDTH(17)) bf_s1_12 (.x_real(s0_24_real), .x_imag(s0_24_imag), .y_real(s0_25_real), .y_imag(s0_25_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_24_real), .p_imag(s1_24_imag), .q_real(s1_25_real), .q_imag(s1_25_imag));
butterfly #(.IWIDTH(17)) bf_s1_13 (.x_real(s0_26_real), .x_imag(s0_26_imag), .y_real(s0_27_real), .y_imag(s0_27_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_26_real), .p_imag(s1_26_imag), .q_real(s1_27_real), .q_imag(s1_27_imag));
butterfly #(.IWIDTH(17)) bf_s1_14 (.x_real(s0_28_real), .x_imag(s0_28_imag), .y_real(s0_29_real), .y_imag(s0_29_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_28_real), .p_imag(s1_28_imag), .q_real(s1_29_real), .q_imag(s1_29_imag));
butterfly #(.IWIDTH(17)) bf_s1_15 (.x_real(s0_30_real), .x_imag(s0_30_imag), .y_real(s0_31_real), .y_imag(s0_31_imag), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s1_30_real), .p_imag(s1_30_imag), .q_real(s1_31_real), .q_imag(s1_31_imag));

// Pipeline registers after Stage 1
reg signed [17:0] s1_0_real_r, s1_0_imag_r;
reg signed [17:0] s1_1_real_r, s1_1_imag_r;
reg signed [17:0] s1_2_real_r, s1_2_imag_r;
reg signed [17:0] s1_3_real_r, s1_3_imag_r;
reg signed [17:0] s1_4_real_r, s1_4_imag_r;
reg signed [17:0] s1_5_real_r, s1_5_imag_r;
reg signed [17:0] s1_6_real_r, s1_6_imag_r;
reg signed [17:0] s1_7_real_r, s1_7_imag_r;
reg signed [17:0] s1_8_real_r, s1_8_imag_r;
reg signed [17:0] s1_9_real_r, s1_9_imag_r;
reg signed [17:0] s1_10_real_r, s1_10_imag_r;
reg signed [17:0] s1_11_real_r, s1_11_imag_r;
reg signed [17:0] s1_12_real_r, s1_12_imag_r;
reg signed [17:0] s1_13_real_r, s1_13_imag_r;
reg signed [17:0] s1_14_real_r, s1_14_imag_r;
reg signed [17:0] s1_15_real_r, s1_15_imag_r;
reg signed [17:0] s1_16_real_r, s1_16_imag_r;
reg signed [17:0] s1_17_real_r, s1_17_imag_r;
reg signed [17:0] s1_18_real_r, s1_18_imag_r;
reg signed [17:0] s1_19_real_r, s1_19_imag_r;
reg signed [17:0] s1_20_real_r, s1_20_imag_r;
reg signed [17:0] s1_21_real_r, s1_21_imag_r;
reg signed [17:0] s1_22_real_r, s1_22_imag_r;
reg signed [17:0] s1_23_real_r, s1_23_imag_r;
reg signed [17:0] s1_24_real_r, s1_24_imag_r;
reg signed [17:0] s1_25_real_r, s1_25_imag_r;
reg signed [17:0] s1_26_real_r, s1_26_imag_r;
reg signed [17:0] s1_27_real_r, s1_27_imag_r;
reg signed [17:0] s1_28_real_r, s1_28_imag_r;
reg signed [17:0] s1_29_real_r, s1_29_imag_r;
reg signed [17:0] s1_30_real_r, s1_30_imag_r;
reg signed [17:0] s1_31_real_r, s1_31_imag_r;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        s1_0_real_r <= 18'd0;  s1_0_imag_r <= 18'd0;
        s1_1_real_r <= 18'd0;  s1_1_imag_r <= 18'd0;
        s1_2_real_r <= 18'd0;  s1_2_imag_r <= 18'd0;
        s1_3_real_r <= 18'd0;  s1_3_imag_r <= 18'd0;
        s1_4_real_r <= 18'd0;  s1_4_imag_r <= 18'd0;
        s1_5_real_r <= 18'd0;  s1_5_imag_r <= 18'd0;
        s1_6_real_r <= 18'd0;  s1_6_imag_r <= 18'd0;
        s1_7_real_r <= 18'd0;  s1_7_imag_r <= 18'd0;
        s1_8_real_r <= 18'd0;  s1_8_imag_r <= 18'd0;
        s1_9_real_r <= 18'd0;  s1_9_imag_r <= 18'd0;
        s1_10_real_r <= 18'd0;  s1_10_imag_r <= 18'd0;
        s1_11_real_r <= 18'd0;  s1_11_imag_r <= 18'd0;
        s1_12_real_r <= 18'd0;  s1_12_imag_r <= 18'd0;
        s1_13_real_r <= 18'd0;  s1_13_imag_r <= 18'd0;
        s1_14_real_r <= 18'd0;  s1_14_imag_r <= 18'd0;
        s1_15_real_r <= 18'd0;  s1_15_imag_r <= 18'd0;
        s1_16_real_r <= 18'd0;  s1_16_imag_r <= 18'd0;
        s1_17_real_r <= 18'd0;  s1_17_imag_r <= 18'd0;
        s1_18_real_r <= 18'd0;  s1_18_imag_r <= 18'd0;
        s1_19_real_r <= 18'd0;  s1_19_imag_r <= 18'd0;
        s1_20_real_r <= 18'd0;  s1_20_imag_r <= 18'd0;
        s1_21_real_r <= 18'd0;  s1_21_imag_r <= 18'd0;
        s1_22_real_r <= 18'd0;  s1_22_imag_r <= 18'd0;
        s1_23_real_r <= 18'd0;  s1_23_imag_r <= 18'd0;
        s1_24_real_r <= 18'd0;  s1_24_imag_r <= 18'd0;
        s1_25_real_r <= 18'd0;  s1_25_imag_r <= 18'd0;
        s1_26_real_r <= 18'd0;  s1_26_imag_r <= 18'd0;
        s1_27_real_r <= 18'd0;  s1_27_imag_r <= 18'd0;
        s1_28_real_r <= 18'd0;  s1_28_imag_r <= 18'd0;
        s1_29_real_r <= 18'd0;  s1_29_imag_r <= 18'd0;
        s1_30_real_r <= 18'd0;  s1_30_imag_r <= 18'd0;
        s1_31_real_r <= 18'd0;  s1_31_imag_r <= 18'd0;
    end else begin
        s1_0_real_r <= s1_0_real;  s1_0_imag_r <= s1_0_imag;
        s1_1_real_r <= s1_1_real;  s1_1_imag_r <= s1_1_imag;
        s1_2_real_r <= s1_2_real;  s1_2_imag_r <= s1_2_imag;
        s1_3_real_r <= s1_3_real;  s1_3_imag_r <= s1_3_imag;
        s1_4_real_r <= s1_4_real;  s1_4_imag_r <= s1_4_imag;
        s1_5_real_r <= s1_5_real;  s1_5_imag_r <= s1_5_imag;
        s1_6_real_r <= s1_6_real;  s1_6_imag_r <= s1_6_imag;
        s1_7_real_r <= s1_7_real;  s1_7_imag_r <= s1_7_imag;
        s1_8_real_r <= s1_8_real;  s1_8_imag_r <= s1_8_imag;
        s1_9_real_r <= s1_9_real;  s1_9_imag_r <= s1_9_imag;
        s1_10_real_r <= s1_10_real;  s1_10_imag_r <= s1_10_imag;
        s1_11_real_r <= s1_11_real;  s1_11_imag_r <= s1_11_imag;
        s1_12_real_r <= s1_12_real;  s1_12_imag_r <= s1_12_imag;
        s1_13_real_r <= s1_13_real;  s1_13_imag_r <= s1_13_imag;
        s1_14_real_r <= s1_14_real;  s1_14_imag_r <= s1_14_imag;
        s1_15_real_r <= s1_15_real;  s1_15_imag_r <= s1_15_imag;
        s1_16_real_r <= s1_16_real;  s1_16_imag_r <= s1_16_imag;
        s1_17_real_r <= s1_17_real;  s1_17_imag_r <= s1_17_imag;
        s1_18_real_r <= s1_18_real;  s1_18_imag_r <= s1_18_imag;
        s1_19_real_r <= s1_19_real;  s1_19_imag_r <= s1_19_imag;
        s1_20_real_r <= s1_20_real;  s1_20_imag_r <= s1_20_imag;
        s1_21_real_r <= s1_21_real;  s1_21_imag_r <= s1_21_imag;
        s1_22_real_r <= s1_22_real;  s1_22_imag_r <= s1_22_imag;
        s1_23_real_r <= s1_23_real;  s1_23_imag_r <= s1_23_imag;
        s1_24_real_r <= s1_24_real;  s1_24_imag_r <= s1_24_imag;
        s1_25_real_r <= s1_25_real;  s1_25_imag_r <= s1_25_imag;
        s1_26_real_r <= s1_26_real;  s1_26_imag_r <= s1_26_imag;
        s1_27_real_r <= s1_27_real;  s1_27_imag_r <= s1_27_imag;
        s1_28_real_r <= s1_28_real;  s1_28_imag_r <= s1_28_imag;
        s1_29_real_r <= s1_29_real;  s1_29_imag_r <= s1_29_imag;
        s1_30_real_r <= s1_30_real;  s1_30_imag_r <= s1_30_imag;
        s1_31_real_r <= s1_31_real;  s1_31_imag_r <= s1_31_imag;
    end
end

// ============================================================
// Stage 2: 16 butterflies, 18-bit input -> 19-bit output
// ============================================================
wire signed [18:0] s2_0_real,  s2_0_imag,  s2_1_real,  s2_1_imag,  s2_2_real,  s2_2_imag,  s2_3_real,  s2_3_imag,  
                   s2_4_real,  s2_4_imag,  s2_5_real,  s2_5_imag,  s2_6_real,  s2_6_imag,  s2_7_real,  s2_7_imag,  
                   s2_8_real,  s2_8_imag,  s2_9_real,  s2_9_imag,  s2_10_real,  s2_10_imag,  s2_11_real,  s2_11_imag,  
                   s2_12_real,  s2_12_imag,  s2_13_real,  s2_13_imag,  s2_14_real,  s2_14_imag,  s2_15_real,  s2_15_imag,  
                   s2_16_real,  s2_16_imag,  s2_17_real,  s2_17_imag,  s2_18_real,  s2_18_imag,  s2_19_real,  s2_19_imag,  
                   s2_20_real,  s2_20_imag,  s2_21_real,  s2_21_imag,  s2_22_real,  s2_22_imag,  s2_23_real,  s2_23_imag,  
                   s2_24_real,  s2_24_imag,  s2_25_real,  s2_25_imag,  s2_26_real,  s2_26_imag,  s2_27_real,  s2_27_imag,  
                   s2_28_real,  s2_28_imag,  s2_29_real,  s2_29_imag,  s2_30_real,  s2_30_imag,  s2_31_real,  s2_31_imag;

butterfly #(.IWIDTH(18)) bf_s2_0 (.x_real(s1_0_real_r), .x_imag(s1_0_imag_r), .y_real(s1_2_real_r), .y_imag(s1_2_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s2_0_real), .p_imag(s2_0_imag), .q_real(s2_2_real), .q_imag(s2_2_imag));
butterfly #(.IWIDTH(18)) bf_s2_1 (.x_real(s1_1_real_r), .x_imag(s1_1_imag_r), .y_real(s1_3_real_r), .y_imag(s1_3_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s2_1_real), .p_imag(s2_1_imag), .q_real(s2_3_real), .q_imag(s2_3_imag));
butterfly #(.IWIDTH(18)) bf_s2_2 (.x_real(s1_4_real_r), .x_imag(s1_4_imag_r), .y_real(s1_6_real_r), .y_imag(s1_6_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s2_4_real), .p_imag(s2_4_imag), .q_real(s2_6_real), .q_imag(s2_6_imag));
butterfly #(.IWIDTH(18)) bf_s2_3 (.x_real(s1_5_real_r), .x_imag(s1_5_imag_r), .y_real(s1_7_real_r), .y_imag(s1_7_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s2_5_real), .p_imag(s2_5_imag), .q_real(s2_7_real), .q_imag(s2_7_imag));
butterfly #(.IWIDTH(18)) bf_s2_4 (.x_real(s1_8_real_r), .x_imag(s1_8_imag_r), .y_real(s1_10_real_r), .y_imag(s1_10_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s2_8_real), .p_imag(s2_8_imag), .q_real(s2_10_real), .q_imag(s2_10_imag));
butterfly #(.IWIDTH(18)) bf_s2_5 (.x_real(s1_9_real_r), .x_imag(s1_9_imag_r), .y_real(s1_11_real_r), .y_imag(s1_11_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s2_9_real), .p_imag(s2_9_imag), .q_real(s2_11_real), .q_imag(s2_11_imag));
butterfly #(.IWIDTH(18)) bf_s2_6 (.x_real(s1_12_real_r), .x_imag(s1_12_imag_r), .y_real(s1_14_real_r), .y_imag(s1_14_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s2_12_real), .p_imag(s2_12_imag), .q_real(s2_14_real), .q_imag(s2_14_imag));
butterfly #(.IWIDTH(18)) bf_s2_7 (.x_real(s1_13_real_r), .x_imag(s1_13_imag_r), .y_real(s1_15_real_r), .y_imag(s1_15_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s2_13_real), .p_imag(s2_13_imag), .q_real(s2_15_real), .q_imag(s2_15_imag));
butterfly #(.IWIDTH(18)) bf_s2_8 (.x_real(s1_16_real_r), .x_imag(s1_16_imag_r), .y_real(s1_18_real_r), .y_imag(s1_18_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s2_16_real), .p_imag(s2_16_imag), .q_real(s2_18_real), .q_imag(s2_18_imag));
butterfly #(.IWIDTH(18)) bf_s2_9 (.x_real(s1_17_real_r), .x_imag(s1_17_imag_r), .y_real(s1_19_real_r), .y_imag(s1_19_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s2_17_real), .p_imag(s2_17_imag), .q_real(s2_19_real), .q_imag(s2_19_imag));
butterfly #(.IWIDTH(18)) bf_s2_10 (.x_real(s1_20_real_r), .x_imag(s1_20_imag_r), .y_real(s1_22_real_r), .y_imag(s1_22_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s2_20_real), .p_imag(s2_20_imag), .q_real(s2_22_real), .q_imag(s2_22_imag));
butterfly #(.IWIDTH(18)) bf_s2_11 (.x_real(s1_21_real_r), .x_imag(s1_21_imag_r), .y_real(s1_23_real_r), .y_imag(s1_23_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s2_21_real), .p_imag(s2_21_imag), .q_real(s2_23_real), .q_imag(s2_23_imag));
butterfly #(.IWIDTH(18)) bf_s2_12 (.x_real(s1_24_real_r), .x_imag(s1_24_imag_r), .y_real(s1_26_real_r), .y_imag(s1_26_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s2_24_real), .p_imag(s2_24_imag), .q_real(s2_26_real), .q_imag(s2_26_imag));
butterfly #(.IWIDTH(18)) bf_s2_13 (.x_real(s1_25_real_r), .x_imag(s1_25_imag_r), .y_real(s1_27_real_r), .y_imag(s1_27_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s2_25_real), .p_imag(s2_25_imag), .q_real(s2_27_real), .q_imag(s2_27_imag));
butterfly #(.IWIDTH(18)) bf_s2_14 (.x_real(s1_28_real_r), .x_imag(s1_28_imag_r), .y_real(s1_30_real_r), .y_imag(s1_30_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s2_28_real), .p_imag(s2_28_imag), .q_real(s2_30_real), .q_imag(s2_30_imag));
butterfly #(.IWIDTH(18)) bf_s2_15 (.x_real(s1_29_real_r), .x_imag(s1_29_imag_r), .y_real(s1_31_real_r), .y_imag(s1_31_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s2_29_real), .p_imag(s2_29_imag), .q_real(s2_31_real), .q_imag(s2_31_imag));

// Pipeline registers after Stage 2
reg signed [18:0] s2_0_real_r, s2_0_imag_r;
reg signed [18:0] s2_1_real_r, s2_1_imag_r;
reg signed [18:0] s2_2_real_r, s2_2_imag_r;
reg signed [18:0] s2_3_real_r, s2_3_imag_r;
reg signed [18:0] s2_4_real_r, s2_4_imag_r;
reg signed [18:0] s2_5_real_r, s2_5_imag_r;
reg signed [18:0] s2_6_real_r, s2_6_imag_r;
reg signed [18:0] s2_7_real_r, s2_7_imag_r;
reg signed [18:0] s2_8_real_r, s2_8_imag_r;
reg signed [18:0] s2_9_real_r, s2_9_imag_r;
reg signed [18:0] s2_10_real_r, s2_10_imag_r;
reg signed [18:0] s2_11_real_r, s2_11_imag_r;
reg signed [18:0] s2_12_real_r, s2_12_imag_r;
reg signed [18:0] s2_13_real_r, s2_13_imag_r;
reg signed [18:0] s2_14_real_r, s2_14_imag_r;
reg signed [18:0] s2_15_real_r, s2_15_imag_r;
reg signed [18:0] s2_16_real_r, s2_16_imag_r;
reg signed [18:0] s2_17_real_r, s2_17_imag_r;
reg signed [18:0] s2_18_real_r, s2_18_imag_r;
reg signed [18:0] s2_19_real_r, s2_19_imag_r;
reg signed [18:0] s2_20_real_r, s2_20_imag_r;
reg signed [18:0] s2_21_real_r, s2_21_imag_r;
reg signed [18:0] s2_22_real_r, s2_22_imag_r;
reg signed [18:0] s2_23_real_r, s2_23_imag_r;
reg signed [18:0] s2_24_real_r, s2_24_imag_r;
reg signed [18:0] s2_25_real_r, s2_25_imag_r;
reg signed [18:0] s2_26_real_r, s2_26_imag_r;
reg signed [18:0] s2_27_real_r, s2_27_imag_r;
reg signed [18:0] s2_28_real_r, s2_28_imag_r;
reg signed [18:0] s2_29_real_r, s2_29_imag_r;
reg signed [18:0] s2_30_real_r, s2_30_imag_r;
reg signed [18:0] s2_31_real_r, s2_31_imag_r;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        s2_0_real_r <= 19'd0;  s2_0_imag_r <= 19'd0;
        s2_1_real_r <= 19'd0;  s2_1_imag_r <= 19'd0;
        s2_2_real_r <= 19'd0;  s2_2_imag_r <= 19'd0;
        s2_3_real_r <= 19'd0;  s2_3_imag_r <= 19'd0;
        s2_4_real_r <= 19'd0;  s2_4_imag_r <= 19'd0;
        s2_5_real_r <= 19'd0;  s2_5_imag_r <= 19'd0;
        s2_6_real_r <= 19'd0;  s2_6_imag_r <= 19'd0;
        s2_7_real_r <= 19'd0;  s2_7_imag_r <= 19'd0;
        s2_8_real_r <= 19'd0;  s2_8_imag_r <= 19'd0;
        s2_9_real_r <= 19'd0;  s2_9_imag_r <= 19'd0;
        s2_10_real_r <= 19'd0;  s2_10_imag_r <= 19'd0;
        s2_11_real_r <= 19'd0;  s2_11_imag_r <= 19'd0;
        s2_12_real_r <= 19'd0;  s2_12_imag_r <= 19'd0;
        s2_13_real_r <= 19'd0;  s2_13_imag_r <= 19'd0;
        s2_14_real_r <= 19'd0;  s2_14_imag_r <= 19'd0;
        s2_15_real_r <= 19'd0;  s2_15_imag_r <= 19'd0;
        s2_16_real_r <= 19'd0;  s2_16_imag_r <= 19'd0;
        s2_17_real_r <= 19'd0;  s2_17_imag_r <= 19'd0;
        s2_18_real_r <= 19'd0;  s2_18_imag_r <= 19'd0;
        s2_19_real_r <= 19'd0;  s2_19_imag_r <= 19'd0;
        s2_20_real_r <= 19'd0;  s2_20_imag_r <= 19'd0;
        s2_21_real_r <= 19'd0;  s2_21_imag_r <= 19'd0;
        s2_22_real_r <= 19'd0;  s2_22_imag_r <= 19'd0;
        s2_23_real_r <= 19'd0;  s2_23_imag_r <= 19'd0;
        s2_24_real_r <= 19'd0;  s2_24_imag_r <= 19'd0;
        s2_25_real_r <= 19'd0;  s2_25_imag_r <= 19'd0;
        s2_26_real_r <= 19'd0;  s2_26_imag_r <= 19'd0;
        s2_27_real_r <= 19'd0;  s2_27_imag_r <= 19'd0;
        s2_28_real_r <= 19'd0;  s2_28_imag_r <= 19'd0;
        s2_29_real_r <= 19'd0;  s2_29_imag_r <= 19'd0;
        s2_30_real_r <= 19'd0;  s2_30_imag_r <= 19'd0;
        s2_31_real_r <= 19'd0;  s2_31_imag_r <= 19'd0;
    end else begin
        s2_0_real_r <= s2_0_real;  s2_0_imag_r <= s2_0_imag;
        s2_1_real_r <= s2_1_real;  s2_1_imag_r <= s2_1_imag;
        s2_2_real_r <= s2_2_real;  s2_2_imag_r <= s2_2_imag;
        s2_3_real_r <= s2_3_real;  s2_3_imag_r <= s2_3_imag;
        s2_4_real_r <= s2_4_real;  s2_4_imag_r <= s2_4_imag;
        s2_5_real_r <= s2_5_real;  s2_5_imag_r <= s2_5_imag;
        s2_6_real_r <= s2_6_real;  s2_6_imag_r <= s2_6_imag;
        s2_7_real_r <= s2_7_real;  s2_7_imag_r <= s2_7_imag;
        s2_8_real_r <= s2_8_real;  s2_8_imag_r <= s2_8_imag;
        s2_9_real_r <= s2_9_real;  s2_9_imag_r <= s2_9_imag;
        s2_10_real_r <= s2_10_real;  s2_10_imag_r <= s2_10_imag;
        s2_11_real_r <= s2_11_real;  s2_11_imag_r <= s2_11_imag;
        s2_12_real_r <= s2_12_real;  s2_12_imag_r <= s2_12_imag;
        s2_13_real_r <= s2_13_real;  s2_13_imag_r <= s2_13_imag;
        s2_14_real_r <= s2_14_real;  s2_14_imag_r <= s2_14_imag;
        s2_15_real_r <= s2_15_real;  s2_15_imag_r <= s2_15_imag;
        s2_16_real_r <= s2_16_real;  s2_16_imag_r <= s2_16_imag;
        s2_17_real_r <= s2_17_real;  s2_17_imag_r <= s2_17_imag;
        s2_18_real_r <= s2_18_real;  s2_18_imag_r <= s2_18_imag;
        s2_19_real_r <= s2_19_real;  s2_19_imag_r <= s2_19_imag;
        s2_20_real_r <= s2_20_real;  s2_20_imag_r <= s2_20_imag;
        s2_21_real_r <= s2_21_real;  s2_21_imag_r <= s2_21_imag;
        s2_22_real_r <= s2_22_real;  s2_22_imag_r <= s2_22_imag;
        s2_23_real_r <= s2_23_real;  s2_23_imag_r <= s2_23_imag;
        s2_24_real_r <= s2_24_real;  s2_24_imag_r <= s2_24_imag;
        s2_25_real_r <= s2_25_real;  s2_25_imag_r <= s2_25_imag;
        s2_26_real_r <= s2_26_real;  s2_26_imag_r <= s2_26_imag;
        s2_27_real_r <= s2_27_real;  s2_27_imag_r <= s2_27_imag;
        s2_28_real_r <= s2_28_real;  s2_28_imag_r <= s2_28_imag;
        s2_29_real_r <= s2_29_real;  s2_29_imag_r <= s2_29_imag;
        s2_30_real_r <= s2_30_real;  s2_30_imag_r <= s2_30_imag;
        s2_31_real_r <= s2_31_real;  s2_31_imag_r <= s2_31_imag;
    end
end

// ============================================================
// Stage 3: 16 butterflies, 19-bit input -> 20-bit output
// ============================================================
wire signed [19:0] s3_0_real,  s3_0_imag,  s3_1_real,  s3_1_imag,  s3_2_real,  s3_2_imag,  s3_3_real,  s3_3_imag,  
                   s3_4_real,  s3_4_imag,  s3_5_real,  s3_5_imag,  s3_6_real,  s3_6_imag,  s3_7_real,  s3_7_imag,  
                   s3_8_real,  s3_8_imag,  s3_9_real,  s3_9_imag,  s3_10_real,  s3_10_imag,  s3_11_real,  s3_11_imag,  
                   s3_12_real,  s3_12_imag,  s3_13_real,  s3_13_imag,  s3_14_real,  s3_14_imag,  s3_15_real,  s3_15_imag,  
                   s3_16_real,  s3_16_imag,  s3_17_real,  s3_17_imag,  s3_18_real,  s3_18_imag,  s3_19_real,  s3_19_imag,  
                   s3_20_real,  s3_20_imag,  s3_21_real,  s3_21_imag,  s3_22_real,  s3_22_imag,  s3_23_real,  s3_23_imag,  
                   s3_24_real,  s3_24_imag,  s3_25_real,  s3_25_imag,  s3_26_real,  s3_26_imag,  s3_27_real,  s3_27_imag,  
                   s3_28_real,  s3_28_imag,  s3_29_real,  s3_29_imag,  s3_30_real,  s3_30_imag,  s3_31_real,  s3_31_imag;

butterfly #(.IWIDTH(19)) bf_s3_0 (.x_real(s2_0_real_r), .x_imag(s2_0_imag_r), .y_real(s2_4_real_r), .y_imag(s2_4_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s3_0_real), .p_imag(s3_0_imag), .q_real(s3_4_real), .q_imag(s3_4_imag));
butterfly #(.IWIDTH(19)) bf_s3_1 (.x_real(s2_1_real_r), .x_imag(s2_1_imag_r), .y_real(s2_5_real_r), .y_imag(s2_5_imag_r), .w_real(W32_4_REAL), .w_imag(W32_4_IMAG), .p_real(s3_1_real), .p_imag(s3_1_imag), .q_real(s3_5_real), .q_imag(s3_5_imag));
butterfly #(.IWIDTH(19)) bf_s3_2 (.x_real(s2_2_real_r), .x_imag(s2_2_imag_r), .y_real(s2_6_real_r), .y_imag(s2_6_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s3_2_real), .p_imag(s3_2_imag), .q_real(s3_6_real), .q_imag(s3_6_imag));
butterfly #(.IWIDTH(19)) bf_s3_3 (.x_real(s2_3_real_r), .x_imag(s2_3_imag_r), .y_real(s2_7_real_r), .y_imag(s2_7_imag_r), .w_real(W32_12_REAL), .w_imag(W32_12_IMAG), .p_real(s3_3_real), .p_imag(s3_3_imag), .q_real(s3_7_real), .q_imag(s3_7_imag));
butterfly #(.IWIDTH(19)) bf_s3_4 (.x_real(s2_8_real_r), .x_imag(s2_8_imag_r), .y_real(s2_12_real_r), .y_imag(s2_12_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s3_8_real), .p_imag(s3_8_imag), .q_real(s3_12_real), .q_imag(s3_12_imag));
butterfly #(.IWIDTH(19)) bf_s3_5 (.x_real(s2_9_real_r), .x_imag(s2_9_imag_r), .y_real(s2_13_real_r), .y_imag(s2_13_imag_r), .w_real(W32_4_REAL), .w_imag(W32_4_IMAG), .p_real(s3_9_real), .p_imag(s3_9_imag), .q_real(s3_13_real), .q_imag(s3_13_imag));
butterfly #(.IWIDTH(19)) bf_s3_6 (.x_real(s2_10_real_r), .x_imag(s2_10_imag_r), .y_real(s2_14_real_r), .y_imag(s2_14_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s3_10_real), .p_imag(s3_10_imag), .q_real(s3_14_real), .q_imag(s3_14_imag));
butterfly #(.IWIDTH(19)) bf_s3_7 (.x_real(s2_11_real_r), .x_imag(s2_11_imag_r), .y_real(s2_15_real_r), .y_imag(s2_15_imag_r), .w_real(W32_12_REAL), .w_imag(W32_12_IMAG), .p_real(s3_11_real), .p_imag(s3_11_imag), .q_real(s3_15_real), .q_imag(s3_15_imag));
butterfly #(.IWIDTH(19)) bf_s3_8 (.x_real(s2_16_real_r), .x_imag(s2_16_imag_r), .y_real(s2_20_real_r), .y_imag(s2_20_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s3_16_real), .p_imag(s3_16_imag), .q_real(s3_20_real), .q_imag(s3_20_imag));
butterfly #(.IWIDTH(19)) bf_s3_9 (.x_real(s2_17_real_r), .x_imag(s2_17_imag_r), .y_real(s2_21_real_r), .y_imag(s2_21_imag_r), .w_real(W32_4_REAL), .w_imag(W32_4_IMAG), .p_real(s3_17_real), .p_imag(s3_17_imag), .q_real(s3_21_real), .q_imag(s3_21_imag));
butterfly #(.IWIDTH(19)) bf_s3_10 (.x_real(s2_18_real_r), .x_imag(s2_18_imag_r), .y_real(s2_22_real_r), .y_imag(s2_22_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s3_18_real), .p_imag(s3_18_imag), .q_real(s3_22_real), .q_imag(s3_22_imag));
butterfly #(.IWIDTH(19)) bf_s3_11 (.x_real(s2_19_real_r), .x_imag(s2_19_imag_r), .y_real(s2_23_real_r), .y_imag(s2_23_imag_r), .w_real(W32_12_REAL), .w_imag(W32_12_IMAG), .p_real(s3_19_real), .p_imag(s3_19_imag), .q_real(s3_23_real), .q_imag(s3_23_imag));
butterfly #(.IWIDTH(19)) bf_s3_12 (.x_real(s2_24_real_r), .x_imag(s2_24_imag_r), .y_real(s2_28_real_r), .y_imag(s2_28_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s3_24_real), .p_imag(s3_24_imag), .q_real(s3_28_real), .q_imag(s3_28_imag));
butterfly #(.IWIDTH(19)) bf_s3_13 (.x_real(s2_25_real_r), .x_imag(s2_25_imag_r), .y_real(s2_29_real_r), .y_imag(s2_29_imag_r), .w_real(W32_4_REAL), .w_imag(W32_4_IMAG), .p_real(s3_25_real), .p_imag(s3_25_imag), .q_real(s3_29_real), .q_imag(s3_29_imag));
butterfly #(.IWIDTH(19)) bf_s3_14 (.x_real(s2_26_real_r), .x_imag(s2_26_imag_r), .y_real(s2_30_real_r), .y_imag(s2_30_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s3_26_real), .p_imag(s3_26_imag), .q_real(s3_30_real), .q_imag(s3_30_imag));
butterfly #(.IWIDTH(19)) bf_s3_15 (.x_real(s2_27_real_r), .x_imag(s2_27_imag_r), .y_real(s2_31_real_r), .y_imag(s2_31_imag_r), .w_real(W32_12_REAL), .w_imag(W32_12_IMAG), .p_real(s3_27_real), .p_imag(s3_27_imag), .q_real(s3_31_real), .q_imag(s3_31_imag));

// Pipeline registers after Stage 3
reg signed [19:0] s3_0_real_r, s3_0_imag_r;
reg signed [19:0] s3_1_real_r, s3_1_imag_r;
reg signed [19:0] s3_2_real_r, s3_2_imag_r;
reg signed [19:0] s3_3_real_r, s3_3_imag_r;
reg signed [19:0] s3_4_real_r, s3_4_imag_r;
reg signed [19:0] s3_5_real_r, s3_5_imag_r;
reg signed [19:0] s3_6_real_r, s3_6_imag_r;
reg signed [19:0] s3_7_real_r, s3_7_imag_r;
reg signed [19:0] s3_8_real_r, s3_8_imag_r;
reg signed [19:0] s3_9_real_r, s3_9_imag_r;
reg signed [19:0] s3_10_real_r, s3_10_imag_r;
reg signed [19:0] s3_11_real_r, s3_11_imag_r;
reg signed [19:0] s3_12_real_r, s3_12_imag_r;
reg signed [19:0] s3_13_real_r, s3_13_imag_r;
reg signed [19:0] s3_14_real_r, s3_14_imag_r;
reg signed [19:0] s3_15_real_r, s3_15_imag_r;
reg signed [19:0] s3_16_real_r, s3_16_imag_r;
reg signed [19:0] s3_17_real_r, s3_17_imag_r;
reg signed [19:0] s3_18_real_r, s3_18_imag_r;
reg signed [19:0] s3_19_real_r, s3_19_imag_r;
reg signed [19:0] s3_20_real_r, s3_20_imag_r;
reg signed [19:0] s3_21_real_r, s3_21_imag_r;
reg signed [19:0] s3_22_real_r, s3_22_imag_r;
reg signed [19:0] s3_23_real_r, s3_23_imag_r;
reg signed [19:0] s3_24_real_r, s3_24_imag_r;
reg signed [19:0] s3_25_real_r, s3_25_imag_r;
reg signed [19:0] s3_26_real_r, s3_26_imag_r;
reg signed [19:0] s3_27_real_r, s3_27_imag_r;
reg signed [19:0] s3_28_real_r, s3_28_imag_r;
reg signed [19:0] s3_29_real_r, s3_29_imag_r;
reg signed [19:0] s3_30_real_r, s3_30_imag_r;
reg signed [19:0] s3_31_real_r, s3_31_imag_r;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        s3_0_real_r <= 20'd0;  s3_0_imag_r <= 20'd0;
        s3_1_real_r <= 20'd0;  s3_1_imag_r <= 20'd0;
        s3_2_real_r <= 20'd0;  s3_2_imag_r <= 20'd0;
        s3_3_real_r <= 20'd0;  s3_3_imag_r <= 20'd0;
        s3_4_real_r <= 20'd0;  s3_4_imag_r <= 20'd0;
        s3_5_real_r <= 20'd0;  s3_5_imag_r <= 20'd0;
        s3_6_real_r <= 20'd0;  s3_6_imag_r <= 20'd0;
        s3_7_real_r <= 20'd0;  s3_7_imag_r <= 20'd0;
        s3_8_real_r <= 20'd0;  s3_8_imag_r <= 20'd0;
        s3_9_real_r <= 20'd0;  s3_9_imag_r <= 20'd0;
        s3_10_real_r <= 20'd0;  s3_10_imag_r <= 20'd0;
        s3_11_real_r <= 20'd0;  s3_11_imag_r <= 20'd0;
        s3_12_real_r <= 20'd0;  s3_12_imag_r <= 20'd0;
        s3_13_real_r <= 20'd0;  s3_13_imag_r <= 20'd0;
        s3_14_real_r <= 20'd0;  s3_14_imag_r <= 20'd0;
        s3_15_real_r <= 20'd0;  s3_15_imag_r <= 20'd0;
        s3_16_real_r <= 20'd0;  s3_16_imag_r <= 20'd0;
        s3_17_real_r <= 20'd0;  s3_17_imag_r <= 20'd0;
        s3_18_real_r <= 20'd0;  s3_18_imag_r <= 20'd0;
        s3_19_real_r <= 20'd0;  s3_19_imag_r <= 20'd0;
        s3_20_real_r <= 20'd0;  s3_20_imag_r <= 20'd0;
        s3_21_real_r <= 20'd0;  s3_21_imag_r <= 20'd0;
        s3_22_real_r <= 20'd0;  s3_22_imag_r <= 20'd0;
        s3_23_real_r <= 20'd0;  s3_23_imag_r <= 20'd0;
        s3_24_real_r <= 20'd0;  s3_24_imag_r <= 20'd0;
        s3_25_real_r <= 20'd0;  s3_25_imag_r <= 20'd0;
        s3_26_real_r <= 20'd0;  s3_26_imag_r <= 20'd0;
        s3_27_real_r <= 20'd0;  s3_27_imag_r <= 20'd0;
        s3_28_real_r <= 20'd0;  s3_28_imag_r <= 20'd0;
        s3_29_real_r <= 20'd0;  s3_29_imag_r <= 20'd0;
        s3_30_real_r <= 20'd0;  s3_30_imag_r <= 20'd0;
        s3_31_real_r <= 20'd0;  s3_31_imag_r <= 20'd0;
    end else begin
        s3_0_real_r <= s3_0_real;  s3_0_imag_r <= s3_0_imag;
        s3_1_real_r <= s3_1_real;  s3_1_imag_r <= s3_1_imag;
        s3_2_real_r <= s3_2_real;  s3_2_imag_r <= s3_2_imag;
        s3_3_real_r <= s3_3_real;  s3_3_imag_r <= s3_3_imag;
        s3_4_real_r <= s3_4_real;  s3_4_imag_r <= s3_4_imag;
        s3_5_real_r <= s3_5_real;  s3_5_imag_r <= s3_5_imag;
        s3_6_real_r <= s3_6_real;  s3_6_imag_r <= s3_6_imag;
        s3_7_real_r <= s3_7_real;  s3_7_imag_r <= s3_7_imag;
        s3_8_real_r <= s3_8_real;  s3_8_imag_r <= s3_8_imag;
        s3_9_real_r <= s3_9_real;  s3_9_imag_r <= s3_9_imag;
        s3_10_real_r <= s3_10_real;  s3_10_imag_r <= s3_10_imag;
        s3_11_real_r <= s3_11_real;  s3_11_imag_r <= s3_11_imag;
        s3_12_real_r <= s3_12_real;  s3_12_imag_r <= s3_12_imag;
        s3_13_real_r <= s3_13_real;  s3_13_imag_r <= s3_13_imag;
        s3_14_real_r <= s3_14_real;  s3_14_imag_r <= s3_14_imag;
        s3_15_real_r <= s3_15_real;  s3_15_imag_r <= s3_15_imag;
        s3_16_real_r <= s3_16_real;  s3_16_imag_r <= s3_16_imag;
        s3_17_real_r <= s3_17_real;  s3_17_imag_r <= s3_17_imag;
        s3_18_real_r <= s3_18_real;  s3_18_imag_r <= s3_18_imag;
        s3_19_real_r <= s3_19_real;  s3_19_imag_r <= s3_19_imag;
        s3_20_real_r <= s3_20_real;  s3_20_imag_r <= s3_20_imag;
        s3_21_real_r <= s3_21_real;  s3_21_imag_r <= s3_21_imag;
        s3_22_real_r <= s3_22_real;  s3_22_imag_r <= s3_22_imag;
        s3_23_real_r <= s3_23_real;  s3_23_imag_r <= s3_23_imag;
        s3_24_real_r <= s3_24_real;  s3_24_imag_r <= s3_24_imag;
        s3_25_real_r <= s3_25_real;  s3_25_imag_r <= s3_25_imag;
        s3_26_real_r <= s3_26_real;  s3_26_imag_r <= s3_26_imag;
        s3_27_real_r <= s3_27_real;  s3_27_imag_r <= s3_27_imag;
        s3_28_real_r <= s3_28_real;  s3_28_imag_r <= s3_28_imag;
        s3_29_real_r <= s3_29_real;  s3_29_imag_r <= s3_29_imag;
        s3_30_real_r <= s3_30_real;  s3_30_imag_r <= s3_30_imag;
        s3_31_real_r <= s3_31_real;  s3_31_imag_r <= s3_31_imag;
    end
end

// ============================================================
// Stage 4: 16 butterflies, 20-bit input -> 21-bit output
// ============================================================
wire signed [20:0] s4_0_real,  s4_0_imag,  s4_1_real,  s4_1_imag,  s4_2_real,  s4_2_imag,  s4_3_real,  s4_3_imag,  
                   s4_4_real,  s4_4_imag,  s4_5_real,  s4_5_imag,  s4_6_real,  s4_6_imag,  s4_7_real,  s4_7_imag,  
                   s4_8_real,  s4_8_imag,  s4_9_real,  s4_9_imag,  s4_10_real,  s4_10_imag,  s4_11_real,  s4_11_imag,  
                   s4_12_real,  s4_12_imag,  s4_13_real,  s4_13_imag,  s4_14_real,  s4_14_imag,  s4_15_real,  s4_15_imag,  
                   s4_16_real,  s4_16_imag,  s4_17_real,  s4_17_imag,  s4_18_real,  s4_18_imag,  s4_19_real,  s4_19_imag,  
                   s4_20_real,  s4_20_imag,  s4_21_real,  s4_21_imag,  s4_22_real,  s4_22_imag,  s4_23_real,  s4_23_imag,  
                   s4_24_real,  s4_24_imag,  s4_25_real,  s4_25_imag,  s4_26_real,  s4_26_imag,  s4_27_real,  s4_27_imag,  
                   s4_28_real,  s4_28_imag,  s4_29_real,  s4_29_imag,  s4_30_real,  s4_30_imag,  s4_31_real,  s4_31_imag;

butterfly #(.IWIDTH(20)) bf_s4_0 (.x_real(s3_0_real_r), .x_imag(s3_0_imag_r), .y_real(s3_8_real_r), .y_imag(s3_8_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s4_0_real), .p_imag(s4_0_imag), .q_real(s4_8_real), .q_imag(s4_8_imag));
butterfly #(.IWIDTH(20)) bf_s4_1 (.x_real(s3_1_real_r), .x_imag(s3_1_imag_r), .y_real(s3_9_real_r), .y_imag(s3_9_imag_r), .w_real(W32_2_REAL), .w_imag(W32_2_IMAG), .p_real(s4_1_real), .p_imag(s4_1_imag), .q_real(s4_9_real), .q_imag(s4_9_imag));
butterfly #(.IWIDTH(20)) bf_s4_2 (.x_real(s3_2_real_r), .x_imag(s3_2_imag_r), .y_real(s3_10_real_r), .y_imag(s3_10_imag_r), .w_real(W32_4_REAL), .w_imag(W32_4_IMAG), .p_real(s4_2_real), .p_imag(s4_2_imag), .q_real(s4_10_real), .q_imag(s4_10_imag));
butterfly #(.IWIDTH(20)) bf_s4_3 (.x_real(s3_3_real_r), .x_imag(s3_3_imag_r), .y_real(s3_11_real_r), .y_imag(s3_11_imag_r), .w_real(W32_6_REAL), .w_imag(W32_6_IMAG), .p_real(s4_3_real), .p_imag(s4_3_imag), .q_real(s4_11_real), .q_imag(s4_11_imag));
butterfly #(.IWIDTH(20)) bf_s4_4 (.x_real(s3_4_real_r), .x_imag(s3_4_imag_r), .y_real(s3_12_real_r), .y_imag(s3_12_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s4_4_real), .p_imag(s4_4_imag), .q_real(s4_12_real), .q_imag(s4_12_imag));
butterfly #(.IWIDTH(20)) bf_s4_5 (.x_real(s3_5_real_r), .x_imag(s3_5_imag_r), .y_real(s3_13_real_r), .y_imag(s3_13_imag_r), .w_real(W32_10_REAL), .w_imag(W32_10_IMAG), .p_real(s4_5_real), .p_imag(s4_5_imag), .q_real(s4_13_real), .q_imag(s4_13_imag));
butterfly #(.IWIDTH(20)) bf_s4_6 (.x_real(s3_6_real_r), .x_imag(s3_6_imag_r), .y_real(s3_14_real_r), .y_imag(s3_14_imag_r), .w_real(W32_12_REAL), .w_imag(W32_12_IMAG), .p_real(s4_6_real), .p_imag(s4_6_imag), .q_real(s4_14_real), .q_imag(s4_14_imag));
butterfly #(.IWIDTH(20)) bf_s4_7 (.x_real(s3_7_real_r), .x_imag(s3_7_imag_r), .y_real(s3_15_real_r), .y_imag(s3_15_imag_r), .w_real(W32_14_REAL), .w_imag(W32_14_IMAG), .p_real(s4_7_real), .p_imag(s4_7_imag), .q_real(s4_15_real), .q_imag(s4_15_imag));
butterfly #(.IWIDTH(20)) bf_s4_8 (.x_real(s3_16_real_r), .x_imag(s3_16_imag_r), .y_real(s3_24_real_r), .y_imag(s3_24_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s4_16_real), .p_imag(s4_16_imag), .q_real(s4_24_real), .q_imag(s4_24_imag));
butterfly #(.IWIDTH(20)) bf_s4_9 (.x_real(s3_17_real_r), .x_imag(s3_17_imag_r), .y_real(s3_25_real_r), .y_imag(s3_25_imag_r), .w_real(W32_2_REAL), .w_imag(W32_2_IMAG), .p_real(s4_17_real), .p_imag(s4_17_imag), .q_real(s4_25_real), .q_imag(s4_25_imag));
butterfly #(.IWIDTH(20)) bf_s4_10 (.x_real(s3_18_real_r), .x_imag(s3_18_imag_r), .y_real(s3_26_real_r), .y_imag(s3_26_imag_r), .w_real(W32_4_REAL), .w_imag(W32_4_IMAG), .p_real(s4_18_real), .p_imag(s4_18_imag), .q_real(s4_26_real), .q_imag(s4_26_imag));
butterfly #(.IWIDTH(20)) bf_s4_11 (.x_real(s3_19_real_r), .x_imag(s3_19_imag_r), .y_real(s3_27_real_r), .y_imag(s3_27_imag_r), .w_real(W32_6_REAL), .w_imag(W32_6_IMAG), .p_real(s4_19_real), .p_imag(s4_19_imag), .q_real(s4_27_real), .q_imag(s4_27_imag));
butterfly #(.IWIDTH(20)) bf_s4_12 (.x_real(s3_20_real_r), .x_imag(s3_20_imag_r), .y_real(s3_28_real_r), .y_imag(s3_28_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s4_20_real), .p_imag(s4_20_imag), .q_real(s4_28_real), .q_imag(s4_28_imag));
butterfly #(.IWIDTH(20)) bf_s4_13 (.x_real(s3_21_real_r), .x_imag(s3_21_imag_r), .y_real(s3_29_real_r), .y_imag(s3_29_imag_r), .w_real(W32_10_REAL), .w_imag(W32_10_IMAG), .p_real(s4_21_real), .p_imag(s4_21_imag), .q_real(s4_29_real), .q_imag(s4_29_imag));
butterfly #(.IWIDTH(20)) bf_s4_14 (.x_real(s3_22_real_r), .x_imag(s3_22_imag_r), .y_real(s3_30_real_r), .y_imag(s3_30_imag_r), .w_real(W32_12_REAL), .w_imag(W32_12_IMAG), .p_real(s4_22_real), .p_imag(s4_22_imag), .q_real(s4_30_real), .q_imag(s4_30_imag));
butterfly #(.IWIDTH(20)) bf_s4_15 (.x_real(s3_23_real_r), .x_imag(s3_23_imag_r), .y_real(s3_31_real_r), .y_imag(s3_31_imag_r), .w_real(W32_14_REAL), .w_imag(W32_14_IMAG), .p_real(s4_23_real), .p_imag(s4_23_imag), .q_real(s4_31_real), .q_imag(s4_31_imag));

// Pipeline registers after Stage 4
reg signed [20:0] s4_0_real_r, s4_0_imag_r;
reg signed [20:0] s4_1_real_r, s4_1_imag_r;
reg signed [20:0] s4_2_real_r, s4_2_imag_r;
reg signed [20:0] s4_3_real_r, s4_3_imag_r;
reg signed [20:0] s4_4_real_r, s4_4_imag_r;
reg signed [20:0] s4_5_real_r, s4_5_imag_r;
reg signed [20:0] s4_6_real_r, s4_6_imag_r;
reg signed [20:0] s4_7_real_r, s4_7_imag_r;
reg signed [20:0] s4_8_real_r, s4_8_imag_r;
reg signed [20:0] s4_9_real_r, s4_9_imag_r;
reg signed [20:0] s4_10_real_r, s4_10_imag_r;
reg signed [20:0] s4_11_real_r, s4_11_imag_r;
reg signed [20:0] s4_12_real_r, s4_12_imag_r;
reg signed [20:0] s4_13_real_r, s4_13_imag_r;
reg signed [20:0] s4_14_real_r, s4_14_imag_r;
reg signed [20:0] s4_15_real_r, s4_15_imag_r;
reg signed [20:0] s4_16_real_r, s4_16_imag_r;
reg signed [20:0] s4_17_real_r, s4_17_imag_r;
reg signed [20:0] s4_18_real_r, s4_18_imag_r;
reg signed [20:0] s4_19_real_r, s4_19_imag_r;
reg signed [20:0] s4_20_real_r, s4_20_imag_r;
reg signed [20:0] s4_21_real_r, s4_21_imag_r;
reg signed [20:0] s4_22_real_r, s4_22_imag_r;
reg signed [20:0] s4_23_real_r, s4_23_imag_r;
reg signed [20:0] s4_24_real_r, s4_24_imag_r;
reg signed [20:0] s4_25_real_r, s4_25_imag_r;
reg signed [20:0] s4_26_real_r, s4_26_imag_r;
reg signed [20:0] s4_27_real_r, s4_27_imag_r;
reg signed [20:0] s4_28_real_r, s4_28_imag_r;
reg signed [20:0] s4_29_real_r, s4_29_imag_r;
reg signed [20:0] s4_30_real_r, s4_30_imag_r;
reg signed [20:0] s4_31_real_r, s4_31_imag_r;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        s4_0_real_r <= 21'd0;  s4_0_imag_r <= 21'd0;
        s4_1_real_r <= 21'd0;  s4_1_imag_r <= 21'd0;
        s4_2_real_r <= 21'd0;  s4_2_imag_r <= 21'd0;
        s4_3_real_r <= 21'd0;  s4_3_imag_r <= 21'd0;
        s4_4_real_r <= 21'd0;  s4_4_imag_r <= 21'd0;
        s4_5_real_r <= 21'd0;  s4_5_imag_r <= 21'd0;
        s4_6_real_r <= 21'd0;  s4_6_imag_r <= 21'd0;
        s4_7_real_r <= 21'd0;  s4_7_imag_r <= 21'd0;
        s4_8_real_r <= 21'd0;  s4_8_imag_r <= 21'd0;
        s4_9_real_r <= 21'd0;  s4_9_imag_r <= 21'd0;
        s4_10_real_r <= 21'd0;  s4_10_imag_r <= 21'd0;
        s4_11_real_r <= 21'd0;  s4_11_imag_r <= 21'd0;
        s4_12_real_r <= 21'd0;  s4_12_imag_r <= 21'd0;
        s4_13_real_r <= 21'd0;  s4_13_imag_r <= 21'd0;
        s4_14_real_r <= 21'd0;  s4_14_imag_r <= 21'd0;
        s4_15_real_r <= 21'd0;  s4_15_imag_r <= 21'd0;
        s4_16_real_r <= 21'd0;  s4_16_imag_r <= 21'd0;
        s4_17_real_r <= 21'd0;  s4_17_imag_r <= 21'd0;
        s4_18_real_r <= 21'd0;  s4_18_imag_r <= 21'd0;
        s4_19_real_r <= 21'd0;  s4_19_imag_r <= 21'd0;
        s4_20_real_r <= 21'd0;  s4_20_imag_r <= 21'd0;
        s4_21_real_r <= 21'd0;  s4_21_imag_r <= 21'd0;
        s4_22_real_r <= 21'd0;  s4_22_imag_r <= 21'd0;
        s4_23_real_r <= 21'd0;  s4_23_imag_r <= 21'd0;
        s4_24_real_r <= 21'd0;  s4_24_imag_r <= 21'd0;
        s4_25_real_r <= 21'd0;  s4_25_imag_r <= 21'd0;
        s4_26_real_r <= 21'd0;  s4_26_imag_r <= 21'd0;
        s4_27_real_r <= 21'd0;  s4_27_imag_r <= 21'd0;
        s4_28_real_r <= 21'd0;  s4_28_imag_r <= 21'd0;
        s4_29_real_r <= 21'd0;  s4_29_imag_r <= 21'd0;
        s4_30_real_r <= 21'd0;  s4_30_imag_r <= 21'd0;
        s4_31_real_r <= 21'd0;  s4_31_imag_r <= 21'd0;
    end else begin
        s4_0_real_r <= s4_0_real;  s4_0_imag_r <= s4_0_imag;
        s4_1_real_r <= s4_1_real;  s4_1_imag_r <= s4_1_imag;
        s4_2_real_r <= s4_2_real;  s4_2_imag_r <= s4_2_imag;
        s4_3_real_r <= s4_3_real;  s4_3_imag_r <= s4_3_imag;
        s4_4_real_r <= s4_4_real;  s4_4_imag_r <= s4_4_imag;
        s4_5_real_r <= s4_5_real;  s4_5_imag_r <= s4_5_imag;
        s4_6_real_r <= s4_6_real;  s4_6_imag_r <= s4_6_imag;
        s4_7_real_r <= s4_7_real;  s4_7_imag_r <= s4_7_imag;
        s4_8_real_r <= s4_8_real;  s4_8_imag_r <= s4_8_imag;
        s4_9_real_r <= s4_9_real;  s4_9_imag_r <= s4_9_imag;
        s4_10_real_r <= s4_10_real;  s4_10_imag_r <= s4_10_imag;
        s4_11_real_r <= s4_11_real;  s4_11_imag_r <= s4_11_imag;
        s4_12_real_r <= s4_12_real;  s4_12_imag_r <= s4_12_imag;
        s4_13_real_r <= s4_13_real;  s4_13_imag_r <= s4_13_imag;
        s4_14_real_r <= s4_14_real;  s4_14_imag_r <= s4_14_imag;
        s4_15_real_r <= s4_15_real;  s4_15_imag_r <= s4_15_imag;
        s4_16_real_r <= s4_16_real;  s4_16_imag_r <= s4_16_imag;
        s4_17_real_r <= s4_17_real;  s4_17_imag_r <= s4_17_imag;
        s4_18_real_r <= s4_18_real;  s4_18_imag_r <= s4_18_imag;
        s4_19_real_r <= s4_19_real;  s4_19_imag_r <= s4_19_imag;
        s4_20_real_r <= s4_20_real;  s4_20_imag_r <= s4_20_imag;
        s4_21_real_r <= s4_21_real;  s4_21_imag_r <= s4_21_imag;
        s4_22_real_r <= s4_22_real;  s4_22_imag_r <= s4_22_imag;
        s4_23_real_r <= s4_23_real;  s4_23_imag_r <= s4_23_imag;
        s4_24_real_r <= s4_24_real;  s4_24_imag_r <= s4_24_imag;
        s4_25_real_r <= s4_25_real;  s4_25_imag_r <= s4_25_imag;
        s4_26_real_r <= s4_26_real;  s4_26_imag_r <= s4_26_imag;
        s4_27_real_r <= s4_27_real;  s4_27_imag_r <= s4_27_imag;
        s4_28_real_r <= s4_28_real;  s4_28_imag_r <= s4_28_imag;
        s4_29_real_r <= s4_29_real;  s4_29_imag_r <= s4_29_imag;
        s4_30_real_r <= s4_30_real;  s4_30_imag_r <= s4_30_imag;
        s4_31_real_r <= s4_31_real;  s4_31_imag_r <= s4_31_imag;
    end
end

// ============================================================
// Stage 5: 16 butterflies, 21-bit input -> 22-bit output
// ============================================================
wire signed [21:0] s5_0_real,  s5_0_imag,  s5_1_real,  s5_1_imag,  s5_2_real,  s5_2_imag,  s5_3_real,  s5_3_imag,  
                   s5_4_real,  s5_4_imag,  s5_5_real,  s5_5_imag,  s5_6_real,  s5_6_imag,  s5_7_real,  s5_7_imag,  
                   s5_8_real,  s5_8_imag,  s5_9_real,  s5_9_imag,  s5_10_real,  s5_10_imag,  s5_11_real,  s5_11_imag,  
                   s5_12_real,  s5_12_imag,  s5_13_real,  s5_13_imag,  s5_14_real,  s5_14_imag,  s5_15_real,  s5_15_imag,  
                   s5_16_real,  s5_16_imag,  s5_17_real,  s5_17_imag,  s5_18_real,  s5_18_imag,  s5_19_real,  s5_19_imag,  
                   s5_20_real,  s5_20_imag,  s5_21_real,  s5_21_imag,  s5_22_real,  s5_22_imag,  s5_23_real,  s5_23_imag,  
                   s5_24_real,  s5_24_imag,  s5_25_real,  s5_25_imag,  s5_26_real,  s5_26_imag,  s5_27_real,  s5_27_imag,  
                   s5_28_real,  s5_28_imag,  s5_29_real,  s5_29_imag,  s5_30_real,  s5_30_imag,  s5_31_real,  s5_31_imag;

butterfly #(.IWIDTH(21)) bf_s5_0 (.x_real(s4_0_real_r), .x_imag(s4_0_imag_r), .y_real(s4_16_real_r), .y_imag(s4_16_imag_r), .w_real(W32_0_REAL), .w_imag(W32_0_IMAG), .p_real(s5_0_real), .p_imag(s5_0_imag), .q_real(s5_16_real), .q_imag(s5_16_imag));
butterfly #(.IWIDTH(21)) bf_s5_1 (.x_real(s4_1_real_r), .x_imag(s4_1_imag_r), .y_real(s4_17_real_r), .y_imag(s4_17_imag_r), .w_real(W32_1_REAL), .w_imag(W32_1_IMAG), .p_real(s5_1_real), .p_imag(s5_1_imag), .q_real(s5_17_real), .q_imag(s5_17_imag));
butterfly #(.IWIDTH(21)) bf_s5_2 (.x_real(s4_2_real_r), .x_imag(s4_2_imag_r), .y_real(s4_18_real_r), .y_imag(s4_18_imag_r), .w_real(W32_2_REAL), .w_imag(W32_2_IMAG), .p_real(s5_2_real), .p_imag(s5_2_imag), .q_real(s5_18_real), .q_imag(s5_18_imag));
butterfly #(.IWIDTH(21)) bf_s5_3 (.x_real(s4_3_real_r), .x_imag(s4_3_imag_r), .y_real(s4_19_real_r), .y_imag(s4_19_imag_r), .w_real(W32_3_REAL), .w_imag(W32_3_IMAG), .p_real(s5_3_real), .p_imag(s5_3_imag), .q_real(s5_19_real), .q_imag(s5_19_imag));
butterfly #(.IWIDTH(21)) bf_s5_4 (.x_real(s4_4_real_r), .x_imag(s4_4_imag_r), .y_real(s4_20_real_r), .y_imag(s4_20_imag_r), .w_real(W32_4_REAL), .w_imag(W32_4_IMAG), .p_real(s5_4_real), .p_imag(s5_4_imag), .q_real(s5_20_real), .q_imag(s5_20_imag));
butterfly #(.IWIDTH(21)) bf_s5_5 (.x_real(s4_5_real_r), .x_imag(s4_5_imag_r), .y_real(s4_21_real_r), .y_imag(s4_21_imag_r), .w_real(W32_5_REAL), .w_imag(W32_5_IMAG), .p_real(s5_5_real), .p_imag(s5_5_imag), .q_real(s5_21_real), .q_imag(s5_21_imag));
butterfly #(.IWIDTH(21)) bf_s5_6 (.x_real(s4_6_real_r), .x_imag(s4_6_imag_r), .y_real(s4_22_real_r), .y_imag(s4_22_imag_r), .w_real(W32_6_REAL), .w_imag(W32_6_IMAG), .p_real(s5_6_real), .p_imag(s5_6_imag), .q_real(s5_22_real), .q_imag(s5_22_imag));
butterfly #(.IWIDTH(21)) bf_s5_7 (.x_real(s4_7_real_r), .x_imag(s4_7_imag_r), .y_real(s4_23_real_r), .y_imag(s4_23_imag_r), .w_real(W32_7_REAL), .w_imag(W32_7_IMAG), .p_real(s5_7_real), .p_imag(s5_7_imag), .q_real(s5_23_real), .q_imag(s5_23_imag));
butterfly #(.IWIDTH(21)) bf_s5_8 (.x_real(s4_8_real_r), .x_imag(s4_8_imag_r), .y_real(s4_24_real_r), .y_imag(s4_24_imag_r), .w_real(W32_8_REAL), .w_imag(W32_8_IMAG), .p_real(s5_8_real), .p_imag(s5_8_imag), .q_real(s5_24_real), .q_imag(s5_24_imag));
butterfly #(.IWIDTH(21)) bf_s5_9 (.x_real(s4_9_real_r), .x_imag(s4_9_imag_r), .y_real(s4_25_real_r), .y_imag(s4_25_imag_r), .w_real(W32_9_REAL), .w_imag(W32_9_IMAG), .p_real(s5_9_real), .p_imag(s5_9_imag), .q_real(s5_25_real), .q_imag(s5_25_imag));
butterfly #(.IWIDTH(21)) bf_s5_10 (.x_real(s4_10_real_r), .x_imag(s4_10_imag_r), .y_real(s4_26_real_r), .y_imag(s4_26_imag_r), .w_real(W32_10_REAL), .w_imag(W32_10_IMAG), .p_real(s5_10_real), .p_imag(s5_10_imag), .q_real(s5_26_real), .q_imag(s5_26_imag));
butterfly #(.IWIDTH(21)) bf_s5_11 (.x_real(s4_11_real_r), .x_imag(s4_11_imag_r), .y_real(s4_27_real_r), .y_imag(s4_27_imag_r), .w_real(W32_11_REAL), .w_imag(W32_11_IMAG), .p_real(s5_11_real), .p_imag(s5_11_imag), .q_real(s5_27_real), .q_imag(s5_27_imag));
butterfly #(.IWIDTH(21)) bf_s5_12 (.x_real(s4_12_real_r), .x_imag(s4_12_imag_r), .y_real(s4_28_real_r), .y_imag(s4_28_imag_r), .w_real(W32_12_REAL), .w_imag(W32_12_IMAG), .p_real(s5_12_real), .p_imag(s5_12_imag), .q_real(s5_28_real), .q_imag(s5_28_imag));
butterfly #(.IWIDTH(21)) bf_s5_13 (.x_real(s4_13_real_r), .x_imag(s4_13_imag_r), .y_real(s4_29_real_r), .y_imag(s4_29_imag_r), .w_real(W32_13_REAL), .w_imag(W32_13_IMAG), .p_real(s5_13_real), .p_imag(s5_13_imag), .q_real(s5_29_real), .q_imag(s5_29_imag));
butterfly #(.IWIDTH(21)) bf_s5_14 (.x_real(s4_14_real_r), .x_imag(s4_14_imag_r), .y_real(s4_30_real_r), .y_imag(s4_30_imag_r), .w_real(W32_14_REAL), .w_imag(W32_14_IMAG), .p_real(s5_14_real), .p_imag(s5_14_imag), .q_real(s5_30_real), .q_imag(s5_30_imag));
butterfly #(.IWIDTH(21)) bf_s5_15 (.x_real(s4_15_real_r), .x_imag(s4_15_imag_r), .y_real(s4_31_real_r), .y_imag(s4_31_imag_r), .w_real(W32_15_REAL), .w_imag(W32_15_IMAG), .p_real(s5_15_real), .p_imag(s5_15_imag), .q_real(s5_31_real), .q_imag(s5_31_imag));

// Pipeline registers after Stage 5
reg signed [21:0] s5_0_real_r, s5_0_imag_r;
reg signed [21:0] s5_1_real_r, s5_1_imag_r;
reg signed [21:0] s5_2_real_r, s5_2_imag_r;
reg signed [21:0] s5_3_real_r, s5_3_imag_r;
reg signed [21:0] s5_4_real_r, s5_4_imag_r;
reg signed [21:0] s5_5_real_r, s5_5_imag_r;
reg signed [21:0] s5_6_real_r, s5_6_imag_r;
reg signed [21:0] s5_7_real_r, s5_7_imag_r;
reg signed [21:0] s5_8_real_r, s5_8_imag_r;
reg signed [21:0] s5_9_real_r, s5_9_imag_r;
reg signed [21:0] s5_10_real_r, s5_10_imag_r;
reg signed [21:0] s5_11_real_r, s5_11_imag_r;
reg signed [21:0] s5_12_real_r, s5_12_imag_r;
reg signed [21:0] s5_13_real_r, s5_13_imag_r;
reg signed [21:0] s5_14_real_r, s5_14_imag_r;
reg signed [21:0] s5_15_real_r, s5_15_imag_r;
reg signed [21:0] s5_16_real_r, s5_16_imag_r;
reg signed [21:0] s5_17_real_r, s5_17_imag_r;
reg signed [21:0] s5_18_real_r, s5_18_imag_r;
reg signed [21:0] s5_19_real_r, s5_19_imag_r;
reg signed [21:0] s5_20_real_r, s5_20_imag_r;
reg signed [21:0] s5_21_real_r, s5_21_imag_r;
reg signed [21:0] s5_22_real_r, s5_22_imag_r;
reg signed [21:0] s5_23_real_r, s5_23_imag_r;
reg signed [21:0] s5_24_real_r, s5_24_imag_r;
reg signed [21:0] s5_25_real_r, s5_25_imag_r;
reg signed [21:0] s5_26_real_r, s5_26_imag_r;
reg signed [21:0] s5_27_real_r, s5_27_imag_r;
reg signed [21:0] s5_28_real_r, s5_28_imag_r;
reg signed [21:0] s5_29_real_r, s5_29_imag_r;
reg signed [21:0] s5_30_real_r, s5_30_imag_r;
reg signed [21:0] s5_31_real_r, s5_31_imag_r;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        s5_0_real_r <= 22'd0;  s5_0_imag_r <= 22'd0;
        s5_1_real_r <= 22'd0;  s5_1_imag_r <= 22'd0;
        s5_2_real_r <= 22'd0;  s5_2_imag_r <= 22'd0;
        s5_3_real_r <= 22'd0;  s5_3_imag_r <= 22'd0;
        s5_4_real_r <= 22'd0;  s5_4_imag_r <= 22'd0;
        s5_5_real_r <= 22'd0;  s5_5_imag_r <= 22'd0;
        s5_6_real_r <= 22'd0;  s5_6_imag_r <= 22'd0;
        s5_7_real_r <= 22'd0;  s5_7_imag_r <= 22'd0;
        s5_8_real_r <= 22'd0;  s5_8_imag_r <= 22'd0;
        s5_9_real_r <= 22'd0;  s5_9_imag_r <= 22'd0;
        s5_10_real_r <= 22'd0;  s5_10_imag_r <= 22'd0;
        s5_11_real_r <= 22'd0;  s5_11_imag_r <= 22'd0;
        s5_12_real_r <= 22'd0;  s5_12_imag_r <= 22'd0;
        s5_13_real_r <= 22'd0;  s5_13_imag_r <= 22'd0;
        s5_14_real_r <= 22'd0;  s5_14_imag_r <= 22'd0;
        s5_15_real_r <= 22'd0;  s5_15_imag_r <= 22'd0;
        s5_16_real_r <= 22'd0;  s5_16_imag_r <= 22'd0;
        s5_17_real_r <= 22'd0;  s5_17_imag_r <= 22'd0;
        s5_18_real_r <= 22'd0;  s5_18_imag_r <= 22'd0;
        s5_19_real_r <= 22'd0;  s5_19_imag_r <= 22'd0;
        s5_20_real_r <= 22'd0;  s5_20_imag_r <= 22'd0;
        s5_21_real_r <= 22'd0;  s5_21_imag_r <= 22'd0;
        s5_22_real_r <= 22'd0;  s5_22_imag_r <= 22'd0;
        s5_23_real_r <= 22'd0;  s5_23_imag_r <= 22'd0;
        s5_24_real_r <= 22'd0;  s5_24_imag_r <= 22'd0;
        s5_25_real_r <= 22'd0;  s5_25_imag_r <= 22'd0;
        s5_26_real_r <= 22'd0;  s5_26_imag_r <= 22'd0;
        s5_27_real_r <= 22'd0;  s5_27_imag_r <= 22'd0;
        s5_28_real_r <= 22'd0;  s5_28_imag_r <= 22'd0;
        s5_29_real_r <= 22'd0;  s5_29_imag_r <= 22'd0;
        s5_30_real_r <= 22'd0;  s5_30_imag_r <= 22'd0;
        s5_31_real_r <= 22'd0;  s5_31_imag_r <= 22'd0;
    end else begin
        s5_0_real_r <= s5_0_real;  s5_0_imag_r <= s5_0_imag;
        s5_1_real_r <= s5_1_real;  s5_1_imag_r <= s5_1_imag;
        s5_2_real_r <= s5_2_real;  s5_2_imag_r <= s5_2_imag;
        s5_3_real_r <= s5_3_real;  s5_3_imag_r <= s5_3_imag;
        s5_4_real_r <= s5_4_real;  s5_4_imag_r <= s5_4_imag;
        s5_5_real_r <= s5_5_real;  s5_5_imag_r <= s5_5_imag;
        s5_6_real_r <= s5_6_real;  s5_6_imag_r <= s5_6_imag;
        s5_7_real_r <= s5_7_real;  s5_7_imag_r <= s5_7_imag;
        s5_8_real_r <= s5_8_real;  s5_8_imag_r <= s5_8_imag;
        s5_9_real_r <= s5_9_real;  s5_9_imag_r <= s5_9_imag;
        s5_10_real_r <= s5_10_real;  s5_10_imag_r <= s5_10_imag;
        s5_11_real_r <= s5_11_real;  s5_11_imag_r <= s5_11_imag;
        s5_12_real_r <= s5_12_real;  s5_12_imag_r <= s5_12_imag;
        s5_13_real_r <= s5_13_real;  s5_13_imag_r <= s5_13_imag;
        s5_14_real_r <= s5_14_real;  s5_14_imag_r <= s5_14_imag;
        s5_15_real_r <= s5_15_real;  s5_15_imag_r <= s5_15_imag;
        s5_16_real_r <= s5_16_real;  s5_16_imag_r <= s5_16_imag;
        s5_17_real_r <= s5_17_real;  s5_17_imag_r <= s5_17_imag;
        s5_18_real_r <= s5_18_real;  s5_18_imag_r <= s5_18_imag;
        s5_19_real_r <= s5_19_real;  s5_19_imag_r <= s5_19_imag;
        s5_20_real_r <= s5_20_real;  s5_20_imag_r <= s5_20_imag;
        s5_21_real_r <= s5_21_real;  s5_21_imag_r <= s5_21_imag;
        s5_22_real_r <= s5_22_real;  s5_22_imag_r <= s5_22_imag;
        s5_23_real_r <= s5_23_real;  s5_23_imag_r <= s5_23_imag;
        s5_24_real_r <= s5_24_real;  s5_24_imag_r <= s5_24_imag;
        s5_25_real_r <= s5_25_real;  s5_25_imag_r <= s5_25_imag;
        s5_26_real_r <= s5_26_real;  s5_26_imag_r <= s5_26_imag;
        s5_27_real_r <= s5_27_real;  s5_27_imag_r <= s5_27_imag;
        s5_28_real_r <= s5_28_real;  s5_28_imag_r <= s5_28_imag;
        s5_29_real_r <= s5_29_real;  s5_29_imag_r <= s5_29_imag;
        s5_30_real_r <= s5_30_real;  s5_30_imag_r <= s5_30_imag;
        s5_31_real_r <= s5_31_real;  s5_31_imag_r <= s5_31_imag;
    end
end

// ============================================================
// Output Assignment
// ============================================================
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        y0_real <= 22'd0;  y0_imag <= 22'd0;
        y1_real <= 22'd0;  y1_imag <= 22'd0;
        y2_real <= 22'd0;  y2_imag <= 22'd0;
        y3_real <= 22'd0;  y3_imag <= 22'd0;
        y4_real <= 22'd0;  y4_imag <= 22'd0;
        y5_real <= 22'd0;  y5_imag <= 22'd0;
        y6_real <= 22'd0;  y6_imag <= 22'd0;
        y7_real <= 22'd0;  y7_imag <= 22'd0;
        y8_real <= 22'd0;  y8_imag <= 22'd0;
        y9_real <= 22'd0;  y9_imag <= 22'd0;
        y10_real <= 22'd0;  y10_imag <= 22'd0;
        y11_real <= 22'd0;  y11_imag <= 22'd0;
        y12_real <= 22'd0;  y12_imag <= 22'd0;
        y13_real <= 22'd0;  y13_imag <= 22'd0;
        y14_real <= 22'd0;  y14_imag <= 22'd0;
        y15_real <= 22'd0;  y15_imag <= 22'd0;
        y16_real <= 22'd0;  y16_imag <= 22'd0;
        y17_real <= 22'd0;  y17_imag <= 22'd0;
        y18_real <= 22'd0;  y18_imag <= 22'd0;
        y19_real <= 22'd0;  y19_imag <= 22'd0;
        y20_real <= 22'd0;  y20_imag <= 22'd0;
        y21_real <= 22'd0;  y21_imag <= 22'd0;
        y22_real <= 22'd0;  y22_imag <= 22'd0;
        y23_real <= 22'd0;  y23_imag <= 22'd0;
        y24_real <= 22'd0;  y24_imag <= 22'd0;
        y25_real <= 22'd0;  y25_imag <= 22'd0;
        y26_real <= 22'd0;  y26_imag <= 22'd0;
        y27_real <= 22'd0;  y27_imag <= 22'd0;
        y28_real <= 22'd0;  y28_imag <= 22'd0;
        y29_real <= 22'd0;  y29_imag <= 22'd0;
        y30_real <= 22'd0;  y30_imag <= 22'd0;
        y31_real <= 22'd0;  y31_imag <= 22'd0;
    end else begin
        y0_real <= s5_0_real_r;  y0_imag <= s5_0_imag_r;
        y1_real <= s5_1_real_r;  y1_imag <= s5_1_imag_r;
        y2_real <= s5_2_real_r;  y2_imag <= s5_2_imag_r;
        y3_real <= s5_3_real_r;  y3_imag <= s5_3_imag_r;
        y4_real <= s5_4_real_r;  y4_imag <= s5_4_imag_r;
        y5_real <= s5_5_real_r;  y5_imag <= s5_5_imag_r;
        y6_real <= s5_6_real_r;  y6_imag <= s5_6_imag_r;
        y7_real <= s5_7_real_r;  y7_imag <= s5_7_imag_r;
        y8_real <= s5_8_real_r;  y8_imag <= s5_8_imag_r;
        y9_real <= s5_9_real_r;  y9_imag <= s5_9_imag_r;
        y10_real <= s5_10_real_r;  y10_imag <= s5_10_imag_r;
        y11_real <= s5_11_real_r;  y11_imag <= s5_11_imag_r;
        y12_real <= s5_12_real_r;  y12_imag <= s5_12_imag_r;
        y13_real <= s5_13_real_r;  y13_imag <= s5_13_imag_r;
        y14_real <= s5_14_real_r;  y14_imag <= s5_14_imag_r;
        y15_real <= s5_15_real_r;  y15_imag <= s5_15_imag_r;
        y16_real <= s5_16_real_r;  y16_imag <= s5_16_imag_r;
        y17_real <= s5_17_real_r;  y17_imag <= s5_17_imag_r;
        y18_real <= s5_18_real_r;  y18_imag <= s5_18_imag_r;
        y19_real <= s5_19_real_r;  y19_imag <= s5_19_imag_r;
        y20_real <= s5_20_real_r;  y20_imag <= s5_20_imag_r;
        y21_real <= s5_21_real_r;  y21_imag <= s5_21_imag_r;
        y22_real <= s5_22_real_r;  y22_imag <= s5_22_imag_r;
        y23_real <= s5_23_real_r;  y23_imag <= s5_23_imag_r;
        y24_real <= s5_24_real_r;  y24_imag <= s5_24_imag_r;
        y25_real <= s5_25_real_r;  y25_imag <= s5_25_imag_r;
        y26_real <= s5_26_real_r;  y26_imag <= s5_26_imag_r;
        y27_real <= s5_27_real_r;  y27_imag <= s5_27_imag_r;
        y28_real <= s5_28_real_r;  y28_imag <= s5_28_imag_r;
        y29_real <= s5_29_real_r;  y29_imag <= s5_29_imag_r;
        y30_real <= s5_30_real_r;  y30_imag <= s5_30_imag_r;
        y31_real <= s5_31_real_r;  y31_imag <= s5_31_imag_r;
    end
end

endmodule
