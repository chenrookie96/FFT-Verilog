// 128-Point FFT Module with Pipeline (Radix-2 DIT)
// 7-stage pipeline design for improved timing
// Input: 17-bit, Output: 24-bit
// Latency: 7 clock cycles, Throughput: 1 FFT per cycle (after pipeline fills)

`timescale 1ns / 1ps

module fft_128pt_pipeline(
    input clk,
    input rst_n,
    input valid_in,
    
    // 128 complex inputs (17-bit)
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
    input  signed [16:0] x10_real,   input  signed [16:0] x10_imag,
    input  signed [16:0] x11_real,   input  signed [16:0] x11_imag,
    input  signed [16:0] x12_real,   input  signed [16:0] x12_imag,
    input  signed [16:0] x13_real,   input  signed [16:0] x13_imag,
    input  signed [16:0] x14_real,   input  signed [16:0] x14_imag,
    input  signed [16:0] x15_real,   input  signed [16:0] x15_imag,
    input  signed [16:0] x16_real,   input  signed [16:0] x16_imag,
    input  signed [16:0] x17_real,   input  signed [16:0] x17_imag,
    input  signed [16:0] x18_real,   input  signed [16:0] x18_imag,
    input  signed [16:0] x19_real,   input  signed [16:0] x19_imag,
    input  signed [16:0] x20_real,   input  signed [16:0] x20_imag,
    input  signed [16:0] x21_real,   input  signed [16:0] x21_imag,
    input  signed [16:0] x22_real,   input  signed [16:0] x22_imag,
    input  signed [16:0] x23_real,   input  signed [16:0] x23_imag,
    input  signed [16:0] x24_real,   input  signed [16:0] x24_imag,
    input  signed [16:0] x25_real,   input  signed [16:0] x25_imag,
    input  signed [16:0] x26_real,   input  signed [16:0] x26_imag,
    input  signed [16:0] x27_real,   input  signed [16:0] x27_imag,
    input  signed [16:0] x28_real,   input  signed [16:0] x28_imag,
    input  signed [16:0] x29_real,   input  signed [16:0] x29_imag,
    input  signed [16:0] x30_real,   input  signed [16:0] x30_imag,
    input  signed [16:0] x31_real,   input  signed [16:0] x31_imag,
    input  signed [16:0] x32_real,   input  signed [16:0] x32_imag,
    input  signed [16:0] x33_real,   input  signed [16:0] x33_imag,
    input  signed [16:0] x34_real,   input  signed [16:0] x34_imag,
    input  signed [16:0] x35_real,   input  signed [16:0] x35_imag,
    input  signed [16:0] x36_real,   input  signed [16:0] x36_imag,
    input  signed [16:0] x37_real,   input  signed [16:0] x37_imag,
    input  signed [16:0] x38_real,   input  signed [16:0] x38_imag,
    input  signed [16:0] x39_real,   input  signed [16:0] x39_imag,
    input  signed [16:0] x40_real,   input  signed [16:0] x40_imag,
    input  signed [16:0] x41_real,   input  signed [16:0] x41_imag,
    input  signed [16:0] x42_real,   input  signed [16:0] x42_imag,
    input  signed [16:0] x43_real,   input  signed [16:0] x43_imag,
    input  signed [16:0] x44_real,   input  signed [16:0] x44_imag,
    input  signed [16:0] x45_real,   input  signed [16:0] x45_imag,
    input  signed [16:0] x46_real,   input  signed [16:0] x46_imag,
    input  signed [16:0] x47_real,   input  signed [16:0] x47_imag,
    input  signed [16:0] x48_real,   input  signed [16:0] x48_imag,
    input  signed [16:0] x49_real,   input  signed [16:0] x49_imag,
    input  signed [16:0] x50_real,   input  signed [16:0] x50_imag,
    input  signed [16:0] x51_real,   input  signed [16:0] x51_imag,
    input  signed [16:0] x52_real,   input  signed [16:0] x52_imag,
    input  signed [16:0] x53_real,   input  signed [16:0] x53_imag,
    input  signed [16:0] x54_real,   input  signed [16:0] x54_imag,
    input  signed [16:0] x55_real,   input  signed [16:0] x55_imag,
    input  signed [16:0] x56_real,   input  signed [16:0] x56_imag,
    input  signed [16:0] x57_real,   input  signed [16:0] x57_imag,
    input  signed [16:0] x58_real,   input  signed [16:0] x58_imag,
    input  signed [16:0] x59_real,   input  signed [16:0] x59_imag,
    input  signed [16:0] x60_real,   input  signed [16:0] x60_imag,
    input  signed [16:0] x61_real,   input  signed [16:0] x61_imag,
    input  signed [16:0] x62_real,   input  signed [16:0] x62_imag,
    input  signed [16:0] x63_real,   input  signed [16:0] x63_imag,
    input  signed [16:0] x64_real,   input  signed [16:0] x64_imag,
    input  signed [16:0] x65_real,   input  signed [16:0] x65_imag,
    input  signed [16:0] x66_real,   input  signed [16:0] x66_imag,
    input  signed [16:0] x67_real,   input  signed [16:0] x67_imag,
    input  signed [16:0] x68_real,   input  signed [16:0] x68_imag,
    input  signed [16:0] x69_real,   input  signed [16:0] x69_imag,
    input  signed [16:0] x70_real,   input  signed [16:0] x70_imag,
    input  signed [16:0] x71_real,   input  signed [16:0] x71_imag,
    input  signed [16:0] x72_real,   input  signed [16:0] x72_imag,
    input  signed [16:0] x73_real,   input  signed [16:0] x73_imag,
    input  signed [16:0] x74_real,   input  signed [16:0] x74_imag,
    input  signed [16:0] x75_real,   input  signed [16:0] x75_imag,
    input  signed [16:0] x76_real,   input  signed [16:0] x76_imag,
    input  signed [16:0] x77_real,   input  signed [16:0] x77_imag,
    input  signed [16:0] x78_real,   input  signed [16:0] x78_imag,
    input  signed [16:0] x79_real,   input  signed [16:0] x79_imag,
    input  signed [16:0] x80_real,   input  signed [16:0] x80_imag,
    input  signed [16:0] x81_real,   input  signed [16:0] x81_imag,
    input  signed [16:0] x82_real,   input  signed [16:0] x82_imag,
    input  signed [16:0] x83_real,   input  signed [16:0] x83_imag,
    input  signed [16:0] x84_real,   input  signed [16:0] x84_imag,
    input  signed [16:0] x85_real,   input  signed [16:0] x85_imag,
    input  signed [16:0] x86_real,   input  signed [16:0] x86_imag,
    input  signed [16:0] x87_real,   input  signed [16:0] x87_imag,
    input  signed [16:0] x88_real,   input  signed [16:0] x88_imag,
    input  signed [16:0] x89_real,   input  signed [16:0] x89_imag,
    input  signed [16:0] x90_real,   input  signed [16:0] x90_imag,
    input  signed [16:0] x91_real,   input  signed [16:0] x91_imag,
    input  signed [16:0] x92_real,   input  signed [16:0] x92_imag,
    input  signed [16:0] x93_real,   input  signed [16:0] x93_imag,
    input  signed [16:0] x94_real,   input  signed [16:0] x94_imag,
    input  signed [16:0] x95_real,   input  signed [16:0] x95_imag,
    input  signed [16:0] x96_real,   input  signed [16:0] x96_imag,
    input  signed [16:0] x97_real,   input  signed [16:0] x97_imag,
    input  signed [16:0] x98_real,   input  signed [16:0] x98_imag,
    input  signed [16:0] x99_real,   input  signed [16:0] x99_imag,
    input  signed [16:0] x100_real,   input  signed [16:0] x100_imag,
    input  signed [16:0] x101_real,   input  signed [16:0] x101_imag,
    input  signed [16:0] x102_real,   input  signed [16:0] x102_imag,
    input  signed [16:0] x103_real,   input  signed [16:0] x103_imag,
    input  signed [16:0] x104_real,   input  signed [16:0] x104_imag,
    input  signed [16:0] x105_real,   input  signed [16:0] x105_imag,
    input  signed [16:0] x106_real,   input  signed [16:0] x106_imag,
    input  signed [16:0] x107_real,   input  signed [16:0] x107_imag,
    input  signed [16:0] x108_real,   input  signed [16:0] x108_imag,
    input  signed [16:0] x109_real,   input  signed [16:0] x109_imag,
    input  signed [16:0] x110_real,   input  signed [16:0] x110_imag,
    input  signed [16:0] x111_real,   input  signed [16:0] x111_imag,
    input  signed [16:0] x112_real,   input  signed [16:0] x112_imag,
    input  signed [16:0] x113_real,   input  signed [16:0] x113_imag,
    input  signed [16:0] x114_real,   input  signed [16:0] x114_imag,
    input  signed [16:0] x115_real,   input  signed [16:0] x115_imag,
    input  signed [16:0] x116_real,   input  signed [16:0] x116_imag,
    input  signed [16:0] x117_real,   input  signed [16:0] x117_imag,
    input  signed [16:0] x118_real,   input  signed [16:0] x118_imag,
    input  signed [16:0] x119_real,   input  signed [16:0] x119_imag,
    input  signed [16:0] x120_real,   input  signed [16:0] x120_imag,
    input  signed [16:0] x121_real,   input  signed [16:0] x121_imag,
    input  signed [16:0] x122_real,   input  signed [16:0] x122_imag,
    input  signed [16:0] x123_real,   input  signed [16:0] x123_imag,
    input  signed [16:0] x124_real,   input  signed [16:0] x124_imag,
    input  signed [16:0] x125_real,   input  signed [16:0] x125_imag,
    input  signed [16:0] x126_real,   input  signed [16:0] x126_imag,
    input  signed [16:0] x127_real,   input  signed [16:0] x127_imag,
    
    // 128 complex outputs (24-bit)
    output reg signed [23:0] y0_real,   output reg signed [23:0] y0_imag,
    output reg signed [23:0] y1_real,   output reg signed [23:0] y1_imag,
    output reg signed [23:0] y2_real,   output reg signed [23:0] y2_imag,
    output reg signed [23:0] y3_real,   output reg signed [23:0] y3_imag,
    output reg signed [23:0] y4_real,   output reg signed [23:0] y4_imag,
    output reg signed [23:0] y5_real,   output reg signed [23:0] y5_imag,
    output reg signed [23:0] y6_real,   output reg signed [23:0] y6_imag,
    output reg signed [23:0] y7_real,   output reg signed [23:0] y7_imag,
    output reg signed [23:0] y8_real,   output reg signed [23:0] y8_imag,
    output reg signed [23:0] y9_real,   output reg signed [23:0] y9_imag,
    output reg signed [23:0] y10_real,   output reg signed [23:0] y10_imag,
    output reg signed [23:0] y11_real,   output reg signed [23:0] y11_imag,
    output reg signed [23:0] y12_real,   output reg signed [23:0] y12_imag,
    output reg signed [23:0] y13_real,   output reg signed [23:0] y13_imag,
    output reg signed [23:0] y14_real,   output reg signed [23:0] y14_imag,
    output reg signed [23:0] y15_real,   output reg signed [23:0] y15_imag,
    output reg signed [23:0] y16_real,   output reg signed [23:0] y16_imag,
    output reg signed [23:0] y17_real,   output reg signed [23:0] y17_imag,
    output reg signed [23:0] y18_real,   output reg signed [23:0] y18_imag,
    output reg signed [23:0] y19_real,   output reg signed [23:0] y19_imag,
    output reg signed [23:0] y20_real,   output reg signed [23:0] y20_imag,
    output reg signed [23:0] y21_real,   output reg signed [23:0] y21_imag,
    output reg signed [23:0] y22_real,   output reg signed [23:0] y22_imag,
    output reg signed [23:0] y23_real,   output reg signed [23:0] y23_imag,
    output reg signed [23:0] y24_real,   output reg signed [23:0] y24_imag,
    output reg signed [23:0] y25_real,   output reg signed [23:0] y25_imag,
    output reg signed [23:0] y26_real,   output reg signed [23:0] y26_imag,
    output reg signed [23:0] y27_real,   output reg signed [23:0] y27_imag,
    output reg signed [23:0] y28_real,   output reg signed [23:0] y28_imag,
    output reg signed [23:0] y29_real,   output reg signed [23:0] y29_imag,
    output reg signed [23:0] y30_real,   output reg signed [23:0] y30_imag,
    output reg signed [23:0] y31_real,   output reg signed [23:0] y31_imag,
    output reg signed [23:0] y32_real,   output reg signed [23:0] y32_imag,
    output reg signed [23:0] y33_real,   output reg signed [23:0] y33_imag,
    output reg signed [23:0] y34_real,   output reg signed [23:0] y34_imag,
    output reg signed [23:0] y35_real,   output reg signed [23:0] y35_imag,
    output reg signed [23:0] y36_real,   output reg signed [23:0] y36_imag,
    output reg signed [23:0] y37_real,   output reg signed [23:0] y37_imag,
    output reg signed [23:0] y38_real,   output reg signed [23:0] y38_imag,
    output reg signed [23:0] y39_real,   output reg signed [23:0] y39_imag,
    output reg signed [23:0] y40_real,   output reg signed [23:0] y40_imag,
    output reg signed [23:0] y41_real,   output reg signed [23:0] y41_imag,
    output reg signed [23:0] y42_real,   output reg signed [23:0] y42_imag,
    output reg signed [23:0] y43_real,   output reg signed [23:0] y43_imag,
    output reg signed [23:0] y44_real,   output reg signed [23:0] y44_imag,
    output reg signed [23:0] y45_real,   output reg signed [23:0] y45_imag,
    output reg signed [23:0] y46_real,   output reg signed [23:0] y46_imag,
    output reg signed [23:0] y47_real,   output reg signed [23:0] y47_imag,
    output reg signed [23:0] y48_real,   output reg signed [23:0] y48_imag,
    output reg signed [23:0] y49_real,   output reg signed [23:0] y49_imag,
    output reg signed [23:0] y50_real,   output reg signed [23:0] y50_imag,
    output reg signed [23:0] y51_real,   output reg signed [23:0] y51_imag,
    output reg signed [23:0] y52_real,   output reg signed [23:0] y52_imag,
    output reg signed [23:0] y53_real,   output reg signed [23:0] y53_imag,
    output reg signed [23:0] y54_real,   output reg signed [23:0] y54_imag,
    output reg signed [23:0] y55_real,   output reg signed [23:0] y55_imag,
    output reg signed [23:0] y56_real,   output reg signed [23:0] y56_imag,
    output reg signed [23:0] y57_real,   output reg signed [23:0] y57_imag,
    output reg signed [23:0] y58_real,   output reg signed [23:0] y58_imag,
    output reg signed [23:0] y59_real,   output reg signed [23:0] y59_imag,
    output reg signed [23:0] y60_real,   output reg signed [23:0] y60_imag,
    output reg signed [23:0] y61_real,   output reg signed [23:0] y61_imag,
    output reg signed [23:0] y62_real,   output reg signed [23:0] y62_imag,
    output reg signed [23:0] y63_real,   output reg signed [23:0] y63_imag,
    output reg signed [23:0] y64_real,   output reg signed [23:0] y64_imag,
    output reg signed [23:0] y65_real,   output reg signed [23:0] y65_imag,
    output reg signed [23:0] y66_real,   output reg signed [23:0] y66_imag,
    output reg signed [23:0] y67_real,   output reg signed [23:0] y67_imag,
    output reg signed [23:0] y68_real,   output reg signed [23:0] y68_imag,
    output reg signed [23:0] y69_real,   output reg signed [23:0] y69_imag,
    output reg signed [23:0] y70_real,   output reg signed [23:0] y70_imag,
    output reg signed [23:0] y71_real,   output reg signed [23:0] y71_imag,
    output reg signed [23:0] y72_real,   output reg signed [23:0] y72_imag,
    output reg signed [23:0] y73_real,   output reg signed [23:0] y73_imag,
    output reg signed [23:0] y74_real,   output reg signed [23:0] y74_imag,
    output reg signed [23:0] y75_real,   output reg signed [23:0] y75_imag,
    output reg signed [23:0] y76_real,   output reg signed [23:0] y76_imag,
    output reg signed [23:0] y77_real,   output reg signed [23:0] y77_imag,
    output reg signed [23:0] y78_real,   output reg signed [23:0] y78_imag,
    output reg signed [23:0] y79_real,   output reg signed [23:0] y79_imag,
    output reg signed [23:0] y80_real,   output reg signed [23:0] y80_imag,
    output reg signed [23:0] y81_real,   output reg signed [23:0] y81_imag,
    output reg signed [23:0] y82_real,   output reg signed [23:0] y82_imag,
    output reg signed [23:0] y83_real,   output reg signed [23:0] y83_imag,
    output reg signed [23:0] y84_real,   output reg signed [23:0] y84_imag,
    output reg signed [23:0] y85_real,   output reg signed [23:0] y85_imag,
    output reg signed [23:0] y86_real,   output reg signed [23:0] y86_imag,
    output reg signed [23:0] y87_real,   output reg signed [23:0] y87_imag,
    output reg signed [23:0] y88_real,   output reg signed [23:0] y88_imag,
    output reg signed [23:0] y89_real,   output reg signed [23:0] y89_imag,
    output reg signed [23:0] y90_real,   output reg signed [23:0] y90_imag,
    output reg signed [23:0] y91_real,   output reg signed [23:0] y91_imag,
    output reg signed [23:0] y92_real,   output reg signed [23:0] y92_imag,
    output reg signed [23:0] y93_real,   output reg signed [23:0] y93_imag,
    output reg signed [23:0] y94_real,   output reg signed [23:0] y94_imag,
    output reg signed [23:0] y95_real,   output reg signed [23:0] y95_imag,
    output reg signed [23:0] y96_real,   output reg signed [23:0] y96_imag,
    output reg signed [23:0] y97_real,   output reg signed [23:0] y97_imag,
    output reg signed [23:0] y98_real,   output reg signed [23:0] y98_imag,
    output reg signed [23:0] y99_real,   output reg signed [23:0] y99_imag,
    output reg signed [23:0] y100_real,   output reg signed [23:0] y100_imag,
    output reg signed [23:0] y101_real,   output reg signed [23:0] y101_imag,
    output reg signed [23:0] y102_real,   output reg signed [23:0] y102_imag,
    output reg signed [23:0] y103_real,   output reg signed [23:0] y103_imag,
    output reg signed [23:0] y104_real,   output reg signed [23:0] y104_imag,
    output reg signed [23:0] y105_real,   output reg signed [23:0] y105_imag,
    output reg signed [23:0] y106_real,   output reg signed [23:0] y106_imag,
    output reg signed [23:0] y107_real,   output reg signed [23:0] y107_imag,
    output reg signed [23:0] y108_real,   output reg signed [23:0] y108_imag,
    output reg signed [23:0] y109_real,   output reg signed [23:0] y109_imag,
    output reg signed [23:0] y110_real,   output reg signed [23:0] y110_imag,
    output reg signed [23:0] y111_real,   output reg signed [23:0] y111_imag,
    output reg signed [23:0] y112_real,   output reg signed [23:0] y112_imag,
    output reg signed [23:0] y113_real,   output reg signed [23:0] y113_imag,
    output reg signed [23:0] y114_real,   output reg signed [23:0] y114_imag,
    output reg signed [23:0] y115_real,   output reg signed [23:0] y115_imag,
    output reg signed [23:0] y116_real,   output reg signed [23:0] y116_imag,
    output reg signed [23:0] y117_real,   output reg signed [23:0] y117_imag,
    output reg signed [23:0] y118_real,   output reg signed [23:0] y118_imag,
    output reg signed [23:0] y119_real,   output reg signed [23:0] y119_imag,
    output reg signed [23:0] y120_real,   output reg signed [23:0] y120_imag,
    output reg signed [23:0] y121_real,   output reg signed [23:0] y121_imag,
    output reg signed [23:0] y122_real,   output reg signed [23:0] y122_imag,
    output reg signed [23:0] y123_real,   output reg signed [23:0] y123_imag,
    output reg signed [23:0] y124_real,   output reg signed [23:0] y124_imag,
    output reg signed [23:0] y125_real,   output reg signed [23:0] y125_imag,
    output reg signed [23:0] y126_real,   output reg signed [23:0] y126_imag,
    output reg signed [23:0] y127_real,   output reg signed [23:0] y127_imag,
    
    output reg valid_out
);

`include "twiddle_128pt.vh"

// Valid signal pipeline
reg valid_s1, valid_s2, valid_s3, valid_s4, valid_s5, valid_s6, valid_s7;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        valid_s1 <= 1'b0;
        valid_s2 <= 1'b0;
        valid_s3 <= 1'b0;
        valid_s4 <= 1'b0;
        valid_s5 <= 1'b0;
        valid_s6 <= 1'b0;
        valid_s7 <= 1'b0;
        valid_out <= 1'b0;
    end else begin
        valid_s1 <= valid_in;
        valid_s2 <= valid_s1;
        valid_s3 <= valid_s2;
        valid_s4 <= valid_s3;
        valid_s5 <= valid_s4;
        valid_s6 <= valid_s5;
        valid_s7 <= valid_s6;
        valid_out <= valid_s7;
    end
end

// Get project root directory
// (This is handled by the include path)

// ============================================================
// Bit Reversal (Input Reordering)
// ============================================================
wire signed [16:0] s0_0_real  = x0_real;   wire signed [16:0] s0_0_imag  = x0_imag;  // x0 -> br0
wire signed [16:0] s0_1_real  = x64_real;   wire signed [16:0] s0_1_imag  = x64_imag;  // x64 -> br1
wire signed [16:0] s0_2_real  = x32_real;   wire signed [16:0] s0_2_imag  = x32_imag;  // x32 -> br2
wire signed [16:0] s0_3_real  = x96_real;   wire signed [16:0] s0_3_imag  = x96_imag;  // x96 -> br3
wire signed [16:0] s0_4_real  = x16_real;   wire signed [16:0] s0_4_imag  = x16_imag;  // x16 -> br4
wire signed [16:0] s0_5_real  = x80_real;   wire signed [16:0] s0_5_imag  = x80_imag;  // x80 -> br5
wire signed [16:0] s0_6_real  = x48_real;   wire signed [16:0] s0_6_imag  = x48_imag;  // x48 -> br6
wire signed [16:0] s0_7_real  = x112_real;   wire signed [16:0] s0_7_imag  = x112_imag;  // x112 -> br7
wire signed [16:0] s0_8_real  = x8_real;   wire signed [16:0] s0_8_imag  = x8_imag;  // x8 -> br8
wire signed [16:0] s0_9_real  = x72_real;   wire signed [16:0] s0_9_imag  = x72_imag;  // x72 -> br9
wire signed [16:0] s0_10_real  = x40_real;   wire signed [16:0] s0_10_imag  = x40_imag;  // x40 -> br10
wire signed [16:0] s0_11_real  = x104_real;   wire signed [16:0] s0_11_imag  = x104_imag;  // x104 -> br11
wire signed [16:0] s0_12_real  = x24_real;   wire signed [16:0] s0_12_imag  = x24_imag;  // x24 -> br12
wire signed [16:0] s0_13_real  = x88_real;   wire signed [16:0] s0_13_imag  = x88_imag;  // x88 -> br13
wire signed [16:0] s0_14_real  = x56_real;   wire signed [16:0] s0_14_imag  = x56_imag;  // x56 -> br14
wire signed [16:0] s0_15_real  = x120_real;   wire signed [16:0] s0_15_imag  = x120_imag;  // x120 -> br15
wire signed [16:0] s0_16_real  = x4_real;   wire signed [16:0] s0_16_imag  = x4_imag;  // x4 -> br16
wire signed [16:0] s0_17_real  = x68_real;   wire signed [16:0] s0_17_imag  = x68_imag;  // x68 -> br17
wire signed [16:0] s0_18_real  = x36_real;   wire signed [16:0] s0_18_imag  = x36_imag;  // x36 -> br18
wire signed [16:0] s0_19_real  = x100_real;   wire signed [16:0] s0_19_imag  = x100_imag;  // x100 -> br19
wire signed [16:0] s0_20_real  = x20_real;   wire signed [16:0] s0_20_imag  = x20_imag;  // x20 -> br20
wire signed [16:0] s0_21_real  = x84_real;   wire signed [16:0] s0_21_imag  = x84_imag;  // x84 -> br21
wire signed [16:0] s0_22_real  = x52_real;   wire signed [16:0] s0_22_imag  = x52_imag;  // x52 -> br22
wire signed [16:0] s0_23_real  = x116_real;   wire signed [16:0] s0_23_imag  = x116_imag;  // x116 -> br23
wire signed [16:0] s0_24_real  = x12_real;   wire signed [16:0] s0_24_imag  = x12_imag;  // x12 -> br24
wire signed [16:0] s0_25_real  = x76_real;   wire signed [16:0] s0_25_imag  = x76_imag;  // x76 -> br25
wire signed [16:0] s0_26_real  = x44_real;   wire signed [16:0] s0_26_imag  = x44_imag;  // x44 -> br26
wire signed [16:0] s0_27_real  = x108_real;   wire signed [16:0] s0_27_imag  = x108_imag;  // x108 -> br27
wire signed [16:0] s0_28_real  = x28_real;   wire signed [16:0] s0_28_imag  = x28_imag;  // x28 -> br28
wire signed [16:0] s0_29_real  = x92_real;   wire signed [16:0] s0_29_imag  = x92_imag;  // x92 -> br29
wire signed [16:0] s0_30_real  = x60_real;   wire signed [16:0] s0_30_imag  = x60_imag;  // x60 -> br30
wire signed [16:0] s0_31_real  = x124_real;   wire signed [16:0] s0_31_imag  = x124_imag;  // x124 -> br31
wire signed [16:0] s0_32_real  = x2_real;   wire signed [16:0] s0_32_imag  = x2_imag;  // x2 -> br32
wire signed [16:0] s0_33_real  = x66_real;   wire signed [16:0] s0_33_imag  = x66_imag;  // x66 -> br33
wire signed [16:0] s0_34_real  = x34_real;   wire signed [16:0] s0_34_imag  = x34_imag;  // x34 -> br34
wire signed [16:0] s0_35_real  = x98_real;   wire signed [16:0] s0_35_imag  = x98_imag;  // x98 -> br35
wire signed [16:0] s0_36_real  = x18_real;   wire signed [16:0] s0_36_imag  = x18_imag;  // x18 -> br36
wire signed [16:0] s0_37_real  = x82_real;   wire signed [16:0] s0_37_imag  = x82_imag;  // x82 -> br37
wire signed [16:0] s0_38_real  = x50_real;   wire signed [16:0] s0_38_imag  = x50_imag;  // x50 -> br38
wire signed [16:0] s0_39_real  = x114_real;   wire signed [16:0] s0_39_imag  = x114_imag;  // x114 -> br39
wire signed [16:0] s0_40_real  = x10_real;   wire signed [16:0] s0_40_imag  = x10_imag;  // x10 -> br40
wire signed [16:0] s0_41_real  = x74_real;   wire signed [16:0] s0_41_imag  = x74_imag;  // x74 -> br41
wire signed [16:0] s0_42_real  = x42_real;   wire signed [16:0] s0_42_imag  = x42_imag;  // x42 -> br42
wire signed [16:0] s0_43_real  = x106_real;   wire signed [16:0] s0_43_imag  = x106_imag;  // x106 -> br43
wire signed [16:0] s0_44_real  = x26_real;   wire signed [16:0] s0_44_imag  = x26_imag;  // x26 -> br44
wire signed [16:0] s0_45_real  = x90_real;   wire signed [16:0] s0_45_imag  = x90_imag;  // x90 -> br45
wire signed [16:0] s0_46_real  = x58_real;   wire signed [16:0] s0_46_imag  = x58_imag;  // x58 -> br46
wire signed [16:0] s0_47_real  = x122_real;   wire signed [16:0] s0_47_imag  = x122_imag;  // x122 -> br47
wire signed [16:0] s0_48_real  = x6_real;   wire signed [16:0] s0_48_imag  = x6_imag;  // x6 -> br48
wire signed [16:0] s0_49_real  = x70_real;   wire signed [16:0] s0_49_imag  = x70_imag;  // x70 -> br49
wire signed [16:0] s0_50_real  = x38_real;   wire signed [16:0] s0_50_imag  = x38_imag;  // x38 -> br50
wire signed [16:0] s0_51_real  = x102_real;   wire signed [16:0] s0_51_imag  = x102_imag;  // x102 -> br51
wire signed [16:0] s0_52_real  = x22_real;   wire signed [16:0] s0_52_imag  = x22_imag;  // x22 -> br52
wire signed [16:0] s0_53_real  = x86_real;   wire signed [16:0] s0_53_imag  = x86_imag;  // x86 -> br53
wire signed [16:0] s0_54_real  = x54_real;   wire signed [16:0] s0_54_imag  = x54_imag;  // x54 -> br54
wire signed [16:0] s0_55_real  = x118_real;   wire signed [16:0] s0_55_imag  = x118_imag;  // x118 -> br55
wire signed [16:0] s0_56_real  = x14_real;   wire signed [16:0] s0_56_imag  = x14_imag;  // x14 -> br56
wire signed [16:0] s0_57_real  = x78_real;   wire signed [16:0] s0_57_imag  = x78_imag;  // x78 -> br57
wire signed [16:0] s0_58_real  = x46_real;   wire signed [16:0] s0_58_imag  = x46_imag;  // x46 -> br58
wire signed [16:0] s0_59_real  = x110_real;   wire signed [16:0] s0_59_imag  = x110_imag;  // x110 -> br59
wire signed [16:0] s0_60_real  = x30_real;   wire signed [16:0] s0_60_imag  = x30_imag;  // x30 -> br60
wire signed [16:0] s0_61_real  = x94_real;   wire signed [16:0] s0_61_imag  = x94_imag;  // x94 -> br61
wire signed [16:0] s0_62_real  = x62_real;   wire signed [16:0] s0_62_imag  = x62_imag;  // x62 -> br62
wire signed [16:0] s0_63_real  = x126_real;   wire signed [16:0] s0_63_imag  = x126_imag;  // x126 -> br63
wire signed [16:0] s0_64_real  = x1_real;   wire signed [16:0] s0_64_imag  = x1_imag;  // x1 -> br64
wire signed [16:0] s0_65_real  = x65_real;   wire signed [16:0] s0_65_imag  = x65_imag;  // x65 -> br65
wire signed [16:0] s0_66_real  = x33_real;   wire signed [16:0] s0_66_imag  = x33_imag;  // x33 -> br66
wire signed [16:0] s0_67_real  = x97_real;   wire signed [16:0] s0_67_imag  = x97_imag;  // x97 -> br67
wire signed [16:0] s0_68_real  = x17_real;   wire signed [16:0] s0_68_imag  = x17_imag;  // x17 -> br68
wire signed [16:0] s0_69_real  = x81_real;   wire signed [16:0] s0_69_imag  = x81_imag;  // x81 -> br69
wire signed [16:0] s0_70_real  = x49_real;   wire signed [16:0] s0_70_imag  = x49_imag;  // x49 -> br70
wire signed [16:0] s0_71_real  = x113_real;   wire signed [16:0] s0_71_imag  = x113_imag;  // x113 -> br71
wire signed [16:0] s0_72_real  = x9_real;   wire signed [16:0] s0_72_imag  = x9_imag;  // x9 -> br72
wire signed [16:0] s0_73_real  = x73_real;   wire signed [16:0] s0_73_imag  = x73_imag;  // x73 -> br73
wire signed [16:0] s0_74_real  = x41_real;   wire signed [16:0] s0_74_imag  = x41_imag;  // x41 -> br74
wire signed [16:0] s0_75_real  = x105_real;   wire signed [16:0] s0_75_imag  = x105_imag;  // x105 -> br75
wire signed [16:0] s0_76_real  = x25_real;   wire signed [16:0] s0_76_imag  = x25_imag;  // x25 -> br76
wire signed [16:0] s0_77_real  = x89_real;   wire signed [16:0] s0_77_imag  = x89_imag;  // x89 -> br77
wire signed [16:0] s0_78_real  = x57_real;   wire signed [16:0] s0_78_imag  = x57_imag;  // x57 -> br78
wire signed [16:0] s0_79_real  = x121_real;   wire signed [16:0] s0_79_imag  = x121_imag;  // x121 -> br79
wire signed [16:0] s0_80_real  = x5_real;   wire signed [16:0] s0_80_imag  = x5_imag;  // x5 -> br80
wire signed [16:0] s0_81_real  = x69_real;   wire signed [16:0] s0_81_imag  = x69_imag;  // x69 -> br81
wire signed [16:0] s0_82_real  = x37_real;   wire signed [16:0] s0_82_imag  = x37_imag;  // x37 -> br82
wire signed [16:0] s0_83_real  = x101_real;   wire signed [16:0] s0_83_imag  = x101_imag;  // x101 -> br83
wire signed [16:0] s0_84_real  = x21_real;   wire signed [16:0] s0_84_imag  = x21_imag;  // x21 -> br84
wire signed [16:0] s0_85_real  = x85_real;   wire signed [16:0] s0_85_imag  = x85_imag;  // x85 -> br85
wire signed [16:0] s0_86_real  = x53_real;   wire signed [16:0] s0_86_imag  = x53_imag;  // x53 -> br86
wire signed [16:0] s0_87_real  = x117_real;   wire signed [16:0] s0_87_imag  = x117_imag;  // x117 -> br87
wire signed [16:0] s0_88_real  = x13_real;   wire signed [16:0] s0_88_imag  = x13_imag;  // x13 -> br88
wire signed [16:0] s0_89_real  = x77_real;   wire signed [16:0] s0_89_imag  = x77_imag;  // x77 -> br89
wire signed [16:0] s0_90_real  = x45_real;   wire signed [16:0] s0_90_imag  = x45_imag;  // x45 -> br90
wire signed [16:0] s0_91_real  = x109_real;   wire signed [16:0] s0_91_imag  = x109_imag;  // x109 -> br91
wire signed [16:0] s0_92_real  = x29_real;   wire signed [16:0] s0_92_imag  = x29_imag;  // x29 -> br92
wire signed [16:0] s0_93_real  = x93_real;   wire signed [16:0] s0_93_imag  = x93_imag;  // x93 -> br93
wire signed [16:0] s0_94_real  = x61_real;   wire signed [16:0] s0_94_imag  = x61_imag;  // x61 -> br94
wire signed [16:0] s0_95_real  = x125_real;   wire signed [16:0] s0_95_imag  = x125_imag;  // x125 -> br95
wire signed [16:0] s0_96_real  = x3_real;   wire signed [16:0] s0_96_imag  = x3_imag;  // x3 -> br96
wire signed [16:0] s0_97_real  = x67_real;   wire signed [16:0] s0_97_imag  = x67_imag;  // x67 -> br97
wire signed [16:0] s0_98_real  = x35_real;   wire signed [16:0] s0_98_imag  = x35_imag;  // x35 -> br98
wire signed [16:0] s0_99_real  = x99_real;   wire signed [16:0] s0_99_imag  = x99_imag;  // x99 -> br99
wire signed [16:0] s0_100_real  = x19_real;   wire signed [16:0] s0_100_imag  = x19_imag;  // x19 -> br100
wire signed [16:0] s0_101_real  = x83_real;   wire signed [16:0] s0_101_imag  = x83_imag;  // x83 -> br101
wire signed [16:0] s0_102_real  = x51_real;   wire signed [16:0] s0_102_imag  = x51_imag;  // x51 -> br102
wire signed [16:0] s0_103_real  = x115_real;   wire signed [16:0] s0_103_imag  = x115_imag;  // x115 -> br103
wire signed [16:0] s0_104_real  = x11_real;   wire signed [16:0] s0_104_imag  = x11_imag;  // x11 -> br104
wire signed [16:0] s0_105_real  = x75_real;   wire signed [16:0] s0_105_imag  = x75_imag;  // x75 -> br105
wire signed [16:0] s0_106_real  = x43_real;   wire signed [16:0] s0_106_imag  = x43_imag;  // x43 -> br106
wire signed [16:0] s0_107_real  = x107_real;   wire signed [16:0] s0_107_imag  = x107_imag;  // x107 -> br107
wire signed [16:0] s0_108_real  = x27_real;   wire signed [16:0] s0_108_imag  = x27_imag;  // x27 -> br108
wire signed [16:0] s0_109_real  = x91_real;   wire signed [16:0] s0_109_imag  = x91_imag;  // x91 -> br109
wire signed [16:0] s0_110_real  = x59_real;   wire signed [16:0] s0_110_imag  = x59_imag;  // x59 -> br110
wire signed [16:0] s0_111_real  = x123_real;   wire signed [16:0] s0_111_imag  = x123_imag;  // x123 -> br111
wire signed [16:0] s0_112_real  = x7_real;   wire signed [16:0] s0_112_imag  = x7_imag;  // x7 -> br112
wire signed [16:0] s0_113_real  = x71_real;   wire signed [16:0] s0_113_imag  = x71_imag;  // x71 -> br113
wire signed [16:0] s0_114_real  = x39_real;   wire signed [16:0] s0_114_imag  = x39_imag;  // x39 -> br114
wire signed [16:0] s0_115_real  = x103_real;   wire signed [16:0] s0_115_imag  = x103_imag;  // x103 -> br115
wire signed [16:0] s0_116_real  = x23_real;   wire signed [16:0] s0_116_imag  = x23_imag;  // x23 -> br116
wire signed [16:0] s0_117_real  = x87_real;   wire signed [16:0] s0_117_imag  = x87_imag;  // x87 -> br117
wire signed [16:0] s0_118_real  = x55_real;   wire signed [16:0] s0_118_imag  = x55_imag;  // x55 -> br118
wire signed [16:0] s0_119_real  = x119_real;   wire signed [16:0] s0_119_imag  = x119_imag;  // x119 -> br119
wire signed [16:0] s0_120_real  = x15_real;   wire signed [16:0] s0_120_imag  = x15_imag;  // x15 -> br120
wire signed [16:0] s0_121_real  = x79_real;   wire signed [16:0] s0_121_imag  = x79_imag;  // x79 -> br121
wire signed [16:0] s0_122_real  = x47_real;   wire signed [16:0] s0_122_imag  = x47_imag;  // x47 -> br122
wire signed [16:0] s0_123_real  = x111_real;   wire signed [16:0] s0_123_imag  = x111_imag;  // x111 -> br123
wire signed [16:0] s0_124_real  = x31_real;   wire signed [16:0] s0_124_imag  = x31_imag;  // x31 -> br124
wire signed [16:0] s0_125_real  = x95_real;   wire signed [16:0] s0_125_imag  = x95_imag;  // x95 -> br125
wire signed [16:0] s0_126_real  = x63_real;   wire signed [16:0] s0_126_imag  = x63_imag;  // x63 -> br126
wire signed [16:0] s0_127_real  = x127_real;   wire signed [16:0] s0_127_imag  = x127_imag;  // x127 -> br127

// ============================================================
// Stage 1: 64 butterflies, 17-bit input -> 18-bit output
// ============================================================
wire signed [17:0] s1_0_real,  s1_0_imag,  s1_1_real,  s1_1_imag,  s1_2_real,  s1_2_imag,  s1_3_real,  s1_3_imag,  
                   s1_4_real,  s1_4_imag,  s1_5_real,  s1_5_imag,  s1_6_real,  s1_6_imag,  s1_7_real,  s1_7_imag,  
                   s1_8_real,  s1_8_imag,  s1_9_real,  s1_9_imag,  s1_10_real,  s1_10_imag,  s1_11_real,  s1_11_imag,  
                   s1_12_real,  s1_12_imag,  s1_13_real,  s1_13_imag,  s1_14_real,  s1_14_imag,  s1_15_real,  s1_15_imag,  
                   s1_16_real,  s1_16_imag,  s1_17_real,  s1_17_imag,  s1_18_real,  s1_18_imag,  s1_19_real,  s1_19_imag,  
                   s1_20_real,  s1_20_imag,  s1_21_real,  s1_21_imag,  s1_22_real,  s1_22_imag,  s1_23_real,  s1_23_imag,  
                   s1_24_real,  s1_24_imag,  s1_25_real,  s1_25_imag,  s1_26_real,  s1_26_imag,  s1_27_real,  s1_27_imag,  
                   s1_28_real,  s1_28_imag,  s1_29_real,  s1_29_imag,  s1_30_real,  s1_30_imag,  s1_31_real,  s1_31_imag,  
                   s1_32_real,  s1_32_imag,  s1_33_real,  s1_33_imag,  s1_34_real,  s1_34_imag,  s1_35_real,  s1_35_imag,  
                   s1_36_real,  s1_36_imag,  s1_37_real,  s1_37_imag,  s1_38_real,  s1_38_imag,  s1_39_real,  s1_39_imag,  
                   s1_40_real,  s1_40_imag,  s1_41_real,  s1_41_imag,  s1_42_real,  s1_42_imag,  s1_43_real,  s1_43_imag,  
                   s1_44_real,  s1_44_imag,  s1_45_real,  s1_45_imag,  s1_46_real,  s1_46_imag,  s1_47_real,  s1_47_imag,  
                   s1_48_real,  s1_48_imag,  s1_49_real,  s1_49_imag,  s1_50_real,  s1_50_imag,  s1_51_real,  s1_51_imag,  
                   s1_52_real,  s1_52_imag,  s1_53_real,  s1_53_imag,  s1_54_real,  s1_54_imag,  s1_55_real,  s1_55_imag,  
                   s1_56_real,  s1_56_imag,  s1_57_real,  s1_57_imag,  s1_58_real,  s1_58_imag,  s1_59_real,  s1_59_imag,  
                   s1_60_real,  s1_60_imag,  s1_61_real,  s1_61_imag,  s1_62_real,  s1_62_imag,  s1_63_real,  s1_63_imag,  
                   s1_64_real,  s1_64_imag,  s1_65_real,  s1_65_imag,  s1_66_real,  s1_66_imag,  s1_67_real,  s1_67_imag,  
                   s1_68_real,  s1_68_imag,  s1_69_real,  s1_69_imag,  s1_70_real,  s1_70_imag,  s1_71_real,  s1_71_imag,  
                   s1_72_real,  s1_72_imag,  s1_73_real,  s1_73_imag,  s1_74_real,  s1_74_imag,  s1_75_real,  s1_75_imag,  
                   s1_76_real,  s1_76_imag,  s1_77_real,  s1_77_imag,  s1_78_real,  s1_78_imag,  s1_79_real,  s1_79_imag,  
                   s1_80_real,  s1_80_imag,  s1_81_real,  s1_81_imag,  s1_82_real,  s1_82_imag,  s1_83_real,  s1_83_imag,  
                   s1_84_real,  s1_84_imag,  s1_85_real,  s1_85_imag,  s1_86_real,  s1_86_imag,  s1_87_real,  s1_87_imag,  
                   s1_88_real,  s1_88_imag,  s1_89_real,  s1_89_imag,  s1_90_real,  s1_90_imag,  s1_91_real,  s1_91_imag,  
                   s1_92_real,  s1_92_imag,  s1_93_real,  s1_93_imag,  s1_94_real,  s1_94_imag,  s1_95_real,  s1_95_imag,  
                   s1_96_real,  s1_96_imag,  s1_97_real,  s1_97_imag,  s1_98_real,  s1_98_imag,  s1_99_real,  s1_99_imag,  
                   s1_100_real,  s1_100_imag,  s1_101_real,  s1_101_imag,  s1_102_real,  s1_102_imag,  s1_103_real,  s1_103_imag,  
                   s1_104_real,  s1_104_imag,  s1_105_real,  s1_105_imag,  s1_106_real,  s1_106_imag,  s1_107_real,  s1_107_imag,  
                   s1_108_real,  s1_108_imag,  s1_109_real,  s1_109_imag,  s1_110_real,  s1_110_imag,  s1_111_real,  s1_111_imag,  
                   s1_112_real,  s1_112_imag,  s1_113_real,  s1_113_imag,  s1_114_real,  s1_114_imag,  s1_115_real,  s1_115_imag,  
                   s1_116_real,  s1_116_imag,  s1_117_real,  s1_117_imag,  s1_118_real,  s1_118_imag,  s1_119_real,  s1_119_imag,  
                   s1_120_real,  s1_120_imag,  s1_121_real,  s1_121_imag,  s1_122_real,  s1_122_imag,  s1_123_real,  s1_123_imag,  
                   s1_124_real,  s1_124_imag,  s1_125_real,  s1_125_imag,  s1_126_real,  s1_126_imag,  s1_127_real,  s1_127_imag;

butterfly #(.IWIDTH(17)) bf_s1_0 (.x_real(s0_0_real), .x_imag(s0_0_imag), .y_real(s0_1_real), .y_imag(s0_1_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_0_real), .p_imag(s1_0_imag), .q_real(s1_1_real), .q_imag(s1_1_imag));
butterfly #(.IWIDTH(17)) bf_s1_1 (.x_real(s0_2_real), .x_imag(s0_2_imag), .y_real(s0_3_real), .y_imag(s0_3_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_2_real), .p_imag(s1_2_imag), .q_real(s1_3_real), .q_imag(s1_3_imag));
butterfly #(.IWIDTH(17)) bf_s1_2 (.x_real(s0_4_real), .x_imag(s0_4_imag), .y_real(s0_5_real), .y_imag(s0_5_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_4_real), .p_imag(s1_4_imag), .q_real(s1_5_real), .q_imag(s1_5_imag));
butterfly #(.IWIDTH(17)) bf_s1_3 (.x_real(s0_6_real), .x_imag(s0_6_imag), .y_real(s0_7_real), .y_imag(s0_7_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_6_real), .p_imag(s1_6_imag), .q_real(s1_7_real), .q_imag(s1_7_imag));
butterfly #(.IWIDTH(17)) bf_s1_4 (.x_real(s0_8_real), .x_imag(s0_8_imag), .y_real(s0_9_real), .y_imag(s0_9_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_8_real), .p_imag(s1_8_imag), .q_real(s1_9_real), .q_imag(s1_9_imag));
butterfly #(.IWIDTH(17)) bf_s1_5 (.x_real(s0_10_real), .x_imag(s0_10_imag), .y_real(s0_11_real), .y_imag(s0_11_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_10_real), .p_imag(s1_10_imag), .q_real(s1_11_real), .q_imag(s1_11_imag));
butterfly #(.IWIDTH(17)) bf_s1_6 (.x_real(s0_12_real), .x_imag(s0_12_imag), .y_real(s0_13_real), .y_imag(s0_13_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_12_real), .p_imag(s1_12_imag), .q_real(s1_13_real), .q_imag(s1_13_imag));
butterfly #(.IWIDTH(17)) bf_s1_7 (.x_real(s0_14_real), .x_imag(s0_14_imag), .y_real(s0_15_real), .y_imag(s0_15_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_14_real), .p_imag(s1_14_imag), .q_real(s1_15_real), .q_imag(s1_15_imag));
butterfly #(.IWIDTH(17)) bf_s1_8 (.x_real(s0_16_real), .x_imag(s0_16_imag), .y_real(s0_17_real), .y_imag(s0_17_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_16_real), .p_imag(s1_16_imag), .q_real(s1_17_real), .q_imag(s1_17_imag));
butterfly #(.IWIDTH(17)) bf_s1_9 (.x_real(s0_18_real), .x_imag(s0_18_imag), .y_real(s0_19_real), .y_imag(s0_19_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_18_real), .p_imag(s1_18_imag), .q_real(s1_19_real), .q_imag(s1_19_imag));
butterfly #(.IWIDTH(17)) bf_s1_10 (.x_real(s0_20_real), .x_imag(s0_20_imag), .y_real(s0_21_real), .y_imag(s0_21_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_20_real), .p_imag(s1_20_imag), .q_real(s1_21_real), .q_imag(s1_21_imag));
butterfly #(.IWIDTH(17)) bf_s1_11 (.x_real(s0_22_real), .x_imag(s0_22_imag), .y_real(s0_23_real), .y_imag(s0_23_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_22_real), .p_imag(s1_22_imag), .q_real(s1_23_real), .q_imag(s1_23_imag));
butterfly #(.IWIDTH(17)) bf_s1_12 (.x_real(s0_24_real), .x_imag(s0_24_imag), .y_real(s0_25_real), .y_imag(s0_25_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_24_real), .p_imag(s1_24_imag), .q_real(s1_25_real), .q_imag(s1_25_imag));
butterfly #(.IWIDTH(17)) bf_s1_13 (.x_real(s0_26_real), .x_imag(s0_26_imag), .y_real(s0_27_real), .y_imag(s0_27_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_26_real), .p_imag(s1_26_imag), .q_real(s1_27_real), .q_imag(s1_27_imag));
butterfly #(.IWIDTH(17)) bf_s1_14 (.x_real(s0_28_real), .x_imag(s0_28_imag), .y_real(s0_29_real), .y_imag(s0_29_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_28_real), .p_imag(s1_28_imag), .q_real(s1_29_real), .q_imag(s1_29_imag));
butterfly #(.IWIDTH(17)) bf_s1_15 (.x_real(s0_30_real), .x_imag(s0_30_imag), .y_real(s0_31_real), .y_imag(s0_31_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_30_real), .p_imag(s1_30_imag), .q_real(s1_31_real), .q_imag(s1_31_imag));
butterfly #(.IWIDTH(17)) bf_s1_16 (.x_real(s0_32_real), .x_imag(s0_32_imag), .y_real(s0_33_real), .y_imag(s0_33_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_32_real), .p_imag(s1_32_imag), .q_real(s1_33_real), .q_imag(s1_33_imag));
butterfly #(.IWIDTH(17)) bf_s1_17 (.x_real(s0_34_real), .x_imag(s0_34_imag), .y_real(s0_35_real), .y_imag(s0_35_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_34_real), .p_imag(s1_34_imag), .q_real(s1_35_real), .q_imag(s1_35_imag));
butterfly #(.IWIDTH(17)) bf_s1_18 (.x_real(s0_36_real), .x_imag(s0_36_imag), .y_real(s0_37_real), .y_imag(s0_37_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_36_real), .p_imag(s1_36_imag), .q_real(s1_37_real), .q_imag(s1_37_imag));
butterfly #(.IWIDTH(17)) bf_s1_19 (.x_real(s0_38_real), .x_imag(s0_38_imag), .y_real(s0_39_real), .y_imag(s0_39_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_38_real), .p_imag(s1_38_imag), .q_real(s1_39_real), .q_imag(s1_39_imag));
butterfly #(.IWIDTH(17)) bf_s1_20 (.x_real(s0_40_real), .x_imag(s0_40_imag), .y_real(s0_41_real), .y_imag(s0_41_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_40_real), .p_imag(s1_40_imag), .q_real(s1_41_real), .q_imag(s1_41_imag));
butterfly #(.IWIDTH(17)) bf_s1_21 (.x_real(s0_42_real), .x_imag(s0_42_imag), .y_real(s0_43_real), .y_imag(s0_43_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_42_real), .p_imag(s1_42_imag), .q_real(s1_43_real), .q_imag(s1_43_imag));
butterfly #(.IWIDTH(17)) bf_s1_22 (.x_real(s0_44_real), .x_imag(s0_44_imag), .y_real(s0_45_real), .y_imag(s0_45_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_44_real), .p_imag(s1_44_imag), .q_real(s1_45_real), .q_imag(s1_45_imag));
butterfly #(.IWIDTH(17)) bf_s1_23 (.x_real(s0_46_real), .x_imag(s0_46_imag), .y_real(s0_47_real), .y_imag(s0_47_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_46_real), .p_imag(s1_46_imag), .q_real(s1_47_real), .q_imag(s1_47_imag));
butterfly #(.IWIDTH(17)) bf_s1_24 (.x_real(s0_48_real), .x_imag(s0_48_imag), .y_real(s0_49_real), .y_imag(s0_49_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_48_real), .p_imag(s1_48_imag), .q_real(s1_49_real), .q_imag(s1_49_imag));
butterfly #(.IWIDTH(17)) bf_s1_25 (.x_real(s0_50_real), .x_imag(s0_50_imag), .y_real(s0_51_real), .y_imag(s0_51_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_50_real), .p_imag(s1_50_imag), .q_real(s1_51_real), .q_imag(s1_51_imag));
butterfly #(.IWIDTH(17)) bf_s1_26 (.x_real(s0_52_real), .x_imag(s0_52_imag), .y_real(s0_53_real), .y_imag(s0_53_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_52_real), .p_imag(s1_52_imag), .q_real(s1_53_real), .q_imag(s1_53_imag));
butterfly #(.IWIDTH(17)) bf_s1_27 (.x_real(s0_54_real), .x_imag(s0_54_imag), .y_real(s0_55_real), .y_imag(s0_55_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_54_real), .p_imag(s1_54_imag), .q_real(s1_55_real), .q_imag(s1_55_imag));
butterfly #(.IWIDTH(17)) bf_s1_28 (.x_real(s0_56_real), .x_imag(s0_56_imag), .y_real(s0_57_real), .y_imag(s0_57_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_56_real), .p_imag(s1_56_imag), .q_real(s1_57_real), .q_imag(s1_57_imag));
butterfly #(.IWIDTH(17)) bf_s1_29 (.x_real(s0_58_real), .x_imag(s0_58_imag), .y_real(s0_59_real), .y_imag(s0_59_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_58_real), .p_imag(s1_58_imag), .q_real(s1_59_real), .q_imag(s1_59_imag));
butterfly #(.IWIDTH(17)) bf_s1_30 (.x_real(s0_60_real), .x_imag(s0_60_imag), .y_real(s0_61_real), .y_imag(s0_61_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_60_real), .p_imag(s1_60_imag), .q_real(s1_61_real), .q_imag(s1_61_imag));
butterfly #(.IWIDTH(17)) bf_s1_31 (.x_real(s0_62_real), .x_imag(s0_62_imag), .y_real(s0_63_real), .y_imag(s0_63_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_62_real), .p_imag(s1_62_imag), .q_real(s1_63_real), .q_imag(s1_63_imag));
butterfly #(.IWIDTH(17)) bf_s1_32 (.x_real(s0_64_real), .x_imag(s0_64_imag), .y_real(s0_65_real), .y_imag(s0_65_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_64_real), .p_imag(s1_64_imag), .q_real(s1_65_real), .q_imag(s1_65_imag));
butterfly #(.IWIDTH(17)) bf_s1_33 (.x_real(s0_66_real), .x_imag(s0_66_imag), .y_real(s0_67_real), .y_imag(s0_67_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_66_real), .p_imag(s1_66_imag), .q_real(s1_67_real), .q_imag(s1_67_imag));
butterfly #(.IWIDTH(17)) bf_s1_34 (.x_real(s0_68_real), .x_imag(s0_68_imag), .y_real(s0_69_real), .y_imag(s0_69_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_68_real), .p_imag(s1_68_imag), .q_real(s1_69_real), .q_imag(s1_69_imag));
butterfly #(.IWIDTH(17)) bf_s1_35 (.x_real(s0_70_real), .x_imag(s0_70_imag), .y_real(s0_71_real), .y_imag(s0_71_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_70_real), .p_imag(s1_70_imag), .q_real(s1_71_real), .q_imag(s1_71_imag));
butterfly #(.IWIDTH(17)) bf_s1_36 (.x_real(s0_72_real), .x_imag(s0_72_imag), .y_real(s0_73_real), .y_imag(s0_73_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_72_real), .p_imag(s1_72_imag), .q_real(s1_73_real), .q_imag(s1_73_imag));
butterfly #(.IWIDTH(17)) bf_s1_37 (.x_real(s0_74_real), .x_imag(s0_74_imag), .y_real(s0_75_real), .y_imag(s0_75_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_74_real), .p_imag(s1_74_imag), .q_real(s1_75_real), .q_imag(s1_75_imag));
butterfly #(.IWIDTH(17)) bf_s1_38 (.x_real(s0_76_real), .x_imag(s0_76_imag), .y_real(s0_77_real), .y_imag(s0_77_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_76_real), .p_imag(s1_76_imag), .q_real(s1_77_real), .q_imag(s1_77_imag));
butterfly #(.IWIDTH(17)) bf_s1_39 (.x_real(s0_78_real), .x_imag(s0_78_imag), .y_real(s0_79_real), .y_imag(s0_79_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_78_real), .p_imag(s1_78_imag), .q_real(s1_79_real), .q_imag(s1_79_imag));
butterfly #(.IWIDTH(17)) bf_s1_40 (.x_real(s0_80_real), .x_imag(s0_80_imag), .y_real(s0_81_real), .y_imag(s0_81_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_80_real), .p_imag(s1_80_imag), .q_real(s1_81_real), .q_imag(s1_81_imag));
butterfly #(.IWIDTH(17)) bf_s1_41 (.x_real(s0_82_real), .x_imag(s0_82_imag), .y_real(s0_83_real), .y_imag(s0_83_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_82_real), .p_imag(s1_82_imag), .q_real(s1_83_real), .q_imag(s1_83_imag));
butterfly #(.IWIDTH(17)) bf_s1_42 (.x_real(s0_84_real), .x_imag(s0_84_imag), .y_real(s0_85_real), .y_imag(s0_85_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_84_real), .p_imag(s1_84_imag), .q_real(s1_85_real), .q_imag(s1_85_imag));
butterfly #(.IWIDTH(17)) bf_s1_43 (.x_real(s0_86_real), .x_imag(s0_86_imag), .y_real(s0_87_real), .y_imag(s0_87_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_86_real), .p_imag(s1_86_imag), .q_real(s1_87_real), .q_imag(s1_87_imag));
butterfly #(.IWIDTH(17)) bf_s1_44 (.x_real(s0_88_real), .x_imag(s0_88_imag), .y_real(s0_89_real), .y_imag(s0_89_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_88_real), .p_imag(s1_88_imag), .q_real(s1_89_real), .q_imag(s1_89_imag));
butterfly #(.IWIDTH(17)) bf_s1_45 (.x_real(s0_90_real), .x_imag(s0_90_imag), .y_real(s0_91_real), .y_imag(s0_91_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_90_real), .p_imag(s1_90_imag), .q_real(s1_91_real), .q_imag(s1_91_imag));
butterfly #(.IWIDTH(17)) bf_s1_46 (.x_real(s0_92_real), .x_imag(s0_92_imag), .y_real(s0_93_real), .y_imag(s0_93_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_92_real), .p_imag(s1_92_imag), .q_real(s1_93_real), .q_imag(s1_93_imag));
butterfly #(.IWIDTH(17)) bf_s1_47 (.x_real(s0_94_real), .x_imag(s0_94_imag), .y_real(s0_95_real), .y_imag(s0_95_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_94_real), .p_imag(s1_94_imag), .q_real(s1_95_real), .q_imag(s1_95_imag));
butterfly #(.IWIDTH(17)) bf_s1_48 (.x_real(s0_96_real), .x_imag(s0_96_imag), .y_real(s0_97_real), .y_imag(s0_97_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_96_real), .p_imag(s1_96_imag), .q_real(s1_97_real), .q_imag(s1_97_imag));
butterfly #(.IWIDTH(17)) bf_s1_49 (.x_real(s0_98_real), .x_imag(s0_98_imag), .y_real(s0_99_real), .y_imag(s0_99_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_98_real), .p_imag(s1_98_imag), .q_real(s1_99_real), .q_imag(s1_99_imag));
butterfly #(.IWIDTH(17)) bf_s1_50 (.x_real(s0_100_real), .x_imag(s0_100_imag), .y_real(s0_101_real), .y_imag(s0_101_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_100_real), .p_imag(s1_100_imag), .q_real(s1_101_real), .q_imag(s1_101_imag));
butterfly #(.IWIDTH(17)) bf_s1_51 (.x_real(s0_102_real), .x_imag(s0_102_imag), .y_real(s0_103_real), .y_imag(s0_103_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_102_real), .p_imag(s1_102_imag), .q_real(s1_103_real), .q_imag(s1_103_imag));
butterfly #(.IWIDTH(17)) bf_s1_52 (.x_real(s0_104_real), .x_imag(s0_104_imag), .y_real(s0_105_real), .y_imag(s0_105_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_104_real), .p_imag(s1_104_imag), .q_real(s1_105_real), .q_imag(s1_105_imag));
butterfly #(.IWIDTH(17)) bf_s1_53 (.x_real(s0_106_real), .x_imag(s0_106_imag), .y_real(s0_107_real), .y_imag(s0_107_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_106_real), .p_imag(s1_106_imag), .q_real(s1_107_real), .q_imag(s1_107_imag));
butterfly #(.IWIDTH(17)) bf_s1_54 (.x_real(s0_108_real), .x_imag(s0_108_imag), .y_real(s0_109_real), .y_imag(s0_109_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_108_real), .p_imag(s1_108_imag), .q_real(s1_109_real), .q_imag(s1_109_imag));
butterfly #(.IWIDTH(17)) bf_s1_55 (.x_real(s0_110_real), .x_imag(s0_110_imag), .y_real(s0_111_real), .y_imag(s0_111_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_110_real), .p_imag(s1_110_imag), .q_real(s1_111_real), .q_imag(s1_111_imag));
butterfly #(.IWIDTH(17)) bf_s1_56 (.x_real(s0_112_real), .x_imag(s0_112_imag), .y_real(s0_113_real), .y_imag(s0_113_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_112_real), .p_imag(s1_112_imag), .q_real(s1_113_real), .q_imag(s1_113_imag));
butterfly #(.IWIDTH(17)) bf_s1_57 (.x_real(s0_114_real), .x_imag(s0_114_imag), .y_real(s0_115_real), .y_imag(s0_115_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_114_real), .p_imag(s1_114_imag), .q_real(s1_115_real), .q_imag(s1_115_imag));
butterfly #(.IWIDTH(17)) bf_s1_58 (.x_real(s0_116_real), .x_imag(s0_116_imag), .y_real(s0_117_real), .y_imag(s0_117_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_116_real), .p_imag(s1_116_imag), .q_real(s1_117_real), .q_imag(s1_117_imag));
butterfly #(.IWIDTH(17)) bf_s1_59 (.x_real(s0_118_real), .x_imag(s0_118_imag), .y_real(s0_119_real), .y_imag(s0_119_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_118_real), .p_imag(s1_118_imag), .q_real(s1_119_real), .q_imag(s1_119_imag));
butterfly #(.IWIDTH(17)) bf_s1_60 (.x_real(s0_120_real), .x_imag(s0_120_imag), .y_real(s0_121_real), .y_imag(s0_121_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_120_real), .p_imag(s1_120_imag), .q_real(s1_121_real), .q_imag(s1_121_imag));
butterfly #(.IWIDTH(17)) bf_s1_61 (.x_real(s0_122_real), .x_imag(s0_122_imag), .y_real(s0_123_real), .y_imag(s0_123_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_122_real), .p_imag(s1_122_imag), .q_real(s1_123_real), .q_imag(s1_123_imag));
butterfly #(.IWIDTH(17)) bf_s1_62 (.x_real(s0_124_real), .x_imag(s0_124_imag), .y_real(s0_125_real), .y_imag(s0_125_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_124_real), .p_imag(s1_124_imag), .q_real(s1_125_real), .q_imag(s1_125_imag));
butterfly #(.IWIDTH(17)) bf_s1_63 (.x_real(s0_126_real), .x_imag(s0_126_imag), .y_real(s0_127_real), .y_imag(s0_127_imag), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s1_126_real), .p_imag(s1_126_imag), .q_real(s1_127_real), .q_imag(s1_127_imag));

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
reg signed [17:0] s1_32_real_r, s1_32_imag_r;
reg signed [17:0] s1_33_real_r, s1_33_imag_r;
reg signed [17:0] s1_34_real_r, s1_34_imag_r;
reg signed [17:0] s1_35_real_r, s1_35_imag_r;
reg signed [17:0] s1_36_real_r, s1_36_imag_r;
reg signed [17:0] s1_37_real_r, s1_37_imag_r;
reg signed [17:0] s1_38_real_r, s1_38_imag_r;
reg signed [17:0] s1_39_real_r, s1_39_imag_r;
reg signed [17:0] s1_40_real_r, s1_40_imag_r;
reg signed [17:0] s1_41_real_r, s1_41_imag_r;
reg signed [17:0] s1_42_real_r, s1_42_imag_r;
reg signed [17:0] s1_43_real_r, s1_43_imag_r;
reg signed [17:0] s1_44_real_r, s1_44_imag_r;
reg signed [17:0] s1_45_real_r, s1_45_imag_r;
reg signed [17:0] s1_46_real_r, s1_46_imag_r;
reg signed [17:0] s1_47_real_r, s1_47_imag_r;
reg signed [17:0] s1_48_real_r, s1_48_imag_r;
reg signed [17:0] s1_49_real_r, s1_49_imag_r;
reg signed [17:0] s1_50_real_r, s1_50_imag_r;
reg signed [17:0] s1_51_real_r, s1_51_imag_r;
reg signed [17:0] s1_52_real_r, s1_52_imag_r;
reg signed [17:0] s1_53_real_r, s1_53_imag_r;
reg signed [17:0] s1_54_real_r, s1_54_imag_r;
reg signed [17:0] s1_55_real_r, s1_55_imag_r;
reg signed [17:0] s1_56_real_r, s1_56_imag_r;
reg signed [17:0] s1_57_real_r, s1_57_imag_r;
reg signed [17:0] s1_58_real_r, s1_58_imag_r;
reg signed [17:0] s1_59_real_r, s1_59_imag_r;
reg signed [17:0] s1_60_real_r, s1_60_imag_r;
reg signed [17:0] s1_61_real_r, s1_61_imag_r;
reg signed [17:0] s1_62_real_r, s1_62_imag_r;
reg signed [17:0] s1_63_real_r, s1_63_imag_r;
reg signed [17:0] s1_64_real_r, s1_64_imag_r;
reg signed [17:0] s1_65_real_r, s1_65_imag_r;
reg signed [17:0] s1_66_real_r, s1_66_imag_r;
reg signed [17:0] s1_67_real_r, s1_67_imag_r;
reg signed [17:0] s1_68_real_r, s1_68_imag_r;
reg signed [17:0] s1_69_real_r, s1_69_imag_r;
reg signed [17:0] s1_70_real_r, s1_70_imag_r;
reg signed [17:0] s1_71_real_r, s1_71_imag_r;
reg signed [17:0] s1_72_real_r, s1_72_imag_r;
reg signed [17:0] s1_73_real_r, s1_73_imag_r;
reg signed [17:0] s1_74_real_r, s1_74_imag_r;
reg signed [17:0] s1_75_real_r, s1_75_imag_r;
reg signed [17:0] s1_76_real_r, s1_76_imag_r;
reg signed [17:0] s1_77_real_r, s1_77_imag_r;
reg signed [17:0] s1_78_real_r, s1_78_imag_r;
reg signed [17:0] s1_79_real_r, s1_79_imag_r;
reg signed [17:0] s1_80_real_r, s1_80_imag_r;
reg signed [17:0] s1_81_real_r, s1_81_imag_r;
reg signed [17:0] s1_82_real_r, s1_82_imag_r;
reg signed [17:0] s1_83_real_r, s1_83_imag_r;
reg signed [17:0] s1_84_real_r, s1_84_imag_r;
reg signed [17:0] s1_85_real_r, s1_85_imag_r;
reg signed [17:0] s1_86_real_r, s1_86_imag_r;
reg signed [17:0] s1_87_real_r, s1_87_imag_r;
reg signed [17:0] s1_88_real_r, s1_88_imag_r;
reg signed [17:0] s1_89_real_r, s1_89_imag_r;
reg signed [17:0] s1_90_real_r, s1_90_imag_r;
reg signed [17:0] s1_91_real_r, s1_91_imag_r;
reg signed [17:0] s1_92_real_r, s1_92_imag_r;
reg signed [17:0] s1_93_real_r, s1_93_imag_r;
reg signed [17:0] s1_94_real_r, s1_94_imag_r;
reg signed [17:0] s1_95_real_r, s1_95_imag_r;
reg signed [17:0] s1_96_real_r, s1_96_imag_r;
reg signed [17:0] s1_97_real_r, s1_97_imag_r;
reg signed [17:0] s1_98_real_r, s1_98_imag_r;
reg signed [17:0] s1_99_real_r, s1_99_imag_r;
reg signed [17:0] s1_100_real_r, s1_100_imag_r;
reg signed [17:0] s1_101_real_r, s1_101_imag_r;
reg signed [17:0] s1_102_real_r, s1_102_imag_r;
reg signed [17:0] s1_103_real_r, s1_103_imag_r;
reg signed [17:0] s1_104_real_r, s1_104_imag_r;
reg signed [17:0] s1_105_real_r, s1_105_imag_r;
reg signed [17:0] s1_106_real_r, s1_106_imag_r;
reg signed [17:0] s1_107_real_r, s1_107_imag_r;
reg signed [17:0] s1_108_real_r, s1_108_imag_r;
reg signed [17:0] s1_109_real_r, s1_109_imag_r;
reg signed [17:0] s1_110_real_r, s1_110_imag_r;
reg signed [17:0] s1_111_real_r, s1_111_imag_r;
reg signed [17:0] s1_112_real_r, s1_112_imag_r;
reg signed [17:0] s1_113_real_r, s1_113_imag_r;
reg signed [17:0] s1_114_real_r, s1_114_imag_r;
reg signed [17:0] s1_115_real_r, s1_115_imag_r;
reg signed [17:0] s1_116_real_r, s1_116_imag_r;
reg signed [17:0] s1_117_real_r, s1_117_imag_r;
reg signed [17:0] s1_118_real_r, s1_118_imag_r;
reg signed [17:0] s1_119_real_r, s1_119_imag_r;
reg signed [17:0] s1_120_real_r, s1_120_imag_r;
reg signed [17:0] s1_121_real_r, s1_121_imag_r;
reg signed [17:0] s1_122_real_r, s1_122_imag_r;
reg signed [17:0] s1_123_real_r, s1_123_imag_r;
reg signed [17:0] s1_124_real_r, s1_124_imag_r;
reg signed [17:0] s1_125_real_r, s1_125_imag_r;
reg signed [17:0] s1_126_real_r, s1_126_imag_r;
reg signed [17:0] s1_127_real_r, s1_127_imag_r;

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
        s1_32_real_r <= 18'd0;  s1_32_imag_r <= 18'd0;
        s1_33_real_r <= 18'd0;  s1_33_imag_r <= 18'd0;
        s1_34_real_r <= 18'd0;  s1_34_imag_r <= 18'd0;
        s1_35_real_r <= 18'd0;  s1_35_imag_r <= 18'd0;
        s1_36_real_r <= 18'd0;  s1_36_imag_r <= 18'd0;
        s1_37_real_r <= 18'd0;  s1_37_imag_r <= 18'd0;
        s1_38_real_r <= 18'd0;  s1_38_imag_r <= 18'd0;
        s1_39_real_r <= 18'd0;  s1_39_imag_r <= 18'd0;
        s1_40_real_r <= 18'd0;  s1_40_imag_r <= 18'd0;
        s1_41_real_r <= 18'd0;  s1_41_imag_r <= 18'd0;
        s1_42_real_r <= 18'd0;  s1_42_imag_r <= 18'd0;
        s1_43_real_r <= 18'd0;  s1_43_imag_r <= 18'd0;
        s1_44_real_r <= 18'd0;  s1_44_imag_r <= 18'd0;
        s1_45_real_r <= 18'd0;  s1_45_imag_r <= 18'd0;
        s1_46_real_r <= 18'd0;  s1_46_imag_r <= 18'd0;
        s1_47_real_r <= 18'd0;  s1_47_imag_r <= 18'd0;
        s1_48_real_r <= 18'd0;  s1_48_imag_r <= 18'd0;
        s1_49_real_r <= 18'd0;  s1_49_imag_r <= 18'd0;
        s1_50_real_r <= 18'd0;  s1_50_imag_r <= 18'd0;
        s1_51_real_r <= 18'd0;  s1_51_imag_r <= 18'd0;
        s1_52_real_r <= 18'd0;  s1_52_imag_r <= 18'd0;
        s1_53_real_r <= 18'd0;  s1_53_imag_r <= 18'd0;
        s1_54_real_r <= 18'd0;  s1_54_imag_r <= 18'd0;
        s1_55_real_r <= 18'd0;  s1_55_imag_r <= 18'd0;
        s1_56_real_r <= 18'd0;  s1_56_imag_r <= 18'd0;
        s1_57_real_r <= 18'd0;  s1_57_imag_r <= 18'd0;
        s1_58_real_r <= 18'd0;  s1_58_imag_r <= 18'd0;
        s1_59_real_r <= 18'd0;  s1_59_imag_r <= 18'd0;
        s1_60_real_r <= 18'd0;  s1_60_imag_r <= 18'd0;
        s1_61_real_r <= 18'd0;  s1_61_imag_r <= 18'd0;
        s1_62_real_r <= 18'd0;  s1_62_imag_r <= 18'd0;
        s1_63_real_r <= 18'd0;  s1_63_imag_r <= 18'd0;
        s1_64_real_r <= 18'd0;  s1_64_imag_r <= 18'd0;
        s1_65_real_r <= 18'd0;  s1_65_imag_r <= 18'd0;
        s1_66_real_r <= 18'd0;  s1_66_imag_r <= 18'd0;
        s1_67_real_r <= 18'd0;  s1_67_imag_r <= 18'd0;
        s1_68_real_r <= 18'd0;  s1_68_imag_r <= 18'd0;
        s1_69_real_r <= 18'd0;  s1_69_imag_r <= 18'd0;
        s1_70_real_r <= 18'd0;  s1_70_imag_r <= 18'd0;
        s1_71_real_r <= 18'd0;  s1_71_imag_r <= 18'd0;
        s1_72_real_r <= 18'd0;  s1_72_imag_r <= 18'd0;
        s1_73_real_r <= 18'd0;  s1_73_imag_r <= 18'd0;
        s1_74_real_r <= 18'd0;  s1_74_imag_r <= 18'd0;
        s1_75_real_r <= 18'd0;  s1_75_imag_r <= 18'd0;
        s1_76_real_r <= 18'd0;  s1_76_imag_r <= 18'd0;
        s1_77_real_r <= 18'd0;  s1_77_imag_r <= 18'd0;
        s1_78_real_r <= 18'd0;  s1_78_imag_r <= 18'd0;
        s1_79_real_r <= 18'd0;  s1_79_imag_r <= 18'd0;
        s1_80_real_r <= 18'd0;  s1_80_imag_r <= 18'd0;
        s1_81_real_r <= 18'd0;  s1_81_imag_r <= 18'd0;
        s1_82_real_r <= 18'd0;  s1_82_imag_r <= 18'd0;
        s1_83_real_r <= 18'd0;  s1_83_imag_r <= 18'd0;
        s1_84_real_r <= 18'd0;  s1_84_imag_r <= 18'd0;
        s1_85_real_r <= 18'd0;  s1_85_imag_r <= 18'd0;
        s1_86_real_r <= 18'd0;  s1_86_imag_r <= 18'd0;
        s1_87_real_r <= 18'd0;  s1_87_imag_r <= 18'd0;
        s1_88_real_r <= 18'd0;  s1_88_imag_r <= 18'd0;
        s1_89_real_r <= 18'd0;  s1_89_imag_r <= 18'd0;
        s1_90_real_r <= 18'd0;  s1_90_imag_r <= 18'd0;
        s1_91_real_r <= 18'd0;  s1_91_imag_r <= 18'd0;
        s1_92_real_r <= 18'd0;  s1_92_imag_r <= 18'd0;
        s1_93_real_r <= 18'd0;  s1_93_imag_r <= 18'd0;
        s1_94_real_r <= 18'd0;  s1_94_imag_r <= 18'd0;
        s1_95_real_r <= 18'd0;  s1_95_imag_r <= 18'd0;
        s1_96_real_r <= 18'd0;  s1_96_imag_r <= 18'd0;
        s1_97_real_r <= 18'd0;  s1_97_imag_r <= 18'd0;
        s1_98_real_r <= 18'd0;  s1_98_imag_r <= 18'd0;
        s1_99_real_r <= 18'd0;  s1_99_imag_r <= 18'd0;
        s1_100_real_r <= 18'd0;  s1_100_imag_r <= 18'd0;
        s1_101_real_r <= 18'd0;  s1_101_imag_r <= 18'd0;
        s1_102_real_r <= 18'd0;  s1_102_imag_r <= 18'd0;
        s1_103_real_r <= 18'd0;  s1_103_imag_r <= 18'd0;
        s1_104_real_r <= 18'd0;  s1_104_imag_r <= 18'd0;
        s1_105_real_r <= 18'd0;  s1_105_imag_r <= 18'd0;
        s1_106_real_r <= 18'd0;  s1_106_imag_r <= 18'd0;
        s1_107_real_r <= 18'd0;  s1_107_imag_r <= 18'd0;
        s1_108_real_r <= 18'd0;  s1_108_imag_r <= 18'd0;
        s1_109_real_r <= 18'd0;  s1_109_imag_r <= 18'd0;
        s1_110_real_r <= 18'd0;  s1_110_imag_r <= 18'd0;
        s1_111_real_r <= 18'd0;  s1_111_imag_r <= 18'd0;
        s1_112_real_r <= 18'd0;  s1_112_imag_r <= 18'd0;
        s1_113_real_r <= 18'd0;  s1_113_imag_r <= 18'd0;
        s1_114_real_r <= 18'd0;  s1_114_imag_r <= 18'd0;
        s1_115_real_r <= 18'd0;  s1_115_imag_r <= 18'd0;
        s1_116_real_r <= 18'd0;  s1_116_imag_r <= 18'd0;
        s1_117_real_r <= 18'd0;  s1_117_imag_r <= 18'd0;
        s1_118_real_r <= 18'd0;  s1_118_imag_r <= 18'd0;
        s1_119_real_r <= 18'd0;  s1_119_imag_r <= 18'd0;
        s1_120_real_r <= 18'd0;  s1_120_imag_r <= 18'd0;
        s1_121_real_r <= 18'd0;  s1_121_imag_r <= 18'd0;
        s1_122_real_r <= 18'd0;  s1_122_imag_r <= 18'd0;
        s1_123_real_r <= 18'd0;  s1_123_imag_r <= 18'd0;
        s1_124_real_r <= 18'd0;  s1_124_imag_r <= 18'd0;
        s1_125_real_r <= 18'd0;  s1_125_imag_r <= 18'd0;
        s1_126_real_r <= 18'd0;  s1_126_imag_r <= 18'd0;
        s1_127_real_r <= 18'd0;  s1_127_imag_r <= 18'd0;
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
        s1_32_real_r <= s1_32_real;  s1_32_imag_r <= s1_32_imag;
        s1_33_real_r <= s1_33_real;  s1_33_imag_r <= s1_33_imag;
        s1_34_real_r <= s1_34_real;  s1_34_imag_r <= s1_34_imag;
        s1_35_real_r <= s1_35_real;  s1_35_imag_r <= s1_35_imag;
        s1_36_real_r <= s1_36_real;  s1_36_imag_r <= s1_36_imag;
        s1_37_real_r <= s1_37_real;  s1_37_imag_r <= s1_37_imag;
        s1_38_real_r <= s1_38_real;  s1_38_imag_r <= s1_38_imag;
        s1_39_real_r <= s1_39_real;  s1_39_imag_r <= s1_39_imag;
        s1_40_real_r <= s1_40_real;  s1_40_imag_r <= s1_40_imag;
        s1_41_real_r <= s1_41_real;  s1_41_imag_r <= s1_41_imag;
        s1_42_real_r <= s1_42_real;  s1_42_imag_r <= s1_42_imag;
        s1_43_real_r <= s1_43_real;  s1_43_imag_r <= s1_43_imag;
        s1_44_real_r <= s1_44_real;  s1_44_imag_r <= s1_44_imag;
        s1_45_real_r <= s1_45_real;  s1_45_imag_r <= s1_45_imag;
        s1_46_real_r <= s1_46_real;  s1_46_imag_r <= s1_46_imag;
        s1_47_real_r <= s1_47_real;  s1_47_imag_r <= s1_47_imag;
        s1_48_real_r <= s1_48_real;  s1_48_imag_r <= s1_48_imag;
        s1_49_real_r <= s1_49_real;  s1_49_imag_r <= s1_49_imag;
        s1_50_real_r <= s1_50_real;  s1_50_imag_r <= s1_50_imag;
        s1_51_real_r <= s1_51_real;  s1_51_imag_r <= s1_51_imag;
        s1_52_real_r <= s1_52_real;  s1_52_imag_r <= s1_52_imag;
        s1_53_real_r <= s1_53_real;  s1_53_imag_r <= s1_53_imag;
        s1_54_real_r <= s1_54_real;  s1_54_imag_r <= s1_54_imag;
        s1_55_real_r <= s1_55_real;  s1_55_imag_r <= s1_55_imag;
        s1_56_real_r <= s1_56_real;  s1_56_imag_r <= s1_56_imag;
        s1_57_real_r <= s1_57_real;  s1_57_imag_r <= s1_57_imag;
        s1_58_real_r <= s1_58_real;  s1_58_imag_r <= s1_58_imag;
        s1_59_real_r <= s1_59_real;  s1_59_imag_r <= s1_59_imag;
        s1_60_real_r <= s1_60_real;  s1_60_imag_r <= s1_60_imag;
        s1_61_real_r <= s1_61_real;  s1_61_imag_r <= s1_61_imag;
        s1_62_real_r <= s1_62_real;  s1_62_imag_r <= s1_62_imag;
        s1_63_real_r <= s1_63_real;  s1_63_imag_r <= s1_63_imag;
        s1_64_real_r <= s1_64_real;  s1_64_imag_r <= s1_64_imag;
        s1_65_real_r <= s1_65_real;  s1_65_imag_r <= s1_65_imag;
        s1_66_real_r <= s1_66_real;  s1_66_imag_r <= s1_66_imag;
        s1_67_real_r <= s1_67_real;  s1_67_imag_r <= s1_67_imag;
        s1_68_real_r <= s1_68_real;  s1_68_imag_r <= s1_68_imag;
        s1_69_real_r <= s1_69_real;  s1_69_imag_r <= s1_69_imag;
        s1_70_real_r <= s1_70_real;  s1_70_imag_r <= s1_70_imag;
        s1_71_real_r <= s1_71_real;  s1_71_imag_r <= s1_71_imag;
        s1_72_real_r <= s1_72_real;  s1_72_imag_r <= s1_72_imag;
        s1_73_real_r <= s1_73_real;  s1_73_imag_r <= s1_73_imag;
        s1_74_real_r <= s1_74_real;  s1_74_imag_r <= s1_74_imag;
        s1_75_real_r <= s1_75_real;  s1_75_imag_r <= s1_75_imag;
        s1_76_real_r <= s1_76_real;  s1_76_imag_r <= s1_76_imag;
        s1_77_real_r <= s1_77_real;  s1_77_imag_r <= s1_77_imag;
        s1_78_real_r <= s1_78_real;  s1_78_imag_r <= s1_78_imag;
        s1_79_real_r <= s1_79_real;  s1_79_imag_r <= s1_79_imag;
        s1_80_real_r <= s1_80_real;  s1_80_imag_r <= s1_80_imag;
        s1_81_real_r <= s1_81_real;  s1_81_imag_r <= s1_81_imag;
        s1_82_real_r <= s1_82_real;  s1_82_imag_r <= s1_82_imag;
        s1_83_real_r <= s1_83_real;  s1_83_imag_r <= s1_83_imag;
        s1_84_real_r <= s1_84_real;  s1_84_imag_r <= s1_84_imag;
        s1_85_real_r <= s1_85_real;  s1_85_imag_r <= s1_85_imag;
        s1_86_real_r <= s1_86_real;  s1_86_imag_r <= s1_86_imag;
        s1_87_real_r <= s1_87_real;  s1_87_imag_r <= s1_87_imag;
        s1_88_real_r <= s1_88_real;  s1_88_imag_r <= s1_88_imag;
        s1_89_real_r <= s1_89_real;  s1_89_imag_r <= s1_89_imag;
        s1_90_real_r <= s1_90_real;  s1_90_imag_r <= s1_90_imag;
        s1_91_real_r <= s1_91_real;  s1_91_imag_r <= s1_91_imag;
        s1_92_real_r <= s1_92_real;  s1_92_imag_r <= s1_92_imag;
        s1_93_real_r <= s1_93_real;  s1_93_imag_r <= s1_93_imag;
        s1_94_real_r <= s1_94_real;  s1_94_imag_r <= s1_94_imag;
        s1_95_real_r <= s1_95_real;  s1_95_imag_r <= s1_95_imag;
        s1_96_real_r <= s1_96_real;  s1_96_imag_r <= s1_96_imag;
        s1_97_real_r <= s1_97_real;  s1_97_imag_r <= s1_97_imag;
        s1_98_real_r <= s1_98_real;  s1_98_imag_r <= s1_98_imag;
        s1_99_real_r <= s1_99_real;  s1_99_imag_r <= s1_99_imag;
        s1_100_real_r <= s1_100_real;  s1_100_imag_r <= s1_100_imag;
        s1_101_real_r <= s1_101_real;  s1_101_imag_r <= s1_101_imag;
        s1_102_real_r <= s1_102_real;  s1_102_imag_r <= s1_102_imag;
        s1_103_real_r <= s1_103_real;  s1_103_imag_r <= s1_103_imag;
        s1_104_real_r <= s1_104_real;  s1_104_imag_r <= s1_104_imag;
        s1_105_real_r <= s1_105_real;  s1_105_imag_r <= s1_105_imag;
        s1_106_real_r <= s1_106_real;  s1_106_imag_r <= s1_106_imag;
        s1_107_real_r <= s1_107_real;  s1_107_imag_r <= s1_107_imag;
        s1_108_real_r <= s1_108_real;  s1_108_imag_r <= s1_108_imag;
        s1_109_real_r <= s1_109_real;  s1_109_imag_r <= s1_109_imag;
        s1_110_real_r <= s1_110_real;  s1_110_imag_r <= s1_110_imag;
        s1_111_real_r <= s1_111_real;  s1_111_imag_r <= s1_111_imag;
        s1_112_real_r <= s1_112_real;  s1_112_imag_r <= s1_112_imag;
        s1_113_real_r <= s1_113_real;  s1_113_imag_r <= s1_113_imag;
        s1_114_real_r <= s1_114_real;  s1_114_imag_r <= s1_114_imag;
        s1_115_real_r <= s1_115_real;  s1_115_imag_r <= s1_115_imag;
        s1_116_real_r <= s1_116_real;  s1_116_imag_r <= s1_116_imag;
        s1_117_real_r <= s1_117_real;  s1_117_imag_r <= s1_117_imag;
        s1_118_real_r <= s1_118_real;  s1_118_imag_r <= s1_118_imag;
        s1_119_real_r <= s1_119_real;  s1_119_imag_r <= s1_119_imag;
        s1_120_real_r <= s1_120_real;  s1_120_imag_r <= s1_120_imag;
        s1_121_real_r <= s1_121_real;  s1_121_imag_r <= s1_121_imag;
        s1_122_real_r <= s1_122_real;  s1_122_imag_r <= s1_122_imag;
        s1_123_real_r <= s1_123_real;  s1_123_imag_r <= s1_123_imag;
        s1_124_real_r <= s1_124_real;  s1_124_imag_r <= s1_124_imag;
        s1_125_real_r <= s1_125_real;  s1_125_imag_r <= s1_125_imag;
        s1_126_real_r <= s1_126_real;  s1_126_imag_r <= s1_126_imag;
        s1_127_real_r <= s1_127_real;  s1_127_imag_r <= s1_127_imag;
    end
end

// ============================================================
// Stage 2: 64 butterflies, 18-bit input -> 19-bit output
// ============================================================
wire signed [18:0] s2_0_real,  s2_0_imag,  s2_1_real,  s2_1_imag,  s2_2_real,  s2_2_imag,  s2_3_real,  s2_3_imag,  
                   s2_4_real,  s2_4_imag,  s2_5_real,  s2_5_imag,  s2_6_real,  s2_6_imag,  s2_7_real,  s2_7_imag,  
                   s2_8_real,  s2_8_imag,  s2_9_real,  s2_9_imag,  s2_10_real,  s2_10_imag,  s2_11_real,  s2_11_imag,  
                   s2_12_real,  s2_12_imag,  s2_13_real,  s2_13_imag,  s2_14_real,  s2_14_imag,  s2_15_real,  s2_15_imag,  
                   s2_16_real,  s2_16_imag,  s2_17_real,  s2_17_imag,  s2_18_real,  s2_18_imag,  s2_19_real,  s2_19_imag,  
                   s2_20_real,  s2_20_imag,  s2_21_real,  s2_21_imag,  s2_22_real,  s2_22_imag,  s2_23_real,  s2_23_imag,  
                   s2_24_real,  s2_24_imag,  s2_25_real,  s2_25_imag,  s2_26_real,  s2_26_imag,  s2_27_real,  s2_27_imag,  
                   s2_28_real,  s2_28_imag,  s2_29_real,  s2_29_imag,  s2_30_real,  s2_30_imag,  s2_31_real,  s2_31_imag,  
                   s2_32_real,  s2_32_imag,  s2_33_real,  s2_33_imag,  s2_34_real,  s2_34_imag,  s2_35_real,  s2_35_imag,  
                   s2_36_real,  s2_36_imag,  s2_37_real,  s2_37_imag,  s2_38_real,  s2_38_imag,  s2_39_real,  s2_39_imag,  
                   s2_40_real,  s2_40_imag,  s2_41_real,  s2_41_imag,  s2_42_real,  s2_42_imag,  s2_43_real,  s2_43_imag,  
                   s2_44_real,  s2_44_imag,  s2_45_real,  s2_45_imag,  s2_46_real,  s2_46_imag,  s2_47_real,  s2_47_imag,  
                   s2_48_real,  s2_48_imag,  s2_49_real,  s2_49_imag,  s2_50_real,  s2_50_imag,  s2_51_real,  s2_51_imag,  
                   s2_52_real,  s2_52_imag,  s2_53_real,  s2_53_imag,  s2_54_real,  s2_54_imag,  s2_55_real,  s2_55_imag,  
                   s2_56_real,  s2_56_imag,  s2_57_real,  s2_57_imag,  s2_58_real,  s2_58_imag,  s2_59_real,  s2_59_imag,  
                   s2_60_real,  s2_60_imag,  s2_61_real,  s2_61_imag,  s2_62_real,  s2_62_imag,  s2_63_real,  s2_63_imag,  
                   s2_64_real,  s2_64_imag,  s2_65_real,  s2_65_imag,  s2_66_real,  s2_66_imag,  s2_67_real,  s2_67_imag,  
                   s2_68_real,  s2_68_imag,  s2_69_real,  s2_69_imag,  s2_70_real,  s2_70_imag,  s2_71_real,  s2_71_imag,  
                   s2_72_real,  s2_72_imag,  s2_73_real,  s2_73_imag,  s2_74_real,  s2_74_imag,  s2_75_real,  s2_75_imag,  
                   s2_76_real,  s2_76_imag,  s2_77_real,  s2_77_imag,  s2_78_real,  s2_78_imag,  s2_79_real,  s2_79_imag,  
                   s2_80_real,  s2_80_imag,  s2_81_real,  s2_81_imag,  s2_82_real,  s2_82_imag,  s2_83_real,  s2_83_imag,  
                   s2_84_real,  s2_84_imag,  s2_85_real,  s2_85_imag,  s2_86_real,  s2_86_imag,  s2_87_real,  s2_87_imag,  
                   s2_88_real,  s2_88_imag,  s2_89_real,  s2_89_imag,  s2_90_real,  s2_90_imag,  s2_91_real,  s2_91_imag,  
                   s2_92_real,  s2_92_imag,  s2_93_real,  s2_93_imag,  s2_94_real,  s2_94_imag,  s2_95_real,  s2_95_imag,  
                   s2_96_real,  s2_96_imag,  s2_97_real,  s2_97_imag,  s2_98_real,  s2_98_imag,  s2_99_real,  s2_99_imag,  
                   s2_100_real,  s2_100_imag,  s2_101_real,  s2_101_imag,  s2_102_real,  s2_102_imag,  s2_103_real,  s2_103_imag,  
                   s2_104_real,  s2_104_imag,  s2_105_real,  s2_105_imag,  s2_106_real,  s2_106_imag,  s2_107_real,  s2_107_imag,  
                   s2_108_real,  s2_108_imag,  s2_109_real,  s2_109_imag,  s2_110_real,  s2_110_imag,  s2_111_real,  s2_111_imag,  
                   s2_112_real,  s2_112_imag,  s2_113_real,  s2_113_imag,  s2_114_real,  s2_114_imag,  s2_115_real,  s2_115_imag,  
                   s2_116_real,  s2_116_imag,  s2_117_real,  s2_117_imag,  s2_118_real,  s2_118_imag,  s2_119_real,  s2_119_imag,  
                   s2_120_real,  s2_120_imag,  s2_121_real,  s2_121_imag,  s2_122_real,  s2_122_imag,  s2_123_real,  s2_123_imag,  
                   s2_124_real,  s2_124_imag,  s2_125_real,  s2_125_imag,  s2_126_real,  s2_126_imag,  s2_127_real,  s2_127_imag;

butterfly #(.IWIDTH(18)) bf_s2_0 (.x_real(s1_0_real_r), .x_imag(s1_0_imag_r), .y_real(s1_2_real_r), .y_imag(s1_2_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_0_real), .p_imag(s2_0_imag), .q_real(s2_2_real), .q_imag(s2_2_imag));
butterfly #(.IWIDTH(18)) bf_s2_1 (.x_real(s1_1_real_r), .x_imag(s1_1_imag_r), .y_real(s1_3_real_r), .y_imag(s1_3_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_1_real), .p_imag(s2_1_imag), .q_real(s2_3_real), .q_imag(s2_3_imag));
butterfly #(.IWIDTH(18)) bf_s2_2 (.x_real(s1_4_real_r), .x_imag(s1_4_imag_r), .y_real(s1_6_real_r), .y_imag(s1_6_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_4_real), .p_imag(s2_4_imag), .q_real(s2_6_real), .q_imag(s2_6_imag));
butterfly #(.IWIDTH(18)) bf_s2_3 (.x_real(s1_5_real_r), .x_imag(s1_5_imag_r), .y_real(s1_7_real_r), .y_imag(s1_7_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_5_real), .p_imag(s2_5_imag), .q_real(s2_7_real), .q_imag(s2_7_imag));
butterfly #(.IWIDTH(18)) bf_s2_4 (.x_real(s1_8_real_r), .x_imag(s1_8_imag_r), .y_real(s1_10_real_r), .y_imag(s1_10_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_8_real), .p_imag(s2_8_imag), .q_real(s2_10_real), .q_imag(s2_10_imag));
butterfly #(.IWIDTH(18)) bf_s2_5 (.x_real(s1_9_real_r), .x_imag(s1_9_imag_r), .y_real(s1_11_real_r), .y_imag(s1_11_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_9_real), .p_imag(s2_9_imag), .q_real(s2_11_real), .q_imag(s2_11_imag));
butterfly #(.IWIDTH(18)) bf_s2_6 (.x_real(s1_12_real_r), .x_imag(s1_12_imag_r), .y_real(s1_14_real_r), .y_imag(s1_14_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_12_real), .p_imag(s2_12_imag), .q_real(s2_14_real), .q_imag(s2_14_imag));
butterfly #(.IWIDTH(18)) bf_s2_7 (.x_real(s1_13_real_r), .x_imag(s1_13_imag_r), .y_real(s1_15_real_r), .y_imag(s1_15_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_13_real), .p_imag(s2_13_imag), .q_real(s2_15_real), .q_imag(s2_15_imag));
butterfly #(.IWIDTH(18)) bf_s2_8 (.x_real(s1_16_real_r), .x_imag(s1_16_imag_r), .y_real(s1_18_real_r), .y_imag(s1_18_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_16_real), .p_imag(s2_16_imag), .q_real(s2_18_real), .q_imag(s2_18_imag));
butterfly #(.IWIDTH(18)) bf_s2_9 (.x_real(s1_17_real_r), .x_imag(s1_17_imag_r), .y_real(s1_19_real_r), .y_imag(s1_19_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_17_real), .p_imag(s2_17_imag), .q_real(s2_19_real), .q_imag(s2_19_imag));
butterfly #(.IWIDTH(18)) bf_s2_10 (.x_real(s1_20_real_r), .x_imag(s1_20_imag_r), .y_real(s1_22_real_r), .y_imag(s1_22_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_20_real), .p_imag(s2_20_imag), .q_real(s2_22_real), .q_imag(s2_22_imag));
butterfly #(.IWIDTH(18)) bf_s2_11 (.x_real(s1_21_real_r), .x_imag(s1_21_imag_r), .y_real(s1_23_real_r), .y_imag(s1_23_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_21_real), .p_imag(s2_21_imag), .q_real(s2_23_real), .q_imag(s2_23_imag));
butterfly #(.IWIDTH(18)) bf_s2_12 (.x_real(s1_24_real_r), .x_imag(s1_24_imag_r), .y_real(s1_26_real_r), .y_imag(s1_26_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_24_real), .p_imag(s2_24_imag), .q_real(s2_26_real), .q_imag(s2_26_imag));
butterfly #(.IWIDTH(18)) bf_s2_13 (.x_real(s1_25_real_r), .x_imag(s1_25_imag_r), .y_real(s1_27_real_r), .y_imag(s1_27_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_25_real), .p_imag(s2_25_imag), .q_real(s2_27_real), .q_imag(s2_27_imag));
butterfly #(.IWIDTH(18)) bf_s2_14 (.x_real(s1_28_real_r), .x_imag(s1_28_imag_r), .y_real(s1_30_real_r), .y_imag(s1_30_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_28_real), .p_imag(s2_28_imag), .q_real(s2_30_real), .q_imag(s2_30_imag));
butterfly #(.IWIDTH(18)) bf_s2_15 (.x_real(s1_29_real_r), .x_imag(s1_29_imag_r), .y_real(s1_31_real_r), .y_imag(s1_31_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_29_real), .p_imag(s2_29_imag), .q_real(s2_31_real), .q_imag(s2_31_imag));
butterfly #(.IWIDTH(18)) bf_s2_16 (.x_real(s1_32_real_r), .x_imag(s1_32_imag_r), .y_real(s1_34_real_r), .y_imag(s1_34_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_32_real), .p_imag(s2_32_imag), .q_real(s2_34_real), .q_imag(s2_34_imag));
butterfly #(.IWIDTH(18)) bf_s2_17 (.x_real(s1_33_real_r), .x_imag(s1_33_imag_r), .y_real(s1_35_real_r), .y_imag(s1_35_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_33_real), .p_imag(s2_33_imag), .q_real(s2_35_real), .q_imag(s2_35_imag));
butterfly #(.IWIDTH(18)) bf_s2_18 (.x_real(s1_36_real_r), .x_imag(s1_36_imag_r), .y_real(s1_38_real_r), .y_imag(s1_38_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_36_real), .p_imag(s2_36_imag), .q_real(s2_38_real), .q_imag(s2_38_imag));
butterfly #(.IWIDTH(18)) bf_s2_19 (.x_real(s1_37_real_r), .x_imag(s1_37_imag_r), .y_real(s1_39_real_r), .y_imag(s1_39_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_37_real), .p_imag(s2_37_imag), .q_real(s2_39_real), .q_imag(s2_39_imag));
butterfly #(.IWIDTH(18)) bf_s2_20 (.x_real(s1_40_real_r), .x_imag(s1_40_imag_r), .y_real(s1_42_real_r), .y_imag(s1_42_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_40_real), .p_imag(s2_40_imag), .q_real(s2_42_real), .q_imag(s2_42_imag));
butterfly #(.IWIDTH(18)) bf_s2_21 (.x_real(s1_41_real_r), .x_imag(s1_41_imag_r), .y_real(s1_43_real_r), .y_imag(s1_43_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_41_real), .p_imag(s2_41_imag), .q_real(s2_43_real), .q_imag(s2_43_imag));
butterfly #(.IWIDTH(18)) bf_s2_22 (.x_real(s1_44_real_r), .x_imag(s1_44_imag_r), .y_real(s1_46_real_r), .y_imag(s1_46_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_44_real), .p_imag(s2_44_imag), .q_real(s2_46_real), .q_imag(s2_46_imag));
butterfly #(.IWIDTH(18)) bf_s2_23 (.x_real(s1_45_real_r), .x_imag(s1_45_imag_r), .y_real(s1_47_real_r), .y_imag(s1_47_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_45_real), .p_imag(s2_45_imag), .q_real(s2_47_real), .q_imag(s2_47_imag));
butterfly #(.IWIDTH(18)) bf_s2_24 (.x_real(s1_48_real_r), .x_imag(s1_48_imag_r), .y_real(s1_50_real_r), .y_imag(s1_50_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_48_real), .p_imag(s2_48_imag), .q_real(s2_50_real), .q_imag(s2_50_imag));
butterfly #(.IWIDTH(18)) bf_s2_25 (.x_real(s1_49_real_r), .x_imag(s1_49_imag_r), .y_real(s1_51_real_r), .y_imag(s1_51_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_49_real), .p_imag(s2_49_imag), .q_real(s2_51_real), .q_imag(s2_51_imag));
butterfly #(.IWIDTH(18)) bf_s2_26 (.x_real(s1_52_real_r), .x_imag(s1_52_imag_r), .y_real(s1_54_real_r), .y_imag(s1_54_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_52_real), .p_imag(s2_52_imag), .q_real(s2_54_real), .q_imag(s2_54_imag));
butterfly #(.IWIDTH(18)) bf_s2_27 (.x_real(s1_53_real_r), .x_imag(s1_53_imag_r), .y_real(s1_55_real_r), .y_imag(s1_55_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_53_real), .p_imag(s2_53_imag), .q_real(s2_55_real), .q_imag(s2_55_imag));
butterfly #(.IWIDTH(18)) bf_s2_28 (.x_real(s1_56_real_r), .x_imag(s1_56_imag_r), .y_real(s1_58_real_r), .y_imag(s1_58_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_56_real), .p_imag(s2_56_imag), .q_real(s2_58_real), .q_imag(s2_58_imag));
butterfly #(.IWIDTH(18)) bf_s2_29 (.x_real(s1_57_real_r), .x_imag(s1_57_imag_r), .y_real(s1_59_real_r), .y_imag(s1_59_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_57_real), .p_imag(s2_57_imag), .q_real(s2_59_real), .q_imag(s2_59_imag));
butterfly #(.IWIDTH(18)) bf_s2_30 (.x_real(s1_60_real_r), .x_imag(s1_60_imag_r), .y_real(s1_62_real_r), .y_imag(s1_62_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_60_real), .p_imag(s2_60_imag), .q_real(s2_62_real), .q_imag(s2_62_imag));
butterfly #(.IWIDTH(18)) bf_s2_31 (.x_real(s1_61_real_r), .x_imag(s1_61_imag_r), .y_real(s1_63_real_r), .y_imag(s1_63_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_61_real), .p_imag(s2_61_imag), .q_real(s2_63_real), .q_imag(s2_63_imag));
butterfly #(.IWIDTH(18)) bf_s2_32 (.x_real(s1_64_real_r), .x_imag(s1_64_imag_r), .y_real(s1_66_real_r), .y_imag(s1_66_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_64_real), .p_imag(s2_64_imag), .q_real(s2_66_real), .q_imag(s2_66_imag));
butterfly #(.IWIDTH(18)) bf_s2_33 (.x_real(s1_65_real_r), .x_imag(s1_65_imag_r), .y_real(s1_67_real_r), .y_imag(s1_67_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_65_real), .p_imag(s2_65_imag), .q_real(s2_67_real), .q_imag(s2_67_imag));
butterfly #(.IWIDTH(18)) bf_s2_34 (.x_real(s1_68_real_r), .x_imag(s1_68_imag_r), .y_real(s1_70_real_r), .y_imag(s1_70_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_68_real), .p_imag(s2_68_imag), .q_real(s2_70_real), .q_imag(s2_70_imag));
butterfly #(.IWIDTH(18)) bf_s2_35 (.x_real(s1_69_real_r), .x_imag(s1_69_imag_r), .y_real(s1_71_real_r), .y_imag(s1_71_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_69_real), .p_imag(s2_69_imag), .q_real(s2_71_real), .q_imag(s2_71_imag));
butterfly #(.IWIDTH(18)) bf_s2_36 (.x_real(s1_72_real_r), .x_imag(s1_72_imag_r), .y_real(s1_74_real_r), .y_imag(s1_74_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_72_real), .p_imag(s2_72_imag), .q_real(s2_74_real), .q_imag(s2_74_imag));
butterfly #(.IWIDTH(18)) bf_s2_37 (.x_real(s1_73_real_r), .x_imag(s1_73_imag_r), .y_real(s1_75_real_r), .y_imag(s1_75_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_73_real), .p_imag(s2_73_imag), .q_real(s2_75_real), .q_imag(s2_75_imag));
butterfly #(.IWIDTH(18)) bf_s2_38 (.x_real(s1_76_real_r), .x_imag(s1_76_imag_r), .y_real(s1_78_real_r), .y_imag(s1_78_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_76_real), .p_imag(s2_76_imag), .q_real(s2_78_real), .q_imag(s2_78_imag));
butterfly #(.IWIDTH(18)) bf_s2_39 (.x_real(s1_77_real_r), .x_imag(s1_77_imag_r), .y_real(s1_79_real_r), .y_imag(s1_79_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_77_real), .p_imag(s2_77_imag), .q_real(s2_79_real), .q_imag(s2_79_imag));
butterfly #(.IWIDTH(18)) bf_s2_40 (.x_real(s1_80_real_r), .x_imag(s1_80_imag_r), .y_real(s1_82_real_r), .y_imag(s1_82_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_80_real), .p_imag(s2_80_imag), .q_real(s2_82_real), .q_imag(s2_82_imag));
butterfly #(.IWIDTH(18)) bf_s2_41 (.x_real(s1_81_real_r), .x_imag(s1_81_imag_r), .y_real(s1_83_real_r), .y_imag(s1_83_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_81_real), .p_imag(s2_81_imag), .q_real(s2_83_real), .q_imag(s2_83_imag));
butterfly #(.IWIDTH(18)) bf_s2_42 (.x_real(s1_84_real_r), .x_imag(s1_84_imag_r), .y_real(s1_86_real_r), .y_imag(s1_86_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_84_real), .p_imag(s2_84_imag), .q_real(s2_86_real), .q_imag(s2_86_imag));
butterfly #(.IWIDTH(18)) bf_s2_43 (.x_real(s1_85_real_r), .x_imag(s1_85_imag_r), .y_real(s1_87_real_r), .y_imag(s1_87_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_85_real), .p_imag(s2_85_imag), .q_real(s2_87_real), .q_imag(s2_87_imag));
butterfly #(.IWIDTH(18)) bf_s2_44 (.x_real(s1_88_real_r), .x_imag(s1_88_imag_r), .y_real(s1_90_real_r), .y_imag(s1_90_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_88_real), .p_imag(s2_88_imag), .q_real(s2_90_real), .q_imag(s2_90_imag));
butterfly #(.IWIDTH(18)) bf_s2_45 (.x_real(s1_89_real_r), .x_imag(s1_89_imag_r), .y_real(s1_91_real_r), .y_imag(s1_91_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_89_real), .p_imag(s2_89_imag), .q_real(s2_91_real), .q_imag(s2_91_imag));
butterfly #(.IWIDTH(18)) bf_s2_46 (.x_real(s1_92_real_r), .x_imag(s1_92_imag_r), .y_real(s1_94_real_r), .y_imag(s1_94_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_92_real), .p_imag(s2_92_imag), .q_real(s2_94_real), .q_imag(s2_94_imag));
butterfly #(.IWIDTH(18)) bf_s2_47 (.x_real(s1_93_real_r), .x_imag(s1_93_imag_r), .y_real(s1_95_real_r), .y_imag(s1_95_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_93_real), .p_imag(s2_93_imag), .q_real(s2_95_real), .q_imag(s2_95_imag));
butterfly #(.IWIDTH(18)) bf_s2_48 (.x_real(s1_96_real_r), .x_imag(s1_96_imag_r), .y_real(s1_98_real_r), .y_imag(s1_98_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_96_real), .p_imag(s2_96_imag), .q_real(s2_98_real), .q_imag(s2_98_imag));
butterfly #(.IWIDTH(18)) bf_s2_49 (.x_real(s1_97_real_r), .x_imag(s1_97_imag_r), .y_real(s1_99_real_r), .y_imag(s1_99_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_97_real), .p_imag(s2_97_imag), .q_real(s2_99_real), .q_imag(s2_99_imag));
butterfly #(.IWIDTH(18)) bf_s2_50 (.x_real(s1_100_real_r), .x_imag(s1_100_imag_r), .y_real(s1_102_real_r), .y_imag(s1_102_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_100_real), .p_imag(s2_100_imag), .q_real(s2_102_real), .q_imag(s2_102_imag));
butterfly #(.IWIDTH(18)) bf_s2_51 (.x_real(s1_101_real_r), .x_imag(s1_101_imag_r), .y_real(s1_103_real_r), .y_imag(s1_103_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_101_real), .p_imag(s2_101_imag), .q_real(s2_103_real), .q_imag(s2_103_imag));
butterfly #(.IWIDTH(18)) bf_s2_52 (.x_real(s1_104_real_r), .x_imag(s1_104_imag_r), .y_real(s1_106_real_r), .y_imag(s1_106_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_104_real), .p_imag(s2_104_imag), .q_real(s2_106_real), .q_imag(s2_106_imag));
butterfly #(.IWIDTH(18)) bf_s2_53 (.x_real(s1_105_real_r), .x_imag(s1_105_imag_r), .y_real(s1_107_real_r), .y_imag(s1_107_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_105_real), .p_imag(s2_105_imag), .q_real(s2_107_real), .q_imag(s2_107_imag));
butterfly #(.IWIDTH(18)) bf_s2_54 (.x_real(s1_108_real_r), .x_imag(s1_108_imag_r), .y_real(s1_110_real_r), .y_imag(s1_110_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_108_real), .p_imag(s2_108_imag), .q_real(s2_110_real), .q_imag(s2_110_imag));
butterfly #(.IWIDTH(18)) bf_s2_55 (.x_real(s1_109_real_r), .x_imag(s1_109_imag_r), .y_real(s1_111_real_r), .y_imag(s1_111_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_109_real), .p_imag(s2_109_imag), .q_real(s2_111_real), .q_imag(s2_111_imag));
butterfly #(.IWIDTH(18)) bf_s2_56 (.x_real(s1_112_real_r), .x_imag(s1_112_imag_r), .y_real(s1_114_real_r), .y_imag(s1_114_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_112_real), .p_imag(s2_112_imag), .q_real(s2_114_real), .q_imag(s2_114_imag));
butterfly #(.IWIDTH(18)) bf_s2_57 (.x_real(s1_113_real_r), .x_imag(s1_113_imag_r), .y_real(s1_115_real_r), .y_imag(s1_115_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_113_real), .p_imag(s2_113_imag), .q_real(s2_115_real), .q_imag(s2_115_imag));
butterfly #(.IWIDTH(18)) bf_s2_58 (.x_real(s1_116_real_r), .x_imag(s1_116_imag_r), .y_real(s1_118_real_r), .y_imag(s1_118_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_116_real), .p_imag(s2_116_imag), .q_real(s2_118_real), .q_imag(s2_118_imag));
butterfly #(.IWIDTH(18)) bf_s2_59 (.x_real(s1_117_real_r), .x_imag(s1_117_imag_r), .y_real(s1_119_real_r), .y_imag(s1_119_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_117_real), .p_imag(s2_117_imag), .q_real(s2_119_real), .q_imag(s2_119_imag));
butterfly #(.IWIDTH(18)) bf_s2_60 (.x_real(s1_120_real_r), .x_imag(s1_120_imag_r), .y_real(s1_122_real_r), .y_imag(s1_122_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_120_real), .p_imag(s2_120_imag), .q_real(s2_122_real), .q_imag(s2_122_imag));
butterfly #(.IWIDTH(18)) bf_s2_61 (.x_real(s1_121_real_r), .x_imag(s1_121_imag_r), .y_real(s1_123_real_r), .y_imag(s1_123_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_121_real), .p_imag(s2_121_imag), .q_real(s2_123_real), .q_imag(s2_123_imag));
butterfly #(.IWIDTH(18)) bf_s2_62 (.x_real(s1_124_real_r), .x_imag(s1_124_imag_r), .y_real(s1_126_real_r), .y_imag(s1_126_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s2_124_real), .p_imag(s2_124_imag), .q_real(s2_126_real), .q_imag(s2_126_imag));
butterfly #(.IWIDTH(18)) bf_s2_63 (.x_real(s1_125_real_r), .x_imag(s1_125_imag_r), .y_real(s1_127_real_r), .y_imag(s1_127_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s2_125_real), .p_imag(s2_125_imag), .q_real(s2_127_real), .q_imag(s2_127_imag));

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
reg signed [18:0] s2_32_real_r, s2_32_imag_r;
reg signed [18:0] s2_33_real_r, s2_33_imag_r;
reg signed [18:0] s2_34_real_r, s2_34_imag_r;
reg signed [18:0] s2_35_real_r, s2_35_imag_r;
reg signed [18:0] s2_36_real_r, s2_36_imag_r;
reg signed [18:0] s2_37_real_r, s2_37_imag_r;
reg signed [18:0] s2_38_real_r, s2_38_imag_r;
reg signed [18:0] s2_39_real_r, s2_39_imag_r;
reg signed [18:0] s2_40_real_r, s2_40_imag_r;
reg signed [18:0] s2_41_real_r, s2_41_imag_r;
reg signed [18:0] s2_42_real_r, s2_42_imag_r;
reg signed [18:0] s2_43_real_r, s2_43_imag_r;
reg signed [18:0] s2_44_real_r, s2_44_imag_r;
reg signed [18:0] s2_45_real_r, s2_45_imag_r;
reg signed [18:0] s2_46_real_r, s2_46_imag_r;
reg signed [18:0] s2_47_real_r, s2_47_imag_r;
reg signed [18:0] s2_48_real_r, s2_48_imag_r;
reg signed [18:0] s2_49_real_r, s2_49_imag_r;
reg signed [18:0] s2_50_real_r, s2_50_imag_r;
reg signed [18:0] s2_51_real_r, s2_51_imag_r;
reg signed [18:0] s2_52_real_r, s2_52_imag_r;
reg signed [18:0] s2_53_real_r, s2_53_imag_r;
reg signed [18:0] s2_54_real_r, s2_54_imag_r;
reg signed [18:0] s2_55_real_r, s2_55_imag_r;
reg signed [18:0] s2_56_real_r, s2_56_imag_r;
reg signed [18:0] s2_57_real_r, s2_57_imag_r;
reg signed [18:0] s2_58_real_r, s2_58_imag_r;
reg signed [18:0] s2_59_real_r, s2_59_imag_r;
reg signed [18:0] s2_60_real_r, s2_60_imag_r;
reg signed [18:0] s2_61_real_r, s2_61_imag_r;
reg signed [18:0] s2_62_real_r, s2_62_imag_r;
reg signed [18:0] s2_63_real_r, s2_63_imag_r;
reg signed [18:0] s2_64_real_r, s2_64_imag_r;
reg signed [18:0] s2_65_real_r, s2_65_imag_r;
reg signed [18:0] s2_66_real_r, s2_66_imag_r;
reg signed [18:0] s2_67_real_r, s2_67_imag_r;
reg signed [18:0] s2_68_real_r, s2_68_imag_r;
reg signed [18:0] s2_69_real_r, s2_69_imag_r;
reg signed [18:0] s2_70_real_r, s2_70_imag_r;
reg signed [18:0] s2_71_real_r, s2_71_imag_r;
reg signed [18:0] s2_72_real_r, s2_72_imag_r;
reg signed [18:0] s2_73_real_r, s2_73_imag_r;
reg signed [18:0] s2_74_real_r, s2_74_imag_r;
reg signed [18:0] s2_75_real_r, s2_75_imag_r;
reg signed [18:0] s2_76_real_r, s2_76_imag_r;
reg signed [18:0] s2_77_real_r, s2_77_imag_r;
reg signed [18:0] s2_78_real_r, s2_78_imag_r;
reg signed [18:0] s2_79_real_r, s2_79_imag_r;
reg signed [18:0] s2_80_real_r, s2_80_imag_r;
reg signed [18:0] s2_81_real_r, s2_81_imag_r;
reg signed [18:0] s2_82_real_r, s2_82_imag_r;
reg signed [18:0] s2_83_real_r, s2_83_imag_r;
reg signed [18:0] s2_84_real_r, s2_84_imag_r;
reg signed [18:0] s2_85_real_r, s2_85_imag_r;
reg signed [18:0] s2_86_real_r, s2_86_imag_r;
reg signed [18:0] s2_87_real_r, s2_87_imag_r;
reg signed [18:0] s2_88_real_r, s2_88_imag_r;
reg signed [18:0] s2_89_real_r, s2_89_imag_r;
reg signed [18:0] s2_90_real_r, s2_90_imag_r;
reg signed [18:0] s2_91_real_r, s2_91_imag_r;
reg signed [18:0] s2_92_real_r, s2_92_imag_r;
reg signed [18:0] s2_93_real_r, s2_93_imag_r;
reg signed [18:0] s2_94_real_r, s2_94_imag_r;
reg signed [18:0] s2_95_real_r, s2_95_imag_r;
reg signed [18:0] s2_96_real_r, s2_96_imag_r;
reg signed [18:0] s2_97_real_r, s2_97_imag_r;
reg signed [18:0] s2_98_real_r, s2_98_imag_r;
reg signed [18:0] s2_99_real_r, s2_99_imag_r;
reg signed [18:0] s2_100_real_r, s2_100_imag_r;
reg signed [18:0] s2_101_real_r, s2_101_imag_r;
reg signed [18:0] s2_102_real_r, s2_102_imag_r;
reg signed [18:0] s2_103_real_r, s2_103_imag_r;
reg signed [18:0] s2_104_real_r, s2_104_imag_r;
reg signed [18:0] s2_105_real_r, s2_105_imag_r;
reg signed [18:0] s2_106_real_r, s2_106_imag_r;
reg signed [18:0] s2_107_real_r, s2_107_imag_r;
reg signed [18:0] s2_108_real_r, s2_108_imag_r;
reg signed [18:0] s2_109_real_r, s2_109_imag_r;
reg signed [18:0] s2_110_real_r, s2_110_imag_r;
reg signed [18:0] s2_111_real_r, s2_111_imag_r;
reg signed [18:0] s2_112_real_r, s2_112_imag_r;
reg signed [18:0] s2_113_real_r, s2_113_imag_r;
reg signed [18:0] s2_114_real_r, s2_114_imag_r;
reg signed [18:0] s2_115_real_r, s2_115_imag_r;
reg signed [18:0] s2_116_real_r, s2_116_imag_r;
reg signed [18:0] s2_117_real_r, s2_117_imag_r;
reg signed [18:0] s2_118_real_r, s2_118_imag_r;
reg signed [18:0] s2_119_real_r, s2_119_imag_r;
reg signed [18:0] s2_120_real_r, s2_120_imag_r;
reg signed [18:0] s2_121_real_r, s2_121_imag_r;
reg signed [18:0] s2_122_real_r, s2_122_imag_r;
reg signed [18:0] s2_123_real_r, s2_123_imag_r;
reg signed [18:0] s2_124_real_r, s2_124_imag_r;
reg signed [18:0] s2_125_real_r, s2_125_imag_r;
reg signed [18:0] s2_126_real_r, s2_126_imag_r;
reg signed [18:0] s2_127_real_r, s2_127_imag_r;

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
        s2_32_real_r <= 19'd0;  s2_32_imag_r <= 19'd0;
        s2_33_real_r <= 19'd0;  s2_33_imag_r <= 19'd0;
        s2_34_real_r <= 19'd0;  s2_34_imag_r <= 19'd0;
        s2_35_real_r <= 19'd0;  s2_35_imag_r <= 19'd0;
        s2_36_real_r <= 19'd0;  s2_36_imag_r <= 19'd0;
        s2_37_real_r <= 19'd0;  s2_37_imag_r <= 19'd0;
        s2_38_real_r <= 19'd0;  s2_38_imag_r <= 19'd0;
        s2_39_real_r <= 19'd0;  s2_39_imag_r <= 19'd0;
        s2_40_real_r <= 19'd0;  s2_40_imag_r <= 19'd0;
        s2_41_real_r <= 19'd0;  s2_41_imag_r <= 19'd0;
        s2_42_real_r <= 19'd0;  s2_42_imag_r <= 19'd0;
        s2_43_real_r <= 19'd0;  s2_43_imag_r <= 19'd0;
        s2_44_real_r <= 19'd0;  s2_44_imag_r <= 19'd0;
        s2_45_real_r <= 19'd0;  s2_45_imag_r <= 19'd0;
        s2_46_real_r <= 19'd0;  s2_46_imag_r <= 19'd0;
        s2_47_real_r <= 19'd0;  s2_47_imag_r <= 19'd0;
        s2_48_real_r <= 19'd0;  s2_48_imag_r <= 19'd0;
        s2_49_real_r <= 19'd0;  s2_49_imag_r <= 19'd0;
        s2_50_real_r <= 19'd0;  s2_50_imag_r <= 19'd0;
        s2_51_real_r <= 19'd0;  s2_51_imag_r <= 19'd0;
        s2_52_real_r <= 19'd0;  s2_52_imag_r <= 19'd0;
        s2_53_real_r <= 19'd0;  s2_53_imag_r <= 19'd0;
        s2_54_real_r <= 19'd0;  s2_54_imag_r <= 19'd0;
        s2_55_real_r <= 19'd0;  s2_55_imag_r <= 19'd0;
        s2_56_real_r <= 19'd0;  s2_56_imag_r <= 19'd0;
        s2_57_real_r <= 19'd0;  s2_57_imag_r <= 19'd0;
        s2_58_real_r <= 19'd0;  s2_58_imag_r <= 19'd0;
        s2_59_real_r <= 19'd0;  s2_59_imag_r <= 19'd0;
        s2_60_real_r <= 19'd0;  s2_60_imag_r <= 19'd0;
        s2_61_real_r <= 19'd0;  s2_61_imag_r <= 19'd0;
        s2_62_real_r <= 19'd0;  s2_62_imag_r <= 19'd0;
        s2_63_real_r <= 19'd0;  s2_63_imag_r <= 19'd0;
        s2_64_real_r <= 19'd0;  s2_64_imag_r <= 19'd0;
        s2_65_real_r <= 19'd0;  s2_65_imag_r <= 19'd0;
        s2_66_real_r <= 19'd0;  s2_66_imag_r <= 19'd0;
        s2_67_real_r <= 19'd0;  s2_67_imag_r <= 19'd0;
        s2_68_real_r <= 19'd0;  s2_68_imag_r <= 19'd0;
        s2_69_real_r <= 19'd0;  s2_69_imag_r <= 19'd0;
        s2_70_real_r <= 19'd0;  s2_70_imag_r <= 19'd0;
        s2_71_real_r <= 19'd0;  s2_71_imag_r <= 19'd0;
        s2_72_real_r <= 19'd0;  s2_72_imag_r <= 19'd0;
        s2_73_real_r <= 19'd0;  s2_73_imag_r <= 19'd0;
        s2_74_real_r <= 19'd0;  s2_74_imag_r <= 19'd0;
        s2_75_real_r <= 19'd0;  s2_75_imag_r <= 19'd0;
        s2_76_real_r <= 19'd0;  s2_76_imag_r <= 19'd0;
        s2_77_real_r <= 19'd0;  s2_77_imag_r <= 19'd0;
        s2_78_real_r <= 19'd0;  s2_78_imag_r <= 19'd0;
        s2_79_real_r <= 19'd0;  s2_79_imag_r <= 19'd0;
        s2_80_real_r <= 19'd0;  s2_80_imag_r <= 19'd0;
        s2_81_real_r <= 19'd0;  s2_81_imag_r <= 19'd0;
        s2_82_real_r <= 19'd0;  s2_82_imag_r <= 19'd0;
        s2_83_real_r <= 19'd0;  s2_83_imag_r <= 19'd0;
        s2_84_real_r <= 19'd0;  s2_84_imag_r <= 19'd0;
        s2_85_real_r <= 19'd0;  s2_85_imag_r <= 19'd0;
        s2_86_real_r <= 19'd0;  s2_86_imag_r <= 19'd0;
        s2_87_real_r <= 19'd0;  s2_87_imag_r <= 19'd0;
        s2_88_real_r <= 19'd0;  s2_88_imag_r <= 19'd0;
        s2_89_real_r <= 19'd0;  s2_89_imag_r <= 19'd0;
        s2_90_real_r <= 19'd0;  s2_90_imag_r <= 19'd0;
        s2_91_real_r <= 19'd0;  s2_91_imag_r <= 19'd0;
        s2_92_real_r <= 19'd0;  s2_92_imag_r <= 19'd0;
        s2_93_real_r <= 19'd0;  s2_93_imag_r <= 19'd0;
        s2_94_real_r <= 19'd0;  s2_94_imag_r <= 19'd0;
        s2_95_real_r <= 19'd0;  s2_95_imag_r <= 19'd0;
        s2_96_real_r <= 19'd0;  s2_96_imag_r <= 19'd0;
        s2_97_real_r <= 19'd0;  s2_97_imag_r <= 19'd0;
        s2_98_real_r <= 19'd0;  s2_98_imag_r <= 19'd0;
        s2_99_real_r <= 19'd0;  s2_99_imag_r <= 19'd0;
        s2_100_real_r <= 19'd0;  s2_100_imag_r <= 19'd0;
        s2_101_real_r <= 19'd0;  s2_101_imag_r <= 19'd0;
        s2_102_real_r <= 19'd0;  s2_102_imag_r <= 19'd0;
        s2_103_real_r <= 19'd0;  s2_103_imag_r <= 19'd0;
        s2_104_real_r <= 19'd0;  s2_104_imag_r <= 19'd0;
        s2_105_real_r <= 19'd0;  s2_105_imag_r <= 19'd0;
        s2_106_real_r <= 19'd0;  s2_106_imag_r <= 19'd0;
        s2_107_real_r <= 19'd0;  s2_107_imag_r <= 19'd0;
        s2_108_real_r <= 19'd0;  s2_108_imag_r <= 19'd0;
        s2_109_real_r <= 19'd0;  s2_109_imag_r <= 19'd0;
        s2_110_real_r <= 19'd0;  s2_110_imag_r <= 19'd0;
        s2_111_real_r <= 19'd0;  s2_111_imag_r <= 19'd0;
        s2_112_real_r <= 19'd0;  s2_112_imag_r <= 19'd0;
        s2_113_real_r <= 19'd0;  s2_113_imag_r <= 19'd0;
        s2_114_real_r <= 19'd0;  s2_114_imag_r <= 19'd0;
        s2_115_real_r <= 19'd0;  s2_115_imag_r <= 19'd0;
        s2_116_real_r <= 19'd0;  s2_116_imag_r <= 19'd0;
        s2_117_real_r <= 19'd0;  s2_117_imag_r <= 19'd0;
        s2_118_real_r <= 19'd0;  s2_118_imag_r <= 19'd0;
        s2_119_real_r <= 19'd0;  s2_119_imag_r <= 19'd0;
        s2_120_real_r <= 19'd0;  s2_120_imag_r <= 19'd0;
        s2_121_real_r <= 19'd0;  s2_121_imag_r <= 19'd0;
        s2_122_real_r <= 19'd0;  s2_122_imag_r <= 19'd0;
        s2_123_real_r <= 19'd0;  s2_123_imag_r <= 19'd0;
        s2_124_real_r <= 19'd0;  s2_124_imag_r <= 19'd0;
        s2_125_real_r <= 19'd0;  s2_125_imag_r <= 19'd0;
        s2_126_real_r <= 19'd0;  s2_126_imag_r <= 19'd0;
        s2_127_real_r <= 19'd0;  s2_127_imag_r <= 19'd0;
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
        s2_32_real_r <= s2_32_real;  s2_32_imag_r <= s2_32_imag;
        s2_33_real_r <= s2_33_real;  s2_33_imag_r <= s2_33_imag;
        s2_34_real_r <= s2_34_real;  s2_34_imag_r <= s2_34_imag;
        s2_35_real_r <= s2_35_real;  s2_35_imag_r <= s2_35_imag;
        s2_36_real_r <= s2_36_real;  s2_36_imag_r <= s2_36_imag;
        s2_37_real_r <= s2_37_real;  s2_37_imag_r <= s2_37_imag;
        s2_38_real_r <= s2_38_real;  s2_38_imag_r <= s2_38_imag;
        s2_39_real_r <= s2_39_real;  s2_39_imag_r <= s2_39_imag;
        s2_40_real_r <= s2_40_real;  s2_40_imag_r <= s2_40_imag;
        s2_41_real_r <= s2_41_real;  s2_41_imag_r <= s2_41_imag;
        s2_42_real_r <= s2_42_real;  s2_42_imag_r <= s2_42_imag;
        s2_43_real_r <= s2_43_real;  s2_43_imag_r <= s2_43_imag;
        s2_44_real_r <= s2_44_real;  s2_44_imag_r <= s2_44_imag;
        s2_45_real_r <= s2_45_real;  s2_45_imag_r <= s2_45_imag;
        s2_46_real_r <= s2_46_real;  s2_46_imag_r <= s2_46_imag;
        s2_47_real_r <= s2_47_real;  s2_47_imag_r <= s2_47_imag;
        s2_48_real_r <= s2_48_real;  s2_48_imag_r <= s2_48_imag;
        s2_49_real_r <= s2_49_real;  s2_49_imag_r <= s2_49_imag;
        s2_50_real_r <= s2_50_real;  s2_50_imag_r <= s2_50_imag;
        s2_51_real_r <= s2_51_real;  s2_51_imag_r <= s2_51_imag;
        s2_52_real_r <= s2_52_real;  s2_52_imag_r <= s2_52_imag;
        s2_53_real_r <= s2_53_real;  s2_53_imag_r <= s2_53_imag;
        s2_54_real_r <= s2_54_real;  s2_54_imag_r <= s2_54_imag;
        s2_55_real_r <= s2_55_real;  s2_55_imag_r <= s2_55_imag;
        s2_56_real_r <= s2_56_real;  s2_56_imag_r <= s2_56_imag;
        s2_57_real_r <= s2_57_real;  s2_57_imag_r <= s2_57_imag;
        s2_58_real_r <= s2_58_real;  s2_58_imag_r <= s2_58_imag;
        s2_59_real_r <= s2_59_real;  s2_59_imag_r <= s2_59_imag;
        s2_60_real_r <= s2_60_real;  s2_60_imag_r <= s2_60_imag;
        s2_61_real_r <= s2_61_real;  s2_61_imag_r <= s2_61_imag;
        s2_62_real_r <= s2_62_real;  s2_62_imag_r <= s2_62_imag;
        s2_63_real_r <= s2_63_real;  s2_63_imag_r <= s2_63_imag;
        s2_64_real_r <= s2_64_real;  s2_64_imag_r <= s2_64_imag;
        s2_65_real_r <= s2_65_real;  s2_65_imag_r <= s2_65_imag;
        s2_66_real_r <= s2_66_real;  s2_66_imag_r <= s2_66_imag;
        s2_67_real_r <= s2_67_real;  s2_67_imag_r <= s2_67_imag;
        s2_68_real_r <= s2_68_real;  s2_68_imag_r <= s2_68_imag;
        s2_69_real_r <= s2_69_real;  s2_69_imag_r <= s2_69_imag;
        s2_70_real_r <= s2_70_real;  s2_70_imag_r <= s2_70_imag;
        s2_71_real_r <= s2_71_real;  s2_71_imag_r <= s2_71_imag;
        s2_72_real_r <= s2_72_real;  s2_72_imag_r <= s2_72_imag;
        s2_73_real_r <= s2_73_real;  s2_73_imag_r <= s2_73_imag;
        s2_74_real_r <= s2_74_real;  s2_74_imag_r <= s2_74_imag;
        s2_75_real_r <= s2_75_real;  s2_75_imag_r <= s2_75_imag;
        s2_76_real_r <= s2_76_real;  s2_76_imag_r <= s2_76_imag;
        s2_77_real_r <= s2_77_real;  s2_77_imag_r <= s2_77_imag;
        s2_78_real_r <= s2_78_real;  s2_78_imag_r <= s2_78_imag;
        s2_79_real_r <= s2_79_real;  s2_79_imag_r <= s2_79_imag;
        s2_80_real_r <= s2_80_real;  s2_80_imag_r <= s2_80_imag;
        s2_81_real_r <= s2_81_real;  s2_81_imag_r <= s2_81_imag;
        s2_82_real_r <= s2_82_real;  s2_82_imag_r <= s2_82_imag;
        s2_83_real_r <= s2_83_real;  s2_83_imag_r <= s2_83_imag;
        s2_84_real_r <= s2_84_real;  s2_84_imag_r <= s2_84_imag;
        s2_85_real_r <= s2_85_real;  s2_85_imag_r <= s2_85_imag;
        s2_86_real_r <= s2_86_real;  s2_86_imag_r <= s2_86_imag;
        s2_87_real_r <= s2_87_real;  s2_87_imag_r <= s2_87_imag;
        s2_88_real_r <= s2_88_real;  s2_88_imag_r <= s2_88_imag;
        s2_89_real_r <= s2_89_real;  s2_89_imag_r <= s2_89_imag;
        s2_90_real_r <= s2_90_real;  s2_90_imag_r <= s2_90_imag;
        s2_91_real_r <= s2_91_real;  s2_91_imag_r <= s2_91_imag;
        s2_92_real_r <= s2_92_real;  s2_92_imag_r <= s2_92_imag;
        s2_93_real_r <= s2_93_real;  s2_93_imag_r <= s2_93_imag;
        s2_94_real_r <= s2_94_real;  s2_94_imag_r <= s2_94_imag;
        s2_95_real_r <= s2_95_real;  s2_95_imag_r <= s2_95_imag;
        s2_96_real_r <= s2_96_real;  s2_96_imag_r <= s2_96_imag;
        s2_97_real_r <= s2_97_real;  s2_97_imag_r <= s2_97_imag;
        s2_98_real_r <= s2_98_real;  s2_98_imag_r <= s2_98_imag;
        s2_99_real_r <= s2_99_real;  s2_99_imag_r <= s2_99_imag;
        s2_100_real_r <= s2_100_real;  s2_100_imag_r <= s2_100_imag;
        s2_101_real_r <= s2_101_real;  s2_101_imag_r <= s2_101_imag;
        s2_102_real_r <= s2_102_real;  s2_102_imag_r <= s2_102_imag;
        s2_103_real_r <= s2_103_real;  s2_103_imag_r <= s2_103_imag;
        s2_104_real_r <= s2_104_real;  s2_104_imag_r <= s2_104_imag;
        s2_105_real_r <= s2_105_real;  s2_105_imag_r <= s2_105_imag;
        s2_106_real_r <= s2_106_real;  s2_106_imag_r <= s2_106_imag;
        s2_107_real_r <= s2_107_real;  s2_107_imag_r <= s2_107_imag;
        s2_108_real_r <= s2_108_real;  s2_108_imag_r <= s2_108_imag;
        s2_109_real_r <= s2_109_real;  s2_109_imag_r <= s2_109_imag;
        s2_110_real_r <= s2_110_real;  s2_110_imag_r <= s2_110_imag;
        s2_111_real_r <= s2_111_real;  s2_111_imag_r <= s2_111_imag;
        s2_112_real_r <= s2_112_real;  s2_112_imag_r <= s2_112_imag;
        s2_113_real_r <= s2_113_real;  s2_113_imag_r <= s2_113_imag;
        s2_114_real_r <= s2_114_real;  s2_114_imag_r <= s2_114_imag;
        s2_115_real_r <= s2_115_real;  s2_115_imag_r <= s2_115_imag;
        s2_116_real_r <= s2_116_real;  s2_116_imag_r <= s2_116_imag;
        s2_117_real_r <= s2_117_real;  s2_117_imag_r <= s2_117_imag;
        s2_118_real_r <= s2_118_real;  s2_118_imag_r <= s2_118_imag;
        s2_119_real_r <= s2_119_real;  s2_119_imag_r <= s2_119_imag;
        s2_120_real_r <= s2_120_real;  s2_120_imag_r <= s2_120_imag;
        s2_121_real_r <= s2_121_real;  s2_121_imag_r <= s2_121_imag;
        s2_122_real_r <= s2_122_real;  s2_122_imag_r <= s2_122_imag;
        s2_123_real_r <= s2_123_real;  s2_123_imag_r <= s2_123_imag;
        s2_124_real_r <= s2_124_real;  s2_124_imag_r <= s2_124_imag;
        s2_125_real_r <= s2_125_real;  s2_125_imag_r <= s2_125_imag;
        s2_126_real_r <= s2_126_real;  s2_126_imag_r <= s2_126_imag;
        s2_127_real_r <= s2_127_real;  s2_127_imag_r <= s2_127_imag;
    end
end

// ============================================================
// Stage 3: 64 butterflies, 19-bit input -> 20-bit output
// ============================================================
wire signed [19:0] s3_0_real,  s3_0_imag,  s3_1_real,  s3_1_imag,  s3_2_real,  s3_2_imag,  s3_3_real,  s3_3_imag,  
                   s3_4_real,  s3_4_imag,  s3_5_real,  s3_5_imag,  s3_6_real,  s3_6_imag,  s3_7_real,  s3_7_imag,  
                   s3_8_real,  s3_8_imag,  s3_9_real,  s3_9_imag,  s3_10_real,  s3_10_imag,  s3_11_real,  s3_11_imag,  
                   s3_12_real,  s3_12_imag,  s3_13_real,  s3_13_imag,  s3_14_real,  s3_14_imag,  s3_15_real,  s3_15_imag,  
                   s3_16_real,  s3_16_imag,  s3_17_real,  s3_17_imag,  s3_18_real,  s3_18_imag,  s3_19_real,  s3_19_imag,  
                   s3_20_real,  s3_20_imag,  s3_21_real,  s3_21_imag,  s3_22_real,  s3_22_imag,  s3_23_real,  s3_23_imag,  
                   s3_24_real,  s3_24_imag,  s3_25_real,  s3_25_imag,  s3_26_real,  s3_26_imag,  s3_27_real,  s3_27_imag,  
                   s3_28_real,  s3_28_imag,  s3_29_real,  s3_29_imag,  s3_30_real,  s3_30_imag,  s3_31_real,  s3_31_imag,  
                   s3_32_real,  s3_32_imag,  s3_33_real,  s3_33_imag,  s3_34_real,  s3_34_imag,  s3_35_real,  s3_35_imag,  
                   s3_36_real,  s3_36_imag,  s3_37_real,  s3_37_imag,  s3_38_real,  s3_38_imag,  s3_39_real,  s3_39_imag,  
                   s3_40_real,  s3_40_imag,  s3_41_real,  s3_41_imag,  s3_42_real,  s3_42_imag,  s3_43_real,  s3_43_imag,  
                   s3_44_real,  s3_44_imag,  s3_45_real,  s3_45_imag,  s3_46_real,  s3_46_imag,  s3_47_real,  s3_47_imag,  
                   s3_48_real,  s3_48_imag,  s3_49_real,  s3_49_imag,  s3_50_real,  s3_50_imag,  s3_51_real,  s3_51_imag,  
                   s3_52_real,  s3_52_imag,  s3_53_real,  s3_53_imag,  s3_54_real,  s3_54_imag,  s3_55_real,  s3_55_imag,  
                   s3_56_real,  s3_56_imag,  s3_57_real,  s3_57_imag,  s3_58_real,  s3_58_imag,  s3_59_real,  s3_59_imag,  
                   s3_60_real,  s3_60_imag,  s3_61_real,  s3_61_imag,  s3_62_real,  s3_62_imag,  s3_63_real,  s3_63_imag,  
                   s3_64_real,  s3_64_imag,  s3_65_real,  s3_65_imag,  s3_66_real,  s3_66_imag,  s3_67_real,  s3_67_imag,  
                   s3_68_real,  s3_68_imag,  s3_69_real,  s3_69_imag,  s3_70_real,  s3_70_imag,  s3_71_real,  s3_71_imag,  
                   s3_72_real,  s3_72_imag,  s3_73_real,  s3_73_imag,  s3_74_real,  s3_74_imag,  s3_75_real,  s3_75_imag,  
                   s3_76_real,  s3_76_imag,  s3_77_real,  s3_77_imag,  s3_78_real,  s3_78_imag,  s3_79_real,  s3_79_imag,  
                   s3_80_real,  s3_80_imag,  s3_81_real,  s3_81_imag,  s3_82_real,  s3_82_imag,  s3_83_real,  s3_83_imag,  
                   s3_84_real,  s3_84_imag,  s3_85_real,  s3_85_imag,  s3_86_real,  s3_86_imag,  s3_87_real,  s3_87_imag,  
                   s3_88_real,  s3_88_imag,  s3_89_real,  s3_89_imag,  s3_90_real,  s3_90_imag,  s3_91_real,  s3_91_imag,  
                   s3_92_real,  s3_92_imag,  s3_93_real,  s3_93_imag,  s3_94_real,  s3_94_imag,  s3_95_real,  s3_95_imag,  
                   s3_96_real,  s3_96_imag,  s3_97_real,  s3_97_imag,  s3_98_real,  s3_98_imag,  s3_99_real,  s3_99_imag,  
                   s3_100_real,  s3_100_imag,  s3_101_real,  s3_101_imag,  s3_102_real,  s3_102_imag,  s3_103_real,  s3_103_imag,  
                   s3_104_real,  s3_104_imag,  s3_105_real,  s3_105_imag,  s3_106_real,  s3_106_imag,  s3_107_real,  s3_107_imag,  
                   s3_108_real,  s3_108_imag,  s3_109_real,  s3_109_imag,  s3_110_real,  s3_110_imag,  s3_111_real,  s3_111_imag,  
                   s3_112_real,  s3_112_imag,  s3_113_real,  s3_113_imag,  s3_114_real,  s3_114_imag,  s3_115_real,  s3_115_imag,  
                   s3_116_real,  s3_116_imag,  s3_117_real,  s3_117_imag,  s3_118_real,  s3_118_imag,  s3_119_real,  s3_119_imag,  
                   s3_120_real,  s3_120_imag,  s3_121_real,  s3_121_imag,  s3_122_real,  s3_122_imag,  s3_123_real,  s3_123_imag,  
                   s3_124_real,  s3_124_imag,  s3_125_real,  s3_125_imag,  s3_126_real,  s3_126_imag,  s3_127_real,  s3_127_imag;

butterfly #(.IWIDTH(19)) bf_s3_0 (.x_real(s2_0_real_r), .x_imag(s2_0_imag_r), .y_real(s2_4_real_r), .y_imag(s2_4_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_0_real), .p_imag(s3_0_imag), .q_real(s3_4_real), .q_imag(s3_4_imag));
butterfly #(.IWIDTH(19)) bf_s3_1 (.x_real(s2_1_real_r), .x_imag(s2_1_imag_r), .y_real(s2_5_real_r), .y_imag(s2_5_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_1_real), .p_imag(s3_1_imag), .q_real(s3_5_real), .q_imag(s3_5_imag));
butterfly #(.IWIDTH(19)) bf_s3_2 (.x_real(s2_2_real_r), .x_imag(s2_2_imag_r), .y_real(s2_6_real_r), .y_imag(s2_6_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_2_real), .p_imag(s3_2_imag), .q_real(s3_6_real), .q_imag(s3_6_imag));
butterfly #(.IWIDTH(19)) bf_s3_3 (.x_real(s2_3_real_r), .x_imag(s2_3_imag_r), .y_real(s2_7_real_r), .y_imag(s2_7_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_3_real), .p_imag(s3_3_imag), .q_real(s3_7_real), .q_imag(s3_7_imag));
butterfly #(.IWIDTH(19)) bf_s3_4 (.x_real(s2_8_real_r), .x_imag(s2_8_imag_r), .y_real(s2_12_real_r), .y_imag(s2_12_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_8_real), .p_imag(s3_8_imag), .q_real(s3_12_real), .q_imag(s3_12_imag));
butterfly #(.IWIDTH(19)) bf_s3_5 (.x_real(s2_9_real_r), .x_imag(s2_9_imag_r), .y_real(s2_13_real_r), .y_imag(s2_13_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_9_real), .p_imag(s3_9_imag), .q_real(s3_13_real), .q_imag(s3_13_imag));
butterfly #(.IWIDTH(19)) bf_s3_6 (.x_real(s2_10_real_r), .x_imag(s2_10_imag_r), .y_real(s2_14_real_r), .y_imag(s2_14_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_10_real), .p_imag(s3_10_imag), .q_real(s3_14_real), .q_imag(s3_14_imag));
butterfly #(.IWIDTH(19)) bf_s3_7 (.x_real(s2_11_real_r), .x_imag(s2_11_imag_r), .y_real(s2_15_real_r), .y_imag(s2_15_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_11_real), .p_imag(s3_11_imag), .q_real(s3_15_real), .q_imag(s3_15_imag));
butterfly #(.IWIDTH(19)) bf_s3_8 (.x_real(s2_16_real_r), .x_imag(s2_16_imag_r), .y_real(s2_20_real_r), .y_imag(s2_20_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_16_real), .p_imag(s3_16_imag), .q_real(s3_20_real), .q_imag(s3_20_imag));
butterfly #(.IWIDTH(19)) bf_s3_9 (.x_real(s2_17_real_r), .x_imag(s2_17_imag_r), .y_real(s2_21_real_r), .y_imag(s2_21_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_17_real), .p_imag(s3_17_imag), .q_real(s3_21_real), .q_imag(s3_21_imag));
butterfly #(.IWIDTH(19)) bf_s3_10 (.x_real(s2_18_real_r), .x_imag(s2_18_imag_r), .y_real(s2_22_real_r), .y_imag(s2_22_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_18_real), .p_imag(s3_18_imag), .q_real(s3_22_real), .q_imag(s3_22_imag));
butterfly #(.IWIDTH(19)) bf_s3_11 (.x_real(s2_19_real_r), .x_imag(s2_19_imag_r), .y_real(s2_23_real_r), .y_imag(s2_23_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_19_real), .p_imag(s3_19_imag), .q_real(s3_23_real), .q_imag(s3_23_imag));
butterfly #(.IWIDTH(19)) bf_s3_12 (.x_real(s2_24_real_r), .x_imag(s2_24_imag_r), .y_real(s2_28_real_r), .y_imag(s2_28_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_24_real), .p_imag(s3_24_imag), .q_real(s3_28_real), .q_imag(s3_28_imag));
butterfly #(.IWIDTH(19)) bf_s3_13 (.x_real(s2_25_real_r), .x_imag(s2_25_imag_r), .y_real(s2_29_real_r), .y_imag(s2_29_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_25_real), .p_imag(s3_25_imag), .q_real(s3_29_real), .q_imag(s3_29_imag));
butterfly #(.IWIDTH(19)) bf_s3_14 (.x_real(s2_26_real_r), .x_imag(s2_26_imag_r), .y_real(s2_30_real_r), .y_imag(s2_30_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_26_real), .p_imag(s3_26_imag), .q_real(s3_30_real), .q_imag(s3_30_imag));
butterfly #(.IWIDTH(19)) bf_s3_15 (.x_real(s2_27_real_r), .x_imag(s2_27_imag_r), .y_real(s2_31_real_r), .y_imag(s2_31_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_27_real), .p_imag(s3_27_imag), .q_real(s3_31_real), .q_imag(s3_31_imag));
butterfly #(.IWIDTH(19)) bf_s3_16 (.x_real(s2_32_real_r), .x_imag(s2_32_imag_r), .y_real(s2_36_real_r), .y_imag(s2_36_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_32_real), .p_imag(s3_32_imag), .q_real(s3_36_real), .q_imag(s3_36_imag));
butterfly #(.IWIDTH(19)) bf_s3_17 (.x_real(s2_33_real_r), .x_imag(s2_33_imag_r), .y_real(s2_37_real_r), .y_imag(s2_37_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_33_real), .p_imag(s3_33_imag), .q_real(s3_37_real), .q_imag(s3_37_imag));
butterfly #(.IWIDTH(19)) bf_s3_18 (.x_real(s2_34_real_r), .x_imag(s2_34_imag_r), .y_real(s2_38_real_r), .y_imag(s2_38_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_34_real), .p_imag(s3_34_imag), .q_real(s3_38_real), .q_imag(s3_38_imag));
butterfly #(.IWIDTH(19)) bf_s3_19 (.x_real(s2_35_real_r), .x_imag(s2_35_imag_r), .y_real(s2_39_real_r), .y_imag(s2_39_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_35_real), .p_imag(s3_35_imag), .q_real(s3_39_real), .q_imag(s3_39_imag));
butterfly #(.IWIDTH(19)) bf_s3_20 (.x_real(s2_40_real_r), .x_imag(s2_40_imag_r), .y_real(s2_44_real_r), .y_imag(s2_44_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_40_real), .p_imag(s3_40_imag), .q_real(s3_44_real), .q_imag(s3_44_imag));
butterfly #(.IWIDTH(19)) bf_s3_21 (.x_real(s2_41_real_r), .x_imag(s2_41_imag_r), .y_real(s2_45_real_r), .y_imag(s2_45_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_41_real), .p_imag(s3_41_imag), .q_real(s3_45_real), .q_imag(s3_45_imag));
butterfly #(.IWIDTH(19)) bf_s3_22 (.x_real(s2_42_real_r), .x_imag(s2_42_imag_r), .y_real(s2_46_real_r), .y_imag(s2_46_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_42_real), .p_imag(s3_42_imag), .q_real(s3_46_real), .q_imag(s3_46_imag));
butterfly #(.IWIDTH(19)) bf_s3_23 (.x_real(s2_43_real_r), .x_imag(s2_43_imag_r), .y_real(s2_47_real_r), .y_imag(s2_47_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_43_real), .p_imag(s3_43_imag), .q_real(s3_47_real), .q_imag(s3_47_imag));
butterfly #(.IWIDTH(19)) bf_s3_24 (.x_real(s2_48_real_r), .x_imag(s2_48_imag_r), .y_real(s2_52_real_r), .y_imag(s2_52_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_48_real), .p_imag(s3_48_imag), .q_real(s3_52_real), .q_imag(s3_52_imag));
butterfly #(.IWIDTH(19)) bf_s3_25 (.x_real(s2_49_real_r), .x_imag(s2_49_imag_r), .y_real(s2_53_real_r), .y_imag(s2_53_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_49_real), .p_imag(s3_49_imag), .q_real(s3_53_real), .q_imag(s3_53_imag));
butterfly #(.IWIDTH(19)) bf_s3_26 (.x_real(s2_50_real_r), .x_imag(s2_50_imag_r), .y_real(s2_54_real_r), .y_imag(s2_54_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_50_real), .p_imag(s3_50_imag), .q_real(s3_54_real), .q_imag(s3_54_imag));
butterfly #(.IWIDTH(19)) bf_s3_27 (.x_real(s2_51_real_r), .x_imag(s2_51_imag_r), .y_real(s2_55_real_r), .y_imag(s2_55_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_51_real), .p_imag(s3_51_imag), .q_real(s3_55_real), .q_imag(s3_55_imag));
butterfly #(.IWIDTH(19)) bf_s3_28 (.x_real(s2_56_real_r), .x_imag(s2_56_imag_r), .y_real(s2_60_real_r), .y_imag(s2_60_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_56_real), .p_imag(s3_56_imag), .q_real(s3_60_real), .q_imag(s3_60_imag));
butterfly #(.IWIDTH(19)) bf_s3_29 (.x_real(s2_57_real_r), .x_imag(s2_57_imag_r), .y_real(s2_61_real_r), .y_imag(s2_61_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_57_real), .p_imag(s3_57_imag), .q_real(s3_61_real), .q_imag(s3_61_imag));
butterfly #(.IWIDTH(19)) bf_s3_30 (.x_real(s2_58_real_r), .x_imag(s2_58_imag_r), .y_real(s2_62_real_r), .y_imag(s2_62_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_58_real), .p_imag(s3_58_imag), .q_real(s3_62_real), .q_imag(s3_62_imag));
butterfly #(.IWIDTH(19)) bf_s3_31 (.x_real(s2_59_real_r), .x_imag(s2_59_imag_r), .y_real(s2_63_real_r), .y_imag(s2_63_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_59_real), .p_imag(s3_59_imag), .q_real(s3_63_real), .q_imag(s3_63_imag));
butterfly #(.IWIDTH(19)) bf_s3_32 (.x_real(s2_64_real_r), .x_imag(s2_64_imag_r), .y_real(s2_68_real_r), .y_imag(s2_68_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_64_real), .p_imag(s3_64_imag), .q_real(s3_68_real), .q_imag(s3_68_imag));
butterfly #(.IWIDTH(19)) bf_s3_33 (.x_real(s2_65_real_r), .x_imag(s2_65_imag_r), .y_real(s2_69_real_r), .y_imag(s2_69_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_65_real), .p_imag(s3_65_imag), .q_real(s3_69_real), .q_imag(s3_69_imag));
butterfly #(.IWIDTH(19)) bf_s3_34 (.x_real(s2_66_real_r), .x_imag(s2_66_imag_r), .y_real(s2_70_real_r), .y_imag(s2_70_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_66_real), .p_imag(s3_66_imag), .q_real(s3_70_real), .q_imag(s3_70_imag));
butterfly #(.IWIDTH(19)) bf_s3_35 (.x_real(s2_67_real_r), .x_imag(s2_67_imag_r), .y_real(s2_71_real_r), .y_imag(s2_71_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_67_real), .p_imag(s3_67_imag), .q_real(s3_71_real), .q_imag(s3_71_imag));
butterfly #(.IWIDTH(19)) bf_s3_36 (.x_real(s2_72_real_r), .x_imag(s2_72_imag_r), .y_real(s2_76_real_r), .y_imag(s2_76_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_72_real), .p_imag(s3_72_imag), .q_real(s3_76_real), .q_imag(s3_76_imag));
butterfly #(.IWIDTH(19)) bf_s3_37 (.x_real(s2_73_real_r), .x_imag(s2_73_imag_r), .y_real(s2_77_real_r), .y_imag(s2_77_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_73_real), .p_imag(s3_73_imag), .q_real(s3_77_real), .q_imag(s3_77_imag));
butterfly #(.IWIDTH(19)) bf_s3_38 (.x_real(s2_74_real_r), .x_imag(s2_74_imag_r), .y_real(s2_78_real_r), .y_imag(s2_78_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_74_real), .p_imag(s3_74_imag), .q_real(s3_78_real), .q_imag(s3_78_imag));
butterfly #(.IWIDTH(19)) bf_s3_39 (.x_real(s2_75_real_r), .x_imag(s2_75_imag_r), .y_real(s2_79_real_r), .y_imag(s2_79_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_75_real), .p_imag(s3_75_imag), .q_real(s3_79_real), .q_imag(s3_79_imag));
butterfly #(.IWIDTH(19)) bf_s3_40 (.x_real(s2_80_real_r), .x_imag(s2_80_imag_r), .y_real(s2_84_real_r), .y_imag(s2_84_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_80_real), .p_imag(s3_80_imag), .q_real(s3_84_real), .q_imag(s3_84_imag));
butterfly #(.IWIDTH(19)) bf_s3_41 (.x_real(s2_81_real_r), .x_imag(s2_81_imag_r), .y_real(s2_85_real_r), .y_imag(s2_85_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_81_real), .p_imag(s3_81_imag), .q_real(s3_85_real), .q_imag(s3_85_imag));
butterfly #(.IWIDTH(19)) bf_s3_42 (.x_real(s2_82_real_r), .x_imag(s2_82_imag_r), .y_real(s2_86_real_r), .y_imag(s2_86_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_82_real), .p_imag(s3_82_imag), .q_real(s3_86_real), .q_imag(s3_86_imag));
butterfly #(.IWIDTH(19)) bf_s3_43 (.x_real(s2_83_real_r), .x_imag(s2_83_imag_r), .y_real(s2_87_real_r), .y_imag(s2_87_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_83_real), .p_imag(s3_83_imag), .q_real(s3_87_real), .q_imag(s3_87_imag));
butterfly #(.IWIDTH(19)) bf_s3_44 (.x_real(s2_88_real_r), .x_imag(s2_88_imag_r), .y_real(s2_92_real_r), .y_imag(s2_92_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_88_real), .p_imag(s3_88_imag), .q_real(s3_92_real), .q_imag(s3_92_imag));
butterfly #(.IWIDTH(19)) bf_s3_45 (.x_real(s2_89_real_r), .x_imag(s2_89_imag_r), .y_real(s2_93_real_r), .y_imag(s2_93_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_89_real), .p_imag(s3_89_imag), .q_real(s3_93_real), .q_imag(s3_93_imag));
butterfly #(.IWIDTH(19)) bf_s3_46 (.x_real(s2_90_real_r), .x_imag(s2_90_imag_r), .y_real(s2_94_real_r), .y_imag(s2_94_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_90_real), .p_imag(s3_90_imag), .q_real(s3_94_real), .q_imag(s3_94_imag));
butterfly #(.IWIDTH(19)) bf_s3_47 (.x_real(s2_91_real_r), .x_imag(s2_91_imag_r), .y_real(s2_95_real_r), .y_imag(s2_95_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_91_real), .p_imag(s3_91_imag), .q_real(s3_95_real), .q_imag(s3_95_imag));
butterfly #(.IWIDTH(19)) bf_s3_48 (.x_real(s2_96_real_r), .x_imag(s2_96_imag_r), .y_real(s2_100_real_r), .y_imag(s2_100_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_96_real), .p_imag(s3_96_imag), .q_real(s3_100_real), .q_imag(s3_100_imag));
butterfly #(.IWIDTH(19)) bf_s3_49 (.x_real(s2_97_real_r), .x_imag(s2_97_imag_r), .y_real(s2_101_real_r), .y_imag(s2_101_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_97_real), .p_imag(s3_97_imag), .q_real(s3_101_real), .q_imag(s3_101_imag));
butterfly #(.IWIDTH(19)) bf_s3_50 (.x_real(s2_98_real_r), .x_imag(s2_98_imag_r), .y_real(s2_102_real_r), .y_imag(s2_102_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_98_real), .p_imag(s3_98_imag), .q_real(s3_102_real), .q_imag(s3_102_imag));
butterfly #(.IWIDTH(19)) bf_s3_51 (.x_real(s2_99_real_r), .x_imag(s2_99_imag_r), .y_real(s2_103_real_r), .y_imag(s2_103_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_99_real), .p_imag(s3_99_imag), .q_real(s3_103_real), .q_imag(s3_103_imag));
butterfly #(.IWIDTH(19)) bf_s3_52 (.x_real(s2_104_real_r), .x_imag(s2_104_imag_r), .y_real(s2_108_real_r), .y_imag(s2_108_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_104_real), .p_imag(s3_104_imag), .q_real(s3_108_real), .q_imag(s3_108_imag));
butterfly #(.IWIDTH(19)) bf_s3_53 (.x_real(s2_105_real_r), .x_imag(s2_105_imag_r), .y_real(s2_109_real_r), .y_imag(s2_109_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_105_real), .p_imag(s3_105_imag), .q_real(s3_109_real), .q_imag(s3_109_imag));
butterfly #(.IWIDTH(19)) bf_s3_54 (.x_real(s2_106_real_r), .x_imag(s2_106_imag_r), .y_real(s2_110_real_r), .y_imag(s2_110_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_106_real), .p_imag(s3_106_imag), .q_real(s3_110_real), .q_imag(s3_110_imag));
butterfly #(.IWIDTH(19)) bf_s3_55 (.x_real(s2_107_real_r), .x_imag(s2_107_imag_r), .y_real(s2_111_real_r), .y_imag(s2_111_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_107_real), .p_imag(s3_107_imag), .q_real(s3_111_real), .q_imag(s3_111_imag));
butterfly #(.IWIDTH(19)) bf_s3_56 (.x_real(s2_112_real_r), .x_imag(s2_112_imag_r), .y_real(s2_116_real_r), .y_imag(s2_116_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_112_real), .p_imag(s3_112_imag), .q_real(s3_116_real), .q_imag(s3_116_imag));
butterfly #(.IWIDTH(19)) bf_s3_57 (.x_real(s2_113_real_r), .x_imag(s2_113_imag_r), .y_real(s2_117_real_r), .y_imag(s2_117_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_113_real), .p_imag(s3_113_imag), .q_real(s3_117_real), .q_imag(s3_117_imag));
butterfly #(.IWIDTH(19)) bf_s3_58 (.x_real(s2_114_real_r), .x_imag(s2_114_imag_r), .y_real(s2_118_real_r), .y_imag(s2_118_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_114_real), .p_imag(s3_114_imag), .q_real(s3_118_real), .q_imag(s3_118_imag));
butterfly #(.IWIDTH(19)) bf_s3_59 (.x_real(s2_115_real_r), .x_imag(s2_115_imag_r), .y_real(s2_119_real_r), .y_imag(s2_119_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_115_real), .p_imag(s3_115_imag), .q_real(s3_119_real), .q_imag(s3_119_imag));
butterfly #(.IWIDTH(19)) bf_s3_60 (.x_real(s2_120_real_r), .x_imag(s2_120_imag_r), .y_real(s2_124_real_r), .y_imag(s2_124_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s3_120_real), .p_imag(s3_120_imag), .q_real(s3_124_real), .q_imag(s3_124_imag));
butterfly #(.IWIDTH(19)) bf_s3_61 (.x_real(s2_121_real_r), .x_imag(s2_121_imag_r), .y_real(s2_125_real_r), .y_imag(s2_125_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s3_121_real), .p_imag(s3_121_imag), .q_real(s3_125_real), .q_imag(s3_125_imag));
butterfly #(.IWIDTH(19)) bf_s3_62 (.x_real(s2_122_real_r), .x_imag(s2_122_imag_r), .y_real(s2_126_real_r), .y_imag(s2_126_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s3_122_real), .p_imag(s3_122_imag), .q_real(s3_126_real), .q_imag(s3_126_imag));
butterfly #(.IWIDTH(19)) bf_s3_63 (.x_real(s2_123_real_r), .x_imag(s2_123_imag_r), .y_real(s2_127_real_r), .y_imag(s2_127_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s3_123_real), .p_imag(s3_123_imag), .q_real(s3_127_real), .q_imag(s3_127_imag));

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
reg signed [19:0] s3_32_real_r, s3_32_imag_r;
reg signed [19:0] s3_33_real_r, s3_33_imag_r;
reg signed [19:0] s3_34_real_r, s3_34_imag_r;
reg signed [19:0] s3_35_real_r, s3_35_imag_r;
reg signed [19:0] s3_36_real_r, s3_36_imag_r;
reg signed [19:0] s3_37_real_r, s3_37_imag_r;
reg signed [19:0] s3_38_real_r, s3_38_imag_r;
reg signed [19:0] s3_39_real_r, s3_39_imag_r;
reg signed [19:0] s3_40_real_r, s3_40_imag_r;
reg signed [19:0] s3_41_real_r, s3_41_imag_r;
reg signed [19:0] s3_42_real_r, s3_42_imag_r;
reg signed [19:0] s3_43_real_r, s3_43_imag_r;
reg signed [19:0] s3_44_real_r, s3_44_imag_r;
reg signed [19:0] s3_45_real_r, s3_45_imag_r;
reg signed [19:0] s3_46_real_r, s3_46_imag_r;
reg signed [19:0] s3_47_real_r, s3_47_imag_r;
reg signed [19:0] s3_48_real_r, s3_48_imag_r;
reg signed [19:0] s3_49_real_r, s3_49_imag_r;
reg signed [19:0] s3_50_real_r, s3_50_imag_r;
reg signed [19:0] s3_51_real_r, s3_51_imag_r;
reg signed [19:0] s3_52_real_r, s3_52_imag_r;
reg signed [19:0] s3_53_real_r, s3_53_imag_r;
reg signed [19:0] s3_54_real_r, s3_54_imag_r;
reg signed [19:0] s3_55_real_r, s3_55_imag_r;
reg signed [19:0] s3_56_real_r, s3_56_imag_r;
reg signed [19:0] s3_57_real_r, s3_57_imag_r;
reg signed [19:0] s3_58_real_r, s3_58_imag_r;
reg signed [19:0] s3_59_real_r, s3_59_imag_r;
reg signed [19:0] s3_60_real_r, s3_60_imag_r;
reg signed [19:0] s3_61_real_r, s3_61_imag_r;
reg signed [19:0] s3_62_real_r, s3_62_imag_r;
reg signed [19:0] s3_63_real_r, s3_63_imag_r;
reg signed [19:0] s3_64_real_r, s3_64_imag_r;
reg signed [19:0] s3_65_real_r, s3_65_imag_r;
reg signed [19:0] s3_66_real_r, s3_66_imag_r;
reg signed [19:0] s3_67_real_r, s3_67_imag_r;
reg signed [19:0] s3_68_real_r, s3_68_imag_r;
reg signed [19:0] s3_69_real_r, s3_69_imag_r;
reg signed [19:0] s3_70_real_r, s3_70_imag_r;
reg signed [19:0] s3_71_real_r, s3_71_imag_r;
reg signed [19:0] s3_72_real_r, s3_72_imag_r;
reg signed [19:0] s3_73_real_r, s3_73_imag_r;
reg signed [19:0] s3_74_real_r, s3_74_imag_r;
reg signed [19:0] s3_75_real_r, s3_75_imag_r;
reg signed [19:0] s3_76_real_r, s3_76_imag_r;
reg signed [19:0] s3_77_real_r, s3_77_imag_r;
reg signed [19:0] s3_78_real_r, s3_78_imag_r;
reg signed [19:0] s3_79_real_r, s3_79_imag_r;
reg signed [19:0] s3_80_real_r, s3_80_imag_r;
reg signed [19:0] s3_81_real_r, s3_81_imag_r;
reg signed [19:0] s3_82_real_r, s3_82_imag_r;
reg signed [19:0] s3_83_real_r, s3_83_imag_r;
reg signed [19:0] s3_84_real_r, s3_84_imag_r;
reg signed [19:0] s3_85_real_r, s3_85_imag_r;
reg signed [19:0] s3_86_real_r, s3_86_imag_r;
reg signed [19:0] s3_87_real_r, s3_87_imag_r;
reg signed [19:0] s3_88_real_r, s3_88_imag_r;
reg signed [19:0] s3_89_real_r, s3_89_imag_r;
reg signed [19:0] s3_90_real_r, s3_90_imag_r;
reg signed [19:0] s3_91_real_r, s3_91_imag_r;
reg signed [19:0] s3_92_real_r, s3_92_imag_r;
reg signed [19:0] s3_93_real_r, s3_93_imag_r;
reg signed [19:0] s3_94_real_r, s3_94_imag_r;
reg signed [19:0] s3_95_real_r, s3_95_imag_r;
reg signed [19:0] s3_96_real_r, s3_96_imag_r;
reg signed [19:0] s3_97_real_r, s3_97_imag_r;
reg signed [19:0] s3_98_real_r, s3_98_imag_r;
reg signed [19:0] s3_99_real_r, s3_99_imag_r;
reg signed [19:0] s3_100_real_r, s3_100_imag_r;
reg signed [19:0] s3_101_real_r, s3_101_imag_r;
reg signed [19:0] s3_102_real_r, s3_102_imag_r;
reg signed [19:0] s3_103_real_r, s3_103_imag_r;
reg signed [19:0] s3_104_real_r, s3_104_imag_r;
reg signed [19:0] s3_105_real_r, s3_105_imag_r;
reg signed [19:0] s3_106_real_r, s3_106_imag_r;
reg signed [19:0] s3_107_real_r, s3_107_imag_r;
reg signed [19:0] s3_108_real_r, s3_108_imag_r;
reg signed [19:0] s3_109_real_r, s3_109_imag_r;
reg signed [19:0] s3_110_real_r, s3_110_imag_r;
reg signed [19:0] s3_111_real_r, s3_111_imag_r;
reg signed [19:0] s3_112_real_r, s3_112_imag_r;
reg signed [19:0] s3_113_real_r, s3_113_imag_r;
reg signed [19:0] s3_114_real_r, s3_114_imag_r;
reg signed [19:0] s3_115_real_r, s3_115_imag_r;
reg signed [19:0] s3_116_real_r, s3_116_imag_r;
reg signed [19:0] s3_117_real_r, s3_117_imag_r;
reg signed [19:0] s3_118_real_r, s3_118_imag_r;
reg signed [19:0] s3_119_real_r, s3_119_imag_r;
reg signed [19:0] s3_120_real_r, s3_120_imag_r;
reg signed [19:0] s3_121_real_r, s3_121_imag_r;
reg signed [19:0] s3_122_real_r, s3_122_imag_r;
reg signed [19:0] s3_123_real_r, s3_123_imag_r;
reg signed [19:0] s3_124_real_r, s3_124_imag_r;
reg signed [19:0] s3_125_real_r, s3_125_imag_r;
reg signed [19:0] s3_126_real_r, s3_126_imag_r;
reg signed [19:0] s3_127_real_r, s3_127_imag_r;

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
        s3_32_real_r <= 20'd0;  s3_32_imag_r <= 20'd0;
        s3_33_real_r <= 20'd0;  s3_33_imag_r <= 20'd0;
        s3_34_real_r <= 20'd0;  s3_34_imag_r <= 20'd0;
        s3_35_real_r <= 20'd0;  s3_35_imag_r <= 20'd0;
        s3_36_real_r <= 20'd0;  s3_36_imag_r <= 20'd0;
        s3_37_real_r <= 20'd0;  s3_37_imag_r <= 20'd0;
        s3_38_real_r <= 20'd0;  s3_38_imag_r <= 20'd0;
        s3_39_real_r <= 20'd0;  s3_39_imag_r <= 20'd0;
        s3_40_real_r <= 20'd0;  s3_40_imag_r <= 20'd0;
        s3_41_real_r <= 20'd0;  s3_41_imag_r <= 20'd0;
        s3_42_real_r <= 20'd0;  s3_42_imag_r <= 20'd0;
        s3_43_real_r <= 20'd0;  s3_43_imag_r <= 20'd0;
        s3_44_real_r <= 20'd0;  s3_44_imag_r <= 20'd0;
        s3_45_real_r <= 20'd0;  s3_45_imag_r <= 20'd0;
        s3_46_real_r <= 20'd0;  s3_46_imag_r <= 20'd0;
        s3_47_real_r <= 20'd0;  s3_47_imag_r <= 20'd0;
        s3_48_real_r <= 20'd0;  s3_48_imag_r <= 20'd0;
        s3_49_real_r <= 20'd0;  s3_49_imag_r <= 20'd0;
        s3_50_real_r <= 20'd0;  s3_50_imag_r <= 20'd0;
        s3_51_real_r <= 20'd0;  s3_51_imag_r <= 20'd0;
        s3_52_real_r <= 20'd0;  s3_52_imag_r <= 20'd0;
        s3_53_real_r <= 20'd0;  s3_53_imag_r <= 20'd0;
        s3_54_real_r <= 20'd0;  s3_54_imag_r <= 20'd0;
        s3_55_real_r <= 20'd0;  s3_55_imag_r <= 20'd0;
        s3_56_real_r <= 20'd0;  s3_56_imag_r <= 20'd0;
        s3_57_real_r <= 20'd0;  s3_57_imag_r <= 20'd0;
        s3_58_real_r <= 20'd0;  s3_58_imag_r <= 20'd0;
        s3_59_real_r <= 20'd0;  s3_59_imag_r <= 20'd0;
        s3_60_real_r <= 20'd0;  s3_60_imag_r <= 20'd0;
        s3_61_real_r <= 20'd0;  s3_61_imag_r <= 20'd0;
        s3_62_real_r <= 20'd0;  s3_62_imag_r <= 20'd0;
        s3_63_real_r <= 20'd0;  s3_63_imag_r <= 20'd0;
        s3_64_real_r <= 20'd0;  s3_64_imag_r <= 20'd0;
        s3_65_real_r <= 20'd0;  s3_65_imag_r <= 20'd0;
        s3_66_real_r <= 20'd0;  s3_66_imag_r <= 20'd0;
        s3_67_real_r <= 20'd0;  s3_67_imag_r <= 20'd0;
        s3_68_real_r <= 20'd0;  s3_68_imag_r <= 20'd0;
        s3_69_real_r <= 20'd0;  s3_69_imag_r <= 20'd0;
        s3_70_real_r <= 20'd0;  s3_70_imag_r <= 20'd0;
        s3_71_real_r <= 20'd0;  s3_71_imag_r <= 20'd0;
        s3_72_real_r <= 20'd0;  s3_72_imag_r <= 20'd0;
        s3_73_real_r <= 20'd0;  s3_73_imag_r <= 20'd0;
        s3_74_real_r <= 20'd0;  s3_74_imag_r <= 20'd0;
        s3_75_real_r <= 20'd0;  s3_75_imag_r <= 20'd0;
        s3_76_real_r <= 20'd0;  s3_76_imag_r <= 20'd0;
        s3_77_real_r <= 20'd0;  s3_77_imag_r <= 20'd0;
        s3_78_real_r <= 20'd0;  s3_78_imag_r <= 20'd0;
        s3_79_real_r <= 20'd0;  s3_79_imag_r <= 20'd0;
        s3_80_real_r <= 20'd0;  s3_80_imag_r <= 20'd0;
        s3_81_real_r <= 20'd0;  s3_81_imag_r <= 20'd0;
        s3_82_real_r <= 20'd0;  s3_82_imag_r <= 20'd0;
        s3_83_real_r <= 20'd0;  s3_83_imag_r <= 20'd0;
        s3_84_real_r <= 20'd0;  s3_84_imag_r <= 20'd0;
        s3_85_real_r <= 20'd0;  s3_85_imag_r <= 20'd0;
        s3_86_real_r <= 20'd0;  s3_86_imag_r <= 20'd0;
        s3_87_real_r <= 20'd0;  s3_87_imag_r <= 20'd0;
        s3_88_real_r <= 20'd0;  s3_88_imag_r <= 20'd0;
        s3_89_real_r <= 20'd0;  s3_89_imag_r <= 20'd0;
        s3_90_real_r <= 20'd0;  s3_90_imag_r <= 20'd0;
        s3_91_real_r <= 20'd0;  s3_91_imag_r <= 20'd0;
        s3_92_real_r <= 20'd0;  s3_92_imag_r <= 20'd0;
        s3_93_real_r <= 20'd0;  s3_93_imag_r <= 20'd0;
        s3_94_real_r <= 20'd0;  s3_94_imag_r <= 20'd0;
        s3_95_real_r <= 20'd0;  s3_95_imag_r <= 20'd0;
        s3_96_real_r <= 20'd0;  s3_96_imag_r <= 20'd0;
        s3_97_real_r <= 20'd0;  s3_97_imag_r <= 20'd0;
        s3_98_real_r <= 20'd0;  s3_98_imag_r <= 20'd0;
        s3_99_real_r <= 20'd0;  s3_99_imag_r <= 20'd0;
        s3_100_real_r <= 20'd0;  s3_100_imag_r <= 20'd0;
        s3_101_real_r <= 20'd0;  s3_101_imag_r <= 20'd0;
        s3_102_real_r <= 20'd0;  s3_102_imag_r <= 20'd0;
        s3_103_real_r <= 20'd0;  s3_103_imag_r <= 20'd0;
        s3_104_real_r <= 20'd0;  s3_104_imag_r <= 20'd0;
        s3_105_real_r <= 20'd0;  s3_105_imag_r <= 20'd0;
        s3_106_real_r <= 20'd0;  s3_106_imag_r <= 20'd0;
        s3_107_real_r <= 20'd0;  s3_107_imag_r <= 20'd0;
        s3_108_real_r <= 20'd0;  s3_108_imag_r <= 20'd0;
        s3_109_real_r <= 20'd0;  s3_109_imag_r <= 20'd0;
        s3_110_real_r <= 20'd0;  s3_110_imag_r <= 20'd0;
        s3_111_real_r <= 20'd0;  s3_111_imag_r <= 20'd0;
        s3_112_real_r <= 20'd0;  s3_112_imag_r <= 20'd0;
        s3_113_real_r <= 20'd0;  s3_113_imag_r <= 20'd0;
        s3_114_real_r <= 20'd0;  s3_114_imag_r <= 20'd0;
        s3_115_real_r <= 20'd0;  s3_115_imag_r <= 20'd0;
        s3_116_real_r <= 20'd0;  s3_116_imag_r <= 20'd0;
        s3_117_real_r <= 20'd0;  s3_117_imag_r <= 20'd0;
        s3_118_real_r <= 20'd0;  s3_118_imag_r <= 20'd0;
        s3_119_real_r <= 20'd0;  s3_119_imag_r <= 20'd0;
        s3_120_real_r <= 20'd0;  s3_120_imag_r <= 20'd0;
        s3_121_real_r <= 20'd0;  s3_121_imag_r <= 20'd0;
        s3_122_real_r <= 20'd0;  s3_122_imag_r <= 20'd0;
        s3_123_real_r <= 20'd0;  s3_123_imag_r <= 20'd0;
        s3_124_real_r <= 20'd0;  s3_124_imag_r <= 20'd0;
        s3_125_real_r <= 20'd0;  s3_125_imag_r <= 20'd0;
        s3_126_real_r <= 20'd0;  s3_126_imag_r <= 20'd0;
        s3_127_real_r <= 20'd0;  s3_127_imag_r <= 20'd0;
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
        s3_32_real_r <= s3_32_real;  s3_32_imag_r <= s3_32_imag;
        s3_33_real_r <= s3_33_real;  s3_33_imag_r <= s3_33_imag;
        s3_34_real_r <= s3_34_real;  s3_34_imag_r <= s3_34_imag;
        s3_35_real_r <= s3_35_real;  s3_35_imag_r <= s3_35_imag;
        s3_36_real_r <= s3_36_real;  s3_36_imag_r <= s3_36_imag;
        s3_37_real_r <= s3_37_real;  s3_37_imag_r <= s3_37_imag;
        s3_38_real_r <= s3_38_real;  s3_38_imag_r <= s3_38_imag;
        s3_39_real_r <= s3_39_real;  s3_39_imag_r <= s3_39_imag;
        s3_40_real_r <= s3_40_real;  s3_40_imag_r <= s3_40_imag;
        s3_41_real_r <= s3_41_real;  s3_41_imag_r <= s3_41_imag;
        s3_42_real_r <= s3_42_real;  s3_42_imag_r <= s3_42_imag;
        s3_43_real_r <= s3_43_real;  s3_43_imag_r <= s3_43_imag;
        s3_44_real_r <= s3_44_real;  s3_44_imag_r <= s3_44_imag;
        s3_45_real_r <= s3_45_real;  s3_45_imag_r <= s3_45_imag;
        s3_46_real_r <= s3_46_real;  s3_46_imag_r <= s3_46_imag;
        s3_47_real_r <= s3_47_real;  s3_47_imag_r <= s3_47_imag;
        s3_48_real_r <= s3_48_real;  s3_48_imag_r <= s3_48_imag;
        s3_49_real_r <= s3_49_real;  s3_49_imag_r <= s3_49_imag;
        s3_50_real_r <= s3_50_real;  s3_50_imag_r <= s3_50_imag;
        s3_51_real_r <= s3_51_real;  s3_51_imag_r <= s3_51_imag;
        s3_52_real_r <= s3_52_real;  s3_52_imag_r <= s3_52_imag;
        s3_53_real_r <= s3_53_real;  s3_53_imag_r <= s3_53_imag;
        s3_54_real_r <= s3_54_real;  s3_54_imag_r <= s3_54_imag;
        s3_55_real_r <= s3_55_real;  s3_55_imag_r <= s3_55_imag;
        s3_56_real_r <= s3_56_real;  s3_56_imag_r <= s3_56_imag;
        s3_57_real_r <= s3_57_real;  s3_57_imag_r <= s3_57_imag;
        s3_58_real_r <= s3_58_real;  s3_58_imag_r <= s3_58_imag;
        s3_59_real_r <= s3_59_real;  s3_59_imag_r <= s3_59_imag;
        s3_60_real_r <= s3_60_real;  s3_60_imag_r <= s3_60_imag;
        s3_61_real_r <= s3_61_real;  s3_61_imag_r <= s3_61_imag;
        s3_62_real_r <= s3_62_real;  s3_62_imag_r <= s3_62_imag;
        s3_63_real_r <= s3_63_real;  s3_63_imag_r <= s3_63_imag;
        s3_64_real_r <= s3_64_real;  s3_64_imag_r <= s3_64_imag;
        s3_65_real_r <= s3_65_real;  s3_65_imag_r <= s3_65_imag;
        s3_66_real_r <= s3_66_real;  s3_66_imag_r <= s3_66_imag;
        s3_67_real_r <= s3_67_real;  s3_67_imag_r <= s3_67_imag;
        s3_68_real_r <= s3_68_real;  s3_68_imag_r <= s3_68_imag;
        s3_69_real_r <= s3_69_real;  s3_69_imag_r <= s3_69_imag;
        s3_70_real_r <= s3_70_real;  s3_70_imag_r <= s3_70_imag;
        s3_71_real_r <= s3_71_real;  s3_71_imag_r <= s3_71_imag;
        s3_72_real_r <= s3_72_real;  s3_72_imag_r <= s3_72_imag;
        s3_73_real_r <= s3_73_real;  s3_73_imag_r <= s3_73_imag;
        s3_74_real_r <= s3_74_real;  s3_74_imag_r <= s3_74_imag;
        s3_75_real_r <= s3_75_real;  s3_75_imag_r <= s3_75_imag;
        s3_76_real_r <= s3_76_real;  s3_76_imag_r <= s3_76_imag;
        s3_77_real_r <= s3_77_real;  s3_77_imag_r <= s3_77_imag;
        s3_78_real_r <= s3_78_real;  s3_78_imag_r <= s3_78_imag;
        s3_79_real_r <= s3_79_real;  s3_79_imag_r <= s3_79_imag;
        s3_80_real_r <= s3_80_real;  s3_80_imag_r <= s3_80_imag;
        s3_81_real_r <= s3_81_real;  s3_81_imag_r <= s3_81_imag;
        s3_82_real_r <= s3_82_real;  s3_82_imag_r <= s3_82_imag;
        s3_83_real_r <= s3_83_real;  s3_83_imag_r <= s3_83_imag;
        s3_84_real_r <= s3_84_real;  s3_84_imag_r <= s3_84_imag;
        s3_85_real_r <= s3_85_real;  s3_85_imag_r <= s3_85_imag;
        s3_86_real_r <= s3_86_real;  s3_86_imag_r <= s3_86_imag;
        s3_87_real_r <= s3_87_real;  s3_87_imag_r <= s3_87_imag;
        s3_88_real_r <= s3_88_real;  s3_88_imag_r <= s3_88_imag;
        s3_89_real_r <= s3_89_real;  s3_89_imag_r <= s3_89_imag;
        s3_90_real_r <= s3_90_real;  s3_90_imag_r <= s3_90_imag;
        s3_91_real_r <= s3_91_real;  s3_91_imag_r <= s3_91_imag;
        s3_92_real_r <= s3_92_real;  s3_92_imag_r <= s3_92_imag;
        s3_93_real_r <= s3_93_real;  s3_93_imag_r <= s3_93_imag;
        s3_94_real_r <= s3_94_real;  s3_94_imag_r <= s3_94_imag;
        s3_95_real_r <= s3_95_real;  s3_95_imag_r <= s3_95_imag;
        s3_96_real_r <= s3_96_real;  s3_96_imag_r <= s3_96_imag;
        s3_97_real_r <= s3_97_real;  s3_97_imag_r <= s3_97_imag;
        s3_98_real_r <= s3_98_real;  s3_98_imag_r <= s3_98_imag;
        s3_99_real_r <= s3_99_real;  s3_99_imag_r <= s3_99_imag;
        s3_100_real_r <= s3_100_real;  s3_100_imag_r <= s3_100_imag;
        s3_101_real_r <= s3_101_real;  s3_101_imag_r <= s3_101_imag;
        s3_102_real_r <= s3_102_real;  s3_102_imag_r <= s3_102_imag;
        s3_103_real_r <= s3_103_real;  s3_103_imag_r <= s3_103_imag;
        s3_104_real_r <= s3_104_real;  s3_104_imag_r <= s3_104_imag;
        s3_105_real_r <= s3_105_real;  s3_105_imag_r <= s3_105_imag;
        s3_106_real_r <= s3_106_real;  s3_106_imag_r <= s3_106_imag;
        s3_107_real_r <= s3_107_real;  s3_107_imag_r <= s3_107_imag;
        s3_108_real_r <= s3_108_real;  s3_108_imag_r <= s3_108_imag;
        s3_109_real_r <= s3_109_real;  s3_109_imag_r <= s3_109_imag;
        s3_110_real_r <= s3_110_real;  s3_110_imag_r <= s3_110_imag;
        s3_111_real_r <= s3_111_real;  s3_111_imag_r <= s3_111_imag;
        s3_112_real_r <= s3_112_real;  s3_112_imag_r <= s3_112_imag;
        s3_113_real_r <= s3_113_real;  s3_113_imag_r <= s3_113_imag;
        s3_114_real_r <= s3_114_real;  s3_114_imag_r <= s3_114_imag;
        s3_115_real_r <= s3_115_real;  s3_115_imag_r <= s3_115_imag;
        s3_116_real_r <= s3_116_real;  s3_116_imag_r <= s3_116_imag;
        s3_117_real_r <= s3_117_real;  s3_117_imag_r <= s3_117_imag;
        s3_118_real_r <= s3_118_real;  s3_118_imag_r <= s3_118_imag;
        s3_119_real_r <= s3_119_real;  s3_119_imag_r <= s3_119_imag;
        s3_120_real_r <= s3_120_real;  s3_120_imag_r <= s3_120_imag;
        s3_121_real_r <= s3_121_real;  s3_121_imag_r <= s3_121_imag;
        s3_122_real_r <= s3_122_real;  s3_122_imag_r <= s3_122_imag;
        s3_123_real_r <= s3_123_real;  s3_123_imag_r <= s3_123_imag;
        s3_124_real_r <= s3_124_real;  s3_124_imag_r <= s3_124_imag;
        s3_125_real_r <= s3_125_real;  s3_125_imag_r <= s3_125_imag;
        s3_126_real_r <= s3_126_real;  s3_126_imag_r <= s3_126_imag;
        s3_127_real_r <= s3_127_real;  s3_127_imag_r <= s3_127_imag;
    end
end

// ============================================================
// Stage 4: 64 butterflies, 20-bit input -> 21-bit output
// ============================================================
wire signed [20:0] s4_0_real,  s4_0_imag,  s4_1_real,  s4_1_imag,  s4_2_real,  s4_2_imag,  s4_3_real,  s4_3_imag,  
                   s4_4_real,  s4_4_imag,  s4_5_real,  s4_5_imag,  s4_6_real,  s4_6_imag,  s4_7_real,  s4_7_imag,  
                   s4_8_real,  s4_8_imag,  s4_9_real,  s4_9_imag,  s4_10_real,  s4_10_imag,  s4_11_real,  s4_11_imag,  
                   s4_12_real,  s4_12_imag,  s4_13_real,  s4_13_imag,  s4_14_real,  s4_14_imag,  s4_15_real,  s4_15_imag,  
                   s4_16_real,  s4_16_imag,  s4_17_real,  s4_17_imag,  s4_18_real,  s4_18_imag,  s4_19_real,  s4_19_imag,  
                   s4_20_real,  s4_20_imag,  s4_21_real,  s4_21_imag,  s4_22_real,  s4_22_imag,  s4_23_real,  s4_23_imag,  
                   s4_24_real,  s4_24_imag,  s4_25_real,  s4_25_imag,  s4_26_real,  s4_26_imag,  s4_27_real,  s4_27_imag,  
                   s4_28_real,  s4_28_imag,  s4_29_real,  s4_29_imag,  s4_30_real,  s4_30_imag,  s4_31_real,  s4_31_imag,  
                   s4_32_real,  s4_32_imag,  s4_33_real,  s4_33_imag,  s4_34_real,  s4_34_imag,  s4_35_real,  s4_35_imag,  
                   s4_36_real,  s4_36_imag,  s4_37_real,  s4_37_imag,  s4_38_real,  s4_38_imag,  s4_39_real,  s4_39_imag,  
                   s4_40_real,  s4_40_imag,  s4_41_real,  s4_41_imag,  s4_42_real,  s4_42_imag,  s4_43_real,  s4_43_imag,  
                   s4_44_real,  s4_44_imag,  s4_45_real,  s4_45_imag,  s4_46_real,  s4_46_imag,  s4_47_real,  s4_47_imag,  
                   s4_48_real,  s4_48_imag,  s4_49_real,  s4_49_imag,  s4_50_real,  s4_50_imag,  s4_51_real,  s4_51_imag,  
                   s4_52_real,  s4_52_imag,  s4_53_real,  s4_53_imag,  s4_54_real,  s4_54_imag,  s4_55_real,  s4_55_imag,  
                   s4_56_real,  s4_56_imag,  s4_57_real,  s4_57_imag,  s4_58_real,  s4_58_imag,  s4_59_real,  s4_59_imag,  
                   s4_60_real,  s4_60_imag,  s4_61_real,  s4_61_imag,  s4_62_real,  s4_62_imag,  s4_63_real,  s4_63_imag,  
                   s4_64_real,  s4_64_imag,  s4_65_real,  s4_65_imag,  s4_66_real,  s4_66_imag,  s4_67_real,  s4_67_imag,  
                   s4_68_real,  s4_68_imag,  s4_69_real,  s4_69_imag,  s4_70_real,  s4_70_imag,  s4_71_real,  s4_71_imag,  
                   s4_72_real,  s4_72_imag,  s4_73_real,  s4_73_imag,  s4_74_real,  s4_74_imag,  s4_75_real,  s4_75_imag,  
                   s4_76_real,  s4_76_imag,  s4_77_real,  s4_77_imag,  s4_78_real,  s4_78_imag,  s4_79_real,  s4_79_imag,  
                   s4_80_real,  s4_80_imag,  s4_81_real,  s4_81_imag,  s4_82_real,  s4_82_imag,  s4_83_real,  s4_83_imag,  
                   s4_84_real,  s4_84_imag,  s4_85_real,  s4_85_imag,  s4_86_real,  s4_86_imag,  s4_87_real,  s4_87_imag,  
                   s4_88_real,  s4_88_imag,  s4_89_real,  s4_89_imag,  s4_90_real,  s4_90_imag,  s4_91_real,  s4_91_imag,  
                   s4_92_real,  s4_92_imag,  s4_93_real,  s4_93_imag,  s4_94_real,  s4_94_imag,  s4_95_real,  s4_95_imag,  
                   s4_96_real,  s4_96_imag,  s4_97_real,  s4_97_imag,  s4_98_real,  s4_98_imag,  s4_99_real,  s4_99_imag,  
                   s4_100_real,  s4_100_imag,  s4_101_real,  s4_101_imag,  s4_102_real,  s4_102_imag,  s4_103_real,  s4_103_imag,  
                   s4_104_real,  s4_104_imag,  s4_105_real,  s4_105_imag,  s4_106_real,  s4_106_imag,  s4_107_real,  s4_107_imag,  
                   s4_108_real,  s4_108_imag,  s4_109_real,  s4_109_imag,  s4_110_real,  s4_110_imag,  s4_111_real,  s4_111_imag,  
                   s4_112_real,  s4_112_imag,  s4_113_real,  s4_113_imag,  s4_114_real,  s4_114_imag,  s4_115_real,  s4_115_imag,  
                   s4_116_real,  s4_116_imag,  s4_117_real,  s4_117_imag,  s4_118_real,  s4_118_imag,  s4_119_real,  s4_119_imag,  
                   s4_120_real,  s4_120_imag,  s4_121_real,  s4_121_imag,  s4_122_real,  s4_122_imag,  s4_123_real,  s4_123_imag,  
                   s4_124_real,  s4_124_imag,  s4_125_real,  s4_125_imag,  s4_126_real,  s4_126_imag,  s4_127_real,  s4_127_imag;

butterfly #(.IWIDTH(20)) bf_s4_0 (.x_real(s3_0_real_r), .x_imag(s3_0_imag_r), .y_real(s3_8_real_r), .y_imag(s3_8_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s4_0_real), .p_imag(s4_0_imag), .q_real(s4_8_real), .q_imag(s4_8_imag));
butterfly #(.IWIDTH(20)) bf_s4_1 (.x_real(s3_1_real_r), .x_imag(s3_1_imag_r), .y_real(s3_9_real_r), .y_imag(s3_9_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s4_1_real), .p_imag(s4_1_imag), .q_real(s4_9_real), .q_imag(s4_9_imag));
butterfly #(.IWIDTH(20)) bf_s4_2 (.x_real(s3_2_real_r), .x_imag(s3_2_imag_r), .y_real(s3_10_real_r), .y_imag(s3_10_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s4_2_real), .p_imag(s4_2_imag), .q_real(s4_10_real), .q_imag(s4_10_imag));
butterfly #(.IWIDTH(20)) bf_s4_3 (.x_real(s3_3_real_r), .x_imag(s3_3_imag_r), .y_real(s3_11_real_r), .y_imag(s3_11_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s4_3_real), .p_imag(s4_3_imag), .q_real(s4_11_real), .q_imag(s4_11_imag));
butterfly #(.IWIDTH(20)) bf_s4_4 (.x_real(s3_4_real_r), .x_imag(s3_4_imag_r), .y_real(s3_12_real_r), .y_imag(s3_12_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s4_4_real), .p_imag(s4_4_imag), .q_real(s4_12_real), .q_imag(s4_12_imag));
butterfly #(.IWIDTH(20)) bf_s4_5 (.x_real(s3_5_real_r), .x_imag(s3_5_imag_r), .y_real(s3_13_real_r), .y_imag(s3_13_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s4_5_real), .p_imag(s4_5_imag), .q_real(s4_13_real), .q_imag(s4_13_imag));
butterfly #(.IWIDTH(20)) bf_s4_6 (.x_real(s3_6_real_r), .x_imag(s3_6_imag_r), .y_real(s3_14_real_r), .y_imag(s3_14_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s4_6_real), .p_imag(s4_6_imag), .q_real(s4_14_real), .q_imag(s4_14_imag));
butterfly #(.IWIDTH(20)) bf_s4_7 (.x_real(s3_7_real_r), .x_imag(s3_7_imag_r), .y_real(s3_15_real_r), .y_imag(s3_15_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s4_7_real), .p_imag(s4_7_imag), .q_real(s4_15_real), .q_imag(s4_15_imag));
butterfly #(.IWIDTH(20)) bf_s4_8 (.x_real(s3_16_real_r), .x_imag(s3_16_imag_r), .y_real(s3_24_real_r), .y_imag(s3_24_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s4_16_real), .p_imag(s4_16_imag), .q_real(s4_24_real), .q_imag(s4_24_imag));
butterfly #(.IWIDTH(20)) bf_s4_9 (.x_real(s3_17_real_r), .x_imag(s3_17_imag_r), .y_real(s3_25_real_r), .y_imag(s3_25_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s4_17_real), .p_imag(s4_17_imag), .q_real(s4_25_real), .q_imag(s4_25_imag));
butterfly #(.IWIDTH(20)) bf_s4_10 (.x_real(s3_18_real_r), .x_imag(s3_18_imag_r), .y_real(s3_26_real_r), .y_imag(s3_26_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s4_18_real), .p_imag(s4_18_imag), .q_real(s4_26_real), .q_imag(s4_26_imag));
butterfly #(.IWIDTH(20)) bf_s4_11 (.x_real(s3_19_real_r), .x_imag(s3_19_imag_r), .y_real(s3_27_real_r), .y_imag(s3_27_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s4_19_real), .p_imag(s4_19_imag), .q_real(s4_27_real), .q_imag(s4_27_imag));
butterfly #(.IWIDTH(20)) bf_s4_12 (.x_real(s3_20_real_r), .x_imag(s3_20_imag_r), .y_real(s3_28_real_r), .y_imag(s3_28_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s4_20_real), .p_imag(s4_20_imag), .q_real(s4_28_real), .q_imag(s4_28_imag));
butterfly #(.IWIDTH(20)) bf_s4_13 (.x_real(s3_21_real_r), .x_imag(s3_21_imag_r), .y_real(s3_29_real_r), .y_imag(s3_29_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s4_21_real), .p_imag(s4_21_imag), .q_real(s4_29_real), .q_imag(s4_29_imag));
butterfly #(.IWIDTH(20)) bf_s4_14 (.x_real(s3_22_real_r), .x_imag(s3_22_imag_r), .y_real(s3_30_real_r), .y_imag(s3_30_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s4_22_real), .p_imag(s4_22_imag), .q_real(s4_30_real), .q_imag(s4_30_imag));
butterfly #(.IWIDTH(20)) bf_s4_15 (.x_real(s3_23_real_r), .x_imag(s3_23_imag_r), .y_real(s3_31_real_r), .y_imag(s3_31_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s4_23_real), .p_imag(s4_23_imag), .q_real(s4_31_real), .q_imag(s4_31_imag));
butterfly #(.IWIDTH(20)) bf_s4_16 (.x_real(s3_32_real_r), .x_imag(s3_32_imag_r), .y_real(s3_40_real_r), .y_imag(s3_40_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s4_32_real), .p_imag(s4_32_imag), .q_real(s4_40_real), .q_imag(s4_40_imag));
butterfly #(.IWIDTH(20)) bf_s4_17 (.x_real(s3_33_real_r), .x_imag(s3_33_imag_r), .y_real(s3_41_real_r), .y_imag(s3_41_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s4_33_real), .p_imag(s4_33_imag), .q_real(s4_41_real), .q_imag(s4_41_imag));
butterfly #(.IWIDTH(20)) bf_s4_18 (.x_real(s3_34_real_r), .x_imag(s3_34_imag_r), .y_real(s3_42_real_r), .y_imag(s3_42_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s4_34_real), .p_imag(s4_34_imag), .q_real(s4_42_real), .q_imag(s4_42_imag));
butterfly #(.IWIDTH(20)) bf_s4_19 (.x_real(s3_35_real_r), .x_imag(s3_35_imag_r), .y_real(s3_43_real_r), .y_imag(s3_43_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s4_35_real), .p_imag(s4_35_imag), .q_real(s4_43_real), .q_imag(s4_43_imag));
butterfly #(.IWIDTH(20)) bf_s4_20 (.x_real(s3_36_real_r), .x_imag(s3_36_imag_r), .y_real(s3_44_real_r), .y_imag(s3_44_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s4_36_real), .p_imag(s4_36_imag), .q_real(s4_44_real), .q_imag(s4_44_imag));
butterfly #(.IWIDTH(20)) bf_s4_21 (.x_real(s3_37_real_r), .x_imag(s3_37_imag_r), .y_real(s3_45_real_r), .y_imag(s3_45_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s4_37_real), .p_imag(s4_37_imag), .q_real(s4_45_real), .q_imag(s4_45_imag));
butterfly #(.IWIDTH(20)) bf_s4_22 (.x_real(s3_38_real_r), .x_imag(s3_38_imag_r), .y_real(s3_46_real_r), .y_imag(s3_46_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s4_38_real), .p_imag(s4_38_imag), .q_real(s4_46_real), .q_imag(s4_46_imag));
butterfly #(.IWIDTH(20)) bf_s4_23 (.x_real(s3_39_real_r), .x_imag(s3_39_imag_r), .y_real(s3_47_real_r), .y_imag(s3_47_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s4_39_real), .p_imag(s4_39_imag), .q_real(s4_47_real), .q_imag(s4_47_imag));
butterfly #(.IWIDTH(20)) bf_s4_24 (.x_real(s3_48_real_r), .x_imag(s3_48_imag_r), .y_real(s3_56_real_r), .y_imag(s3_56_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s4_48_real), .p_imag(s4_48_imag), .q_real(s4_56_real), .q_imag(s4_56_imag));
butterfly #(.IWIDTH(20)) bf_s4_25 (.x_real(s3_49_real_r), .x_imag(s3_49_imag_r), .y_real(s3_57_real_r), .y_imag(s3_57_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s4_49_real), .p_imag(s4_49_imag), .q_real(s4_57_real), .q_imag(s4_57_imag));
butterfly #(.IWIDTH(20)) bf_s4_26 (.x_real(s3_50_real_r), .x_imag(s3_50_imag_r), .y_real(s3_58_real_r), .y_imag(s3_58_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s4_50_real), .p_imag(s4_50_imag), .q_real(s4_58_real), .q_imag(s4_58_imag));
butterfly #(.IWIDTH(20)) bf_s4_27 (.x_real(s3_51_real_r), .x_imag(s3_51_imag_r), .y_real(s3_59_real_r), .y_imag(s3_59_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s4_51_real), .p_imag(s4_51_imag), .q_real(s4_59_real), .q_imag(s4_59_imag));
butterfly #(.IWIDTH(20)) bf_s4_28 (.x_real(s3_52_real_r), .x_imag(s3_52_imag_r), .y_real(s3_60_real_r), .y_imag(s3_60_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s4_52_real), .p_imag(s4_52_imag), .q_real(s4_60_real), .q_imag(s4_60_imag));
butterfly #(.IWIDTH(20)) bf_s4_29 (.x_real(s3_53_real_r), .x_imag(s3_53_imag_r), .y_real(s3_61_real_r), .y_imag(s3_61_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s4_53_real), .p_imag(s4_53_imag), .q_real(s4_61_real), .q_imag(s4_61_imag));
butterfly #(.IWIDTH(20)) bf_s4_30 (.x_real(s3_54_real_r), .x_imag(s3_54_imag_r), .y_real(s3_62_real_r), .y_imag(s3_62_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s4_54_real), .p_imag(s4_54_imag), .q_real(s4_62_real), .q_imag(s4_62_imag));
butterfly #(.IWIDTH(20)) bf_s4_31 (.x_real(s3_55_real_r), .x_imag(s3_55_imag_r), .y_real(s3_63_real_r), .y_imag(s3_63_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s4_55_real), .p_imag(s4_55_imag), .q_real(s4_63_real), .q_imag(s4_63_imag));
butterfly #(.IWIDTH(20)) bf_s4_32 (.x_real(s3_64_real_r), .x_imag(s3_64_imag_r), .y_real(s3_72_real_r), .y_imag(s3_72_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s4_64_real), .p_imag(s4_64_imag), .q_real(s4_72_real), .q_imag(s4_72_imag));
butterfly #(.IWIDTH(20)) bf_s4_33 (.x_real(s3_65_real_r), .x_imag(s3_65_imag_r), .y_real(s3_73_real_r), .y_imag(s3_73_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s4_65_real), .p_imag(s4_65_imag), .q_real(s4_73_real), .q_imag(s4_73_imag));
butterfly #(.IWIDTH(20)) bf_s4_34 (.x_real(s3_66_real_r), .x_imag(s3_66_imag_r), .y_real(s3_74_real_r), .y_imag(s3_74_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s4_66_real), .p_imag(s4_66_imag), .q_real(s4_74_real), .q_imag(s4_74_imag));
butterfly #(.IWIDTH(20)) bf_s4_35 (.x_real(s3_67_real_r), .x_imag(s3_67_imag_r), .y_real(s3_75_real_r), .y_imag(s3_75_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s4_67_real), .p_imag(s4_67_imag), .q_real(s4_75_real), .q_imag(s4_75_imag));
butterfly #(.IWIDTH(20)) bf_s4_36 (.x_real(s3_68_real_r), .x_imag(s3_68_imag_r), .y_real(s3_76_real_r), .y_imag(s3_76_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s4_68_real), .p_imag(s4_68_imag), .q_real(s4_76_real), .q_imag(s4_76_imag));
butterfly #(.IWIDTH(20)) bf_s4_37 (.x_real(s3_69_real_r), .x_imag(s3_69_imag_r), .y_real(s3_77_real_r), .y_imag(s3_77_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s4_69_real), .p_imag(s4_69_imag), .q_real(s4_77_real), .q_imag(s4_77_imag));
butterfly #(.IWIDTH(20)) bf_s4_38 (.x_real(s3_70_real_r), .x_imag(s3_70_imag_r), .y_real(s3_78_real_r), .y_imag(s3_78_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s4_70_real), .p_imag(s4_70_imag), .q_real(s4_78_real), .q_imag(s4_78_imag));
butterfly #(.IWIDTH(20)) bf_s4_39 (.x_real(s3_71_real_r), .x_imag(s3_71_imag_r), .y_real(s3_79_real_r), .y_imag(s3_79_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s4_71_real), .p_imag(s4_71_imag), .q_real(s4_79_real), .q_imag(s4_79_imag));
butterfly #(.IWIDTH(20)) bf_s4_40 (.x_real(s3_80_real_r), .x_imag(s3_80_imag_r), .y_real(s3_88_real_r), .y_imag(s3_88_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s4_80_real), .p_imag(s4_80_imag), .q_real(s4_88_real), .q_imag(s4_88_imag));
butterfly #(.IWIDTH(20)) bf_s4_41 (.x_real(s3_81_real_r), .x_imag(s3_81_imag_r), .y_real(s3_89_real_r), .y_imag(s3_89_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s4_81_real), .p_imag(s4_81_imag), .q_real(s4_89_real), .q_imag(s4_89_imag));
butterfly #(.IWIDTH(20)) bf_s4_42 (.x_real(s3_82_real_r), .x_imag(s3_82_imag_r), .y_real(s3_90_real_r), .y_imag(s3_90_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s4_82_real), .p_imag(s4_82_imag), .q_real(s4_90_real), .q_imag(s4_90_imag));
butterfly #(.IWIDTH(20)) bf_s4_43 (.x_real(s3_83_real_r), .x_imag(s3_83_imag_r), .y_real(s3_91_real_r), .y_imag(s3_91_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s4_83_real), .p_imag(s4_83_imag), .q_real(s4_91_real), .q_imag(s4_91_imag));
butterfly #(.IWIDTH(20)) bf_s4_44 (.x_real(s3_84_real_r), .x_imag(s3_84_imag_r), .y_real(s3_92_real_r), .y_imag(s3_92_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s4_84_real), .p_imag(s4_84_imag), .q_real(s4_92_real), .q_imag(s4_92_imag));
butterfly #(.IWIDTH(20)) bf_s4_45 (.x_real(s3_85_real_r), .x_imag(s3_85_imag_r), .y_real(s3_93_real_r), .y_imag(s3_93_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s4_85_real), .p_imag(s4_85_imag), .q_real(s4_93_real), .q_imag(s4_93_imag));
butterfly #(.IWIDTH(20)) bf_s4_46 (.x_real(s3_86_real_r), .x_imag(s3_86_imag_r), .y_real(s3_94_real_r), .y_imag(s3_94_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s4_86_real), .p_imag(s4_86_imag), .q_real(s4_94_real), .q_imag(s4_94_imag));
butterfly #(.IWIDTH(20)) bf_s4_47 (.x_real(s3_87_real_r), .x_imag(s3_87_imag_r), .y_real(s3_95_real_r), .y_imag(s3_95_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s4_87_real), .p_imag(s4_87_imag), .q_real(s4_95_real), .q_imag(s4_95_imag));
butterfly #(.IWIDTH(20)) bf_s4_48 (.x_real(s3_96_real_r), .x_imag(s3_96_imag_r), .y_real(s3_104_real_r), .y_imag(s3_104_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s4_96_real), .p_imag(s4_96_imag), .q_real(s4_104_real), .q_imag(s4_104_imag));
butterfly #(.IWIDTH(20)) bf_s4_49 (.x_real(s3_97_real_r), .x_imag(s3_97_imag_r), .y_real(s3_105_real_r), .y_imag(s3_105_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s4_97_real), .p_imag(s4_97_imag), .q_real(s4_105_real), .q_imag(s4_105_imag));
butterfly #(.IWIDTH(20)) bf_s4_50 (.x_real(s3_98_real_r), .x_imag(s3_98_imag_r), .y_real(s3_106_real_r), .y_imag(s3_106_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s4_98_real), .p_imag(s4_98_imag), .q_real(s4_106_real), .q_imag(s4_106_imag));
butterfly #(.IWIDTH(20)) bf_s4_51 (.x_real(s3_99_real_r), .x_imag(s3_99_imag_r), .y_real(s3_107_real_r), .y_imag(s3_107_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s4_99_real), .p_imag(s4_99_imag), .q_real(s4_107_real), .q_imag(s4_107_imag));
butterfly #(.IWIDTH(20)) bf_s4_52 (.x_real(s3_100_real_r), .x_imag(s3_100_imag_r), .y_real(s3_108_real_r), .y_imag(s3_108_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s4_100_real), .p_imag(s4_100_imag), .q_real(s4_108_real), .q_imag(s4_108_imag));
butterfly #(.IWIDTH(20)) bf_s4_53 (.x_real(s3_101_real_r), .x_imag(s3_101_imag_r), .y_real(s3_109_real_r), .y_imag(s3_109_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s4_101_real), .p_imag(s4_101_imag), .q_real(s4_109_real), .q_imag(s4_109_imag));
butterfly #(.IWIDTH(20)) bf_s4_54 (.x_real(s3_102_real_r), .x_imag(s3_102_imag_r), .y_real(s3_110_real_r), .y_imag(s3_110_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s4_102_real), .p_imag(s4_102_imag), .q_real(s4_110_real), .q_imag(s4_110_imag));
butterfly #(.IWIDTH(20)) bf_s4_55 (.x_real(s3_103_real_r), .x_imag(s3_103_imag_r), .y_real(s3_111_real_r), .y_imag(s3_111_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s4_103_real), .p_imag(s4_103_imag), .q_real(s4_111_real), .q_imag(s4_111_imag));
butterfly #(.IWIDTH(20)) bf_s4_56 (.x_real(s3_112_real_r), .x_imag(s3_112_imag_r), .y_real(s3_120_real_r), .y_imag(s3_120_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s4_112_real), .p_imag(s4_112_imag), .q_real(s4_120_real), .q_imag(s4_120_imag));
butterfly #(.IWIDTH(20)) bf_s4_57 (.x_real(s3_113_real_r), .x_imag(s3_113_imag_r), .y_real(s3_121_real_r), .y_imag(s3_121_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s4_113_real), .p_imag(s4_113_imag), .q_real(s4_121_real), .q_imag(s4_121_imag));
butterfly #(.IWIDTH(20)) bf_s4_58 (.x_real(s3_114_real_r), .x_imag(s3_114_imag_r), .y_real(s3_122_real_r), .y_imag(s3_122_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s4_114_real), .p_imag(s4_114_imag), .q_real(s4_122_real), .q_imag(s4_122_imag));
butterfly #(.IWIDTH(20)) bf_s4_59 (.x_real(s3_115_real_r), .x_imag(s3_115_imag_r), .y_real(s3_123_real_r), .y_imag(s3_123_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s4_115_real), .p_imag(s4_115_imag), .q_real(s4_123_real), .q_imag(s4_123_imag));
butterfly #(.IWIDTH(20)) bf_s4_60 (.x_real(s3_116_real_r), .x_imag(s3_116_imag_r), .y_real(s3_124_real_r), .y_imag(s3_124_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s4_116_real), .p_imag(s4_116_imag), .q_real(s4_124_real), .q_imag(s4_124_imag));
butterfly #(.IWIDTH(20)) bf_s4_61 (.x_real(s3_117_real_r), .x_imag(s3_117_imag_r), .y_real(s3_125_real_r), .y_imag(s3_125_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s4_117_real), .p_imag(s4_117_imag), .q_real(s4_125_real), .q_imag(s4_125_imag));
butterfly #(.IWIDTH(20)) bf_s4_62 (.x_real(s3_118_real_r), .x_imag(s3_118_imag_r), .y_real(s3_126_real_r), .y_imag(s3_126_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s4_118_real), .p_imag(s4_118_imag), .q_real(s4_126_real), .q_imag(s4_126_imag));
butterfly #(.IWIDTH(20)) bf_s4_63 (.x_real(s3_119_real_r), .x_imag(s3_119_imag_r), .y_real(s3_127_real_r), .y_imag(s3_127_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s4_119_real), .p_imag(s4_119_imag), .q_real(s4_127_real), .q_imag(s4_127_imag));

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
reg signed [20:0] s4_32_real_r, s4_32_imag_r;
reg signed [20:0] s4_33_real_r, s4_33_imag_r;
reg signed [20:0] s4_34_real_r, s4_34_imag_r;
reg signed [20:0] s4_35_real_r, s4_35_imag_r;
reg signed [20:0] s4_36_real_r, s4_36_imag_r;
reg signed [20:0] s4_37_real_r, s4_37_imag_r;
reg signed [20:0] s4_38_real_r, s4_38_imag_r;
reg signed [20:0] s4_39_real_r, s4_39_imag_r;
reg signed [20:0] s4_40_real_r, s4_40_imag_r;
reg signed [20:0] s4_41_real_r, s4_41_imag_r;
reg signed [20:0] s4_42_real_r, s4_42_imag_r;
reg signed [20:0] s4_43_real_r, s4_43_imag_r;
reg signed [20:0] s4_44_real_r, s4_44_imag_r;
reg signed [20:0] s4_45_real_r, s4_45_imag_r;
reg signed [20:0] s4_46_real_r, s4_46_imag_r;
reg signed [20:0] s4_47_real_r, s4_47_imag_r;
reg signed [20:0] s4_48_real_r, s4_48_imag_r;
reg signed [20:0] s4_49_real_r, s4_49_imag_r;
reg signed [20:0] s4_50_real_r, s4_50_imag_r;
reg signed [20:0] s4_51_real_r, s4_51_imag_r;
reg signed [20:0] s4_52_real_r, s4_52_imag_r;
reg signed [20:0] s4_53_real_r, s4_53_imag_r;
reg signed [20:0] s4_54_real_r, s4_54_imag_r;
reg signed [20:0] s4_55_real_r, s4_55_imag_r;
reg signed [20:0] s4_56_real_r, s4_56_imag_r;
reg signed [20:0] s4_57_real_r, s4_57_imag_r;
reg signed [20:0] s4_58_real_r, s4_58_imag_r;
reg signed [20:0] s4_59_real_r, s4_59_imag_r;
reg signed [20:0] s4_60_real_r, s4_60_imag_r;
reg signed [20:0] s4_61_real_r, s4_61_imag_r;
reg signed [20:0] s4_62_real_r, s4_62_imag_r;
reg signed [20:0] s4_63_real_r, s4_63_imag_r;
reg signed [20:0] s4_64_real_r, s4_64_imag_r;
reg signed [20:0] s4_65_real_r, s4_65_imag_r;
reg signed [20:0] s4_66_real_r, s4_66_imag_r;
reg signed [20:0] s4_67_real_r, s4_67_imag_r;
reg signed [20:0] s4_68_real_r, s4_68_imag_r;
reg signed [20:0] s4_69_real_r, s4_69_imag_r;
reg signed [20:0] s4_70_real_r, s4_70_imag_r;
reg signed [20:0] s4_71_real_r, s4_71_imag_r;
reg signed [20:0] s4_72_real_r, s4_72_imag_r;
reg signed [20:0] s4_73_real_r, s4_73_imag_r;
reg signed [20:0] s4_74_real_r, s4_74_imag_r;
reg signed [20:0] s4_75_real_r, s4_75_imag_r;
reg signed [20:0] s4_76_real_r, s4_76_imag_r;
reg signed [20:0] s4_77_real_r, s4_77_imag_r;
reg signed [20:0] s4_78_real_r, s4_78_imag_r;
reg signed [20:0] s4_79_real_r, s4_79_imag_r;
reg signed [20:0] s4_80_real_r, s4_80_imag_r;
reg signed [20:0] s4_81_real_r, s4_81_imag_r;
reg signed [20:0] s4_82_real_r, s4_82_imag_r;
reg signed [20:0] s4_83_real_r, s4_83_imag_r;
reg signed [20:0] s4_84_real_r, s4_84_imag_r;
reg signed [20:0] s4_85_real_r, s4_85_imag_r;
reg signed [20:0] s4_86_real_r, s4_86_imag_r;
reg signed [20:0] s4_87_real_r, s4_87_imag_r;
reg signed [20:0] s4_88_real_r, s4_88_imag_r;
reg signed [20:0] s4_89_real_r, s4_89_imag_r;
reg signed [20:0] s4_90_real_r, s4_90_imag_r;
reg signed [20:0] s4_91_real_r, s4_91_imag_r;
reg signed [20:0] s4_92_real_r, s4_92_imag_r;
reg signed [20:0] s4_93_real_r, s4_93_imag_r;
reg signed [20:0] s4_94_real_r, s4_94_imag_r;
reg signed [20:0] s4_95_real_r, s4_95_imag_r;
reg signed [20:0] s4_96_real_r, s4_96_imag_r;
reg signed [20:0] s4_97_real_r, s4_97_imag_r;
reg signed [20:0] s4_98_real_r, s4_98_imag_r;
reg signed [20:0] s4_99_real_r, s4_99_imag_r;
reg signed [20:0] s4_100_real_r, s4_100_imag_r;
reg signed [20:0] s4_101_real_r, s4_101_imag_r;
reg signed [20:0] s4_102_real_r, s4_102_imag_r;
reg signed [20:0] s4_103_real_r, s4_103_imag_r;
reg signed [20:0] s4_104_real_r, s4_104_imag_r;
reg signed [20:0] s4_105_real_r, s4_105_imag_r;
reg signed [20:0] s4_106_real_r, s4_106_imag_r;
reg signed [20:0] s4_107_real_r, s4_107_imag_r;
reg signed [20:0] s4_108_real_r, s4_108_imag_r;
reg signed [20:0] s4_109_real_r, s4_109_imag_r;
reg signed [20:0] s4_110_real_r, s4_110_imag_r;
reg signed [20:0] s4_111_real_r, s4_111_imag_r;
reg signed [20:0] s4_112_real_r, s4_112_imag_r;
reg signed [20:0] s4_113_real_r, s4_113_imag_r;
reg signed [20:0] s4_114_real_r, s4_114_imag_r;
reg signed [20:0] s4_115_real_r, s4_115_imag_r;
reg signed [20:0] s4_116_real_r, s4_116_imag_r;
reg signed [20:0] s4_117_real_r, s4_117_imag_r;
reg signed [20:0] s4_118_real_r, s4_118_imag_r;
reg signed [20:0] s4_119_real_r, s4_119_imag_r;
reg signed [20:0] s4_120_real_r, s4_120_imag_r;
reg signed [20:0] s4_121_real_r, s4_121_imag_r;
reg signed [20:0] s4_122_real_r, s4_122_imag_r;
reg signed [20:0] s4_123_real_r, s4_123_imag_r;
reg signed [20:0] s4_124_real_r, s4_124_imag_r;
reg signed [20:0] s4_125_real_r, s4_125_imag_r;
reg signed [20:0] s4_126_real_r, s4_126_imag_r;
reg signed [20:0] s4_127_real_r, s4_127_imag_r;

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
        s4_32_real_r <= 21'd0;  s4_32_imag_r <= 21'd0;
        s4_33_real_r <= 21'd0;  s4_33_imag_r <= 21'd0;
        s4_34_real_r <= 21'd0;  s4_34_imag_r <= 21'd0;
        s4_35_real_r <= 21'd0;  s4_35_imag_r <= 21'd0;
        s4_36_real_r <= 21'd0;  s4_36_imag_r <= 21'd0;
        s4_37_real_r <= 21'd0;  s4_37_imag_r <= 21'd0;
        s4_38_real_r <= 21'd0;  s4_38_imag_r <= 21'd0;
        s4_39_real_r <= 21'd0;  s4_39_imag_r <= 21'd0;
        s4_40_real_r <= 21'd0;  s4_40_imag_r <= 21'd0;
        s4_41_real_r <= 21'd0;  s4_41_imag_r <= 21'd0;
        s4_42_real_r <= 21'd0;  s4_42_imag_r <= 21'd0;
        s4_43_real_r <= 21'd0;  s4_43_imag_r <= 21'd0;
        s4_44_real_r <= 21'd0;  s4_44_imag_r <= 21'd0;
        s4_45_real_r <= 21'd0;  s4_45_imag_r <= 21'd0;
        s4_46_real_r <= 21'd0;  s4_46_imag_r <= 21'd0;
        s4_47_real_r <= 21'd0;  s4_47_imag_r <= 21'd0;
        s4_48_real_r <= 21'd0;  s4_48_imag_r <= 21'd0;
        s4_49_real_r <= 21'd0;  s4_49_imag_r <= 21'd0;
        s4_50_real_r <= 21'd0;  s4_50_imag_r <= 21'd0;
        s4_51_real_r <= 21'd0;  s4_51_imag_r <= 21'd0;
        s4_52_real_r <= 21'd0;  s4_52_imag_r <= 21'd0;
        s4_53_real_r <= 21'd0;  s4_53_imag_r <= 21'd0;
        s4_54_real_r <= 21'd0;  s4_54_imag_r <= 21'd0;
        s4_55_real_r <= 21'd0;  s4_55_imag_r <= 21'd0;
        s4_56_real_r <= 21'd0;  s4_56_imag_r <= 21'd0;
        s4_57_real_r <= 21'd0;  s4_57_imag_r <= 21'd0;
        s4_58_real_r <= 21'd0;  s4_58_imag_r <= 21'd0;
        s4_59_real_r <= 21'd0;  s4_59_imag_r <= 21'd0;
        s4_60_real_r <= 21'd0;  s4_60_imag_r <= 21'd0;
        s4_61_real_r <= 21'd0;  s4_61_imag_r <= 21'd0;
        s4_62_real_r <= 21'd0;  s4_62_imag_r <= 21'd0;
        s4_63_real_r <= 21'd0;  s4_63_imag_r <= 21'd0;
        s4_64_real_r <= 21'd0;  s4_64_imag_r <= 21'd0;
        s4_65_real_r <= 21'd0;  s4_65_imag_r <= 21'd0;
        s4_66_real_r <= 21'd0;  s4_66_imag_r <= 21'd0;
        s4_67_real_r <= 21'd0;  s4_67_imag_r <= 21'd0;
        s4_68_real_r <= 21'd0;  s4_68_imag_r <= 21'd0;
        s4_69_real_r <= 21'd0;  s4_69_imag_r <= 21'd0;
        s4_70_real_r <= 21'd0;  s4_70_imag_r <= 21'd0;
        s4_71_real_r <= 21'd0;  s4_71_imag_r <= 21'd0;
        s4_72_real_r <= 21'd0;  s4_72_imag_r <= 21'd0;
        s4_73_real_r <= 21'd0;  s4_73_imag_r <= 21'd0;
        s4_74_real_r <= 21'd0;  s4_74_imag_r <= 21'd0;
        s4_75_real_r <= 21'd0;  s4_75_imag_r <= 21'd0;
        s4_76_real_r <= 21'd0;  s4_76_imag_r <= 21'd0;
        s4_77_real_r <= 21'd0;  s4_77_imag_r <= 21'd0;
        s4_78_real_r <= 21'd0;  s4_78_imag_r <= 21'd0;
        s4_79_real_r <= 21'd0;  s4_79_imag_r <= 21'd0;
        s4_80_real_r <= 21'd0;  s4_80_imag_r <= 21'd0;
        s4_81_real_r <= 21'd0;  s4_81_imag_r <= 21'd0;
        s4_82_real_r <= 21'd0;  s4_82_imag_r <= 21'd0;
        s4_83_real_r <= 21'd0;  s4_83_imag_r <= 21'd0;
        s4_84_real_r <= 21'd0;  s4_84_imag_r <= 21'd0;
        s4_85_real_r <= 21'd0;  s4_85_imag_r <= 21'd0;
        s4_86_real_r <= 21'd0;  s4_86_imag_r <= 21'd0;
        s4_87_real_r <= 21'd0;  s4_87_imag_r <= 21'd0;
        s4_88_real_r <= 21'd0;  s4_88_imag_r <= 21'd0;
        s4_89_real_r <= 21'd0;  s4_89_imag_r <= 21'd0;
        s4_90_real_r <= 21'd0;  s4_90_imag_r <= 21'd0;
        s4_91_real_r <= 21'd0;  s4_91_imag_r <= 21'd0;
        s4_92_real_r <= 21'd0;  s4_92_imag_r <= 21'd0;
        s4_93_real_r <= 21'd0;  s4_93_imag_r <= 21'd0;
        s4_94_real_r <= 21'd0;  s4_94_imag_r <= 21'd0;
        s4_95_real_r <= 21'd0;  s4_95_imag_r <= 21'd0;
        s4_96_real_r <= 21'd0;  s4_96_imag_r <= 21'd0;
        s4_97_real_r <= 21'd0;  s4_97_imag_r <= 21'd0;
        s4_98_real_r <= 21'd0;  s4_98_imag_r <= 21'd0;
        s4_99_real_r <= 21'd0;  s4_99_imag_r <= 21'd0;
        s4_100_real_r <= 21'd0;  s4_100_imag_r <= 21'd0;
        s4_101_real_r <= 21'd0;  s4_101_imag_r <= 21'd0;
        s4_102_real_r <= 21'd0;  s4_102_imag_r <= 21'd0;
        s4_103_real_r <= 21'd0;  s4_103_imag_r <= 21'd0;
        s4_104_real_r <= 21'd0;  s4_104_imag_r <= 21'd0;
        s4_105_real_r <= 21'd0;  s4_105_imag_r <= 21'd0;
        s4_106_real_r <= 21'd0;  s4_106_imag_r <= 21'd0;
        s4_107_real_r <= 21'd0;  s4_107_imag_r <= 21'd0;
        s4_108_real_r <= 21'd0;  s4_108_imag_r <= 21'd0;
        s4_109_real_r <= 21'd0;  s4_109_imag_r <= 21'd0;
        s4_110_real_r <= 21'd0;  s4_110_imag_r <= 21'd0;
        s4_111_real_r <= 21'd0;  s4_111_imag_r <= 21'd0;
        s4_112_real_r <= 21'd0;  s4_112_imag_r <= 21'd0;
        s4_113_real_r <= 21'd0;  s4_113_imag_r <= 21'd0;
        s4_114_real_r <= 21'd0;  s4_114_imag_r <= 21'd0;
        s4_115_real_r <= 21'd0;  s4_115_imag_r <= 21'd0;
        s4_116_real_r <= 21'd0;  s4_116_imag_r <= 21'd0;
        s4_117_real_r <= 21'd0;  s4_117_imag_r <= 21'd0;
        s4_118_real_r <= 21'd0;  s4_118_imag_r <= 21'd0;
        s4_119_real_r <= 21'd0;  s4_119_imag_r <= 21'd0;
        s4_120_real_r <= 21'd0;  s4_120_imag_r <= 21'd0;
        s4_121_real_r <= 21'd0;  s4_121_imag_r <= 21'd0;
        s4_122_real_r <= 21'd0;  s4_122_imag_r <= 21'd0;
        s4_123_real_r <= 21'd0;  s4_123_imag_r <= 21'd0;
        s4_124_real_r <= 21'd0;  s4_124_imag_r <= 21'd0;
        s4_125_real_r <= 21'd0;  s4_125_imag_r <= 21'd0;
        s4_126_real_r <= 21'd0;  s4_126_imag_r <= 21'd0;
        s4_127_real_r <= 21'd0;  s4_127_imag_r <= 21'd0;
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
        s4_32_real_r <= s4_32_real;  s4_32_imag_r <= s4_32_imag;
        s4_33_real_r <= s4_33_real;  s4_33_imag_r <= s4_33_imag;
        s4_34_real_r <= s4_34_real;  s4_34_imag_r <= s4_34_imag;
        s4_35_real_r <= s4_35_real;  s4_35_imag_r <= s4_35_imag;
        s4_36_real_r <= s4_36_real;  s4_36_imag_r <= s4_36_imag;
        s4_37_real_r <= s4_37_real;  s4_37_imag_r <= s4_37_imag;
        s4_38_real_r <= s4_38_real;  s4_38_imag_r <= s4_38_imag;
        s4_39_real_r <= s4_39_real;  s4_39_imag_r <= s4_39_imag;
        s4_40_real_r <= s4_40_real;  s4_40_imag_r <= s4_40_imag;
        s4_41_real_r <= s4_41_real;  s4_41_imag_r <= s4_41_imag;
        s4_42_real_r <= s4_42_real;  s4_42_imag_r <= s4_42_imag;
        s4_43_real_r <= s4_43_real;  s4_43_imag_r <= s4_43_imag;
        s4_44_real_r <= s4_44_real;  s4_44_imag_r <= s4_44_imag;
        s4_45_real_r <= s4_45_real;  s4_45_imag_r <= s4_45_imag;
        s4_46_real_r <= s4_46_real;  s4_46_imag_r <= s4_46_imag;
        s4_47_real_r <= s4_47_real;  s4_47_imag_r <= s4_47_imag;
        s4_48_real_r <= s4_48_real;  s4_48_imag_r <= s4_48_imag;
        s4_49_real_r <= s4_49_real;  s4_49_imag_r <= s4_49_imag;
        s4_50_real_r <= s4_50_real;  s4_50_imag_r <= s4_50_imag;
        s4_51_real_r <= s4_51_real;  s4_51_imag_r <= s4_51_imag;
        s4_52_real_r <= s4_52_real;  s4_52_imag_r <= s4_52_imag;
        s4_53_real_r <= s4_53_real;  s4_53_imag_r <= s4_53_imag;
        s4_54_real_r <= s4_54_real;  s4_54_imag_r <= s4_54_imag;
        s4_55_real_r <= s4_55_real;  s4_55_imag_r <= s4_55_imag;
        s4_56_real_r <= s4_56_real;  s4_56_imag_r <= s4_56_imag;
        s4_57_real_r <= s4_57_real;  s4_57_imag_r <= s4_57_imag;
        s4_58_real_r <= s4_58_real;  s4_58_imag_r <= s4_58_imag;
        s4_59_real_r <= s4_59_real;  s4_59_imag_r <= s4_59_imag;
        s4_60_real_r <= s4_60_real;  s4_60_imag_r <= s4_60_imag;
        s4_61_real_r <= s4_61_real;  s4_61_imag_r <= s4_61_imag;
        s4_62_real_r <= s4_62_real;  s4_62_imag_r <= s4_62_imag;
        s4_63_real_r <= s4_63_real;  s4_63_imag_r <= s4_63_imag;
        s4_64_real_r <= s4_64_real;  s4_64_imag_r <= s4_64_imag;
        s4_65_real_r <= s4_65_real;  s4_65_imag_r <= s4_65_imag;
        s4_66_real_r <= s4_66_real;  s4_66_imag_r <= s4_66_imag;
        s4_67_real_r <= s4_67_real;  s4_67_imag_r <= s4_67_imag;
        s4_68_real_r <= s4_68_real;  s4_68_imag_r <= s4_68_imag;
        s4_69_real_r <= s4_69_real;  s4_69_imag_r <= s4_69_imag;
        s4_70_real_r <= s4_70_real;  s4_70_imag_r <= s4_70_imag;
        s4_71_real_r <= s4_71_real;  s4_71_imag_r <= s4_71_imag;
        s4_72_real_r <= s4_72_real;  s4_72_imag_r <= s4_72_imag;
        s4_73_real_r <= s4_73_real;  s4_73_imag_r <= s4_73_imag;
        s4_74_real_r <= s4_74_real;  s4_74_imag_r <= s4_74_imag;
        s4_75_real_r <= s4_75_real;  s4_75_imag_r <= s4_75_imag;
        s4_76_real_r <= s4_76_real;  s4_76_imag_r <= s4_76_imag;
        s4_77_real_r <= s4_77_real;  s4_77_imag_r <= s4_77_imag;
        s4_78_real_r <= s4_78_real;  s4_78_imag_r <= s4_78_imag;
        s4_79_real_r <= s4_79_real;  s4_79_imag_r <= s4_79_imag;
        s4_80_real_r <= s4_80_real;  s4_80_imag_r <= s4_80_imag;
        s4_81_real_r <= s4_81_real;  s4_81_imag_r <= s4_81_imag;
        s4_82_real_r <= s4_82_real;  s4_82_imag_r <= s4_82_imag;
        s4_83_real_r <= s4_83_real;  s4_83_imag_r <= s4_83_imag;
        s4_84_real_r <= s4_84_real;  s4_84_imag_r <= s4_84_imag;
        s4_85_real_r <= s4_85_real;  s4_85_imag_r <= s4_85_imag;
        s4_86_real_r <= s4_86_real;  s4_86_imag_r <= s4_86_imag;
        s4_87_real_r <= s4_87_real;  s4_87_imag_r <= s4_87_imag;
        s4_88_real_r <= s4_88_real;  s4_88_imag_r <= s4_88_imag;
        s4_89_real_r <= s4_89_real;  s4_89_imag_r <= s4_89_imag;
        s4_90_real_r <= s4_90_real;  s4_90_imag_r <= s4_90_imag;
        s4_91_real_r <= s4_91_real;  s4_91_imag_r <= s4_91_imag;
        s4_92_real_r <= s4_92_real;  s4_92_imag_r <= s4_92_imag;
        s4_93_real_r <= s4_93_real;  s4_93_imag_r <= s4_93_imag;
        s4_94_real_r <= s4_94_real;  s4_94_imag_r <= s4_94_imag;
        s4_95_real_r <= s4_95_real;  s4_95_imag_r <= s4_95_imag;
        s4_96_real_r <= s4_96_real;  s4_96_imag_r <= s4_96_imag;
        s4_97_real_r <= s4_97_real;  s4_97_imag_r <= s4_97_imag;
        s4_98_real_r <= s4_98_real;  s4_98_imag_r <= s4_98_imag;
        s4_99_real_r <= s4_99_real;  s4_99_imag_r <= s4_99_imag;
        s4_100_real_r <= s4_100_real;  s4_100_imag_r <= s4_100_imag;
        s4_101_real_r <= s4_101_real;  s4_101_imag_r <= s4_101_imag;
        s4_102_real_r <= s4_102_real;  s4_102_imag_r <= s4_102_imag;
        s4_103_real_r <= s4_103_real;  s4_103_imag_r <= s4_103_imag;
        s4_104_real_r <= s4_104_real;  s4_104_imag_r <= s4_104_imag;
        s4_105_real_r <= s4_105_real;  s4_105_imag_r <= s4_105_imag;
        s4_106_real_r <= s4_106_real;  s4_106_imag_r <= s4_106_imag;
        s4_107_real_r <= s4_107_real;  s4_107_imag_r <= s4_107_imag;
        s4_108_real_r <= s4_108_real;  s4_108_imag_r <= s4_108_imag;
        s4_109_real_r <= s4_109_real;  s4_109_imag_r <= s4_109_imag;
        s4_110_real_r <= s4_110_real;  s4_110_imag_r <= s4_110_imag;
        s4_111_real_r <= s4_111_real;  s4_111_imag_r <= s4_111_imag;
        s4_112_real_r <= s4_112_real;  s4_112_imag_r <= s4_112_imag;
        s4_113_real_r <= s4_113_real;  s4_113_imag_r <= s4_113_imag;
        s4_114_real_r <= s4_114_real;  s4_114_imag_r <= s4_114_imag;
        s4_115_real_r <= s4_115_real;  s4_115_imag_r <= s4_115_imag;
        s4_116_real_r <= s4_116_real;  s4_116_imag_r <= s4_116_imag;
        s4_117_real_r <= s4_117_real;  s4_117_imag_r <= s4_117_imag;
        s4_118_real_r <= s4_118_real;  s4_118_imag_r <= s4_118_imag;
        s4_119_real_r <= s4_119_real;  s4_119_imag_r <= s4_119_imag;
        s4_120_real_r <= s4_120_real;  s4_120_imag_r <= s4_120_imag;
        s4_121_real_r <= s4_121_real;  s4_121_imag_r <= s4_121_imag;
        s4_122_real_r <= s4_122_real;  s4_122_imag_r <= s4_122_imag;
        s4_123_real_r <= s4_123_real;  s4_123_imag_r <= s4_123_imag;
        s4_124_real_r <= s4_124_real;  s4_124_imag_r <= s4_124_imag;
        s4_125_real_r <= s4_125_real;  s4_125_imag_r <= s4_125_imag;
        s4_126_real_r <= s4_126_real;  s4_126_imag_r <= s4_126_imag;
        s4_127_real_r <= s4_127_real;  s4_127_imag_r <= s4_127_imag;
    end
end

// ============================================================
// Stage 5: 64 butterflies, 21-bit input -> 22-bit output
// ============================================================
wire signed [21:0] s5_0_real,  s5_0_imag,  s5_1_real,  s5_1_imag,  s5_2_real,  s5_2_imag,  s5_3_real,  s5_3_imag,  
                   s5_4_real,  s5_4_imag,  s5_5_real,  s5_5_imag,  s5_6_real,  s5_6_imag,  s5_7_real,  s5_7_imag,  
                   s5_8_real,  s5_8_imag,  s5_9_real,  s5_9_imag,  s5_10_real,  s5_10_imag,  s5_11_real,  s5_11_imag,  
                   s5_12_real,  s5_12_imag,  s5_13_real,  s5_13_imag,  s5_14_real,  s5_14_imag,  s5_15_real,  s5_15_imag,  
                   s5_16_real,  s5_16_imag,  s5_17_real,  s5_17_imag,  s5_18_real,  s5_18_imag,  s5_19_real,  s5_19_imag,  
                   s5_20_real,  s5_20_imag,  s5_21_real,  s5_21_imag,  s5_22_real,  s5_22_imag,  s5_23_real,  s5_23_imag,  
                   s5_24_real,  s5_24_imag,  s5_25_real,  s5_25_imag,  s5_26_real,  s5_26_imag,  s5_27_real,  s5_27_imag,  
                   s5_28_real,  s5_28_imag,  s5_29_real,  s5_29_imag,  s5_30_real,  s5_30_imag,  s5_31_real,  s5_31_imag,  
                   s5_32_real,  s5_32_imag,  s5_33_real,  s5_33_imag,  s5_34_real,  s5_34_imag,  s5_35_real,  s5_35_imag,  
                   s5_36_real,  s5_36_imag,  s5_37_real,  s5_37_imag,  s5_38_real,  s5_38_imag,  s5_39_real,  s5_39_imag,  
                   s5_40_real,  s5_40_imag,  s5_41_real,  s5_41_imag,  s5_42_real,  s5_42_imag,  s5_43_real,  s5_43_imag,  
                   s5_44_real,  s5_44_imag,  s5_45_real,  s5_45_imag,  s5_46_real,  s5_46_imag,  s5_47_real,  s5_47_imag,  
                   s5_48_real,  s5_48_imag,  s5_49_real,  s5_49_imag,  s5_50_real,  s5_50_imag,  s5_51_real,  s5_51_imag,  
                   s5_52_real,  s5_52_imag,  s5_53_real,  s5_53_imag,  s5_54_real,  s5_54_imag,  s5_55_real,  s5_55_imag,  
                   s5_56_real,  s5_56_imag,  s5_57_real,  s5_57_imag,  s5_58_real,  s5_58_imag,  s5_59_real,  s5_59_imag,  
                   s5_60_real,  s5_60_imag,  s5_61_real,  s5_61_imag,  s5_62_real,  s5_62_imag,  s5_63_real,  s5_63_imag,  
                   s5_64_real,  s5_64_imag,  s5_65_real,  s5_65_imag,  s5_66_real,  s5_66_imag,  s5_67_real,  s5_67_imag,  
                   s5_68_real,  s5_68_imag,  s5_69_real,  s5_69_imag,  s5_70_real,  s5_70_imag,  s5_71_real,  s5_71_imag,  
                   s5_72_real,  s5_72_imag,  s5_73_real,  s5_73_imag,  s5_74_real,  s5_74_imag,  s5_75_real,  s5_75_imag,  
                   s5_76_real,  s5_76_imag,  s5_77_real,  s5_77_imag,  s5_78_real,  s5_78_imag,  s5_79_real,  s5_79_imag,  
                   s5_80_real,  s5_80_imag,  s5_81_real,  s5_81_imag,  s5_82_real,  s5_82_imag,  s5_83_real,  s5_83_imag,  
                   s5_84_real,  s5_84_imag,  s5_85_real,  s5_85_imag,  s5_86_real,  s5_86_imag,  s5_87_real,  s5_87_imag,  
                   s5_88_real,  s5_88_imag,  s5_89_real,  s5_89_imag,  s5_90_real,  s5_90_imag,  s5_91_real,  s5_91_imag,  
                   s5_92_real,  s5_92_imag,  s5_93_real,  s5_93_imag,  s5_94_real,  s5_94_imag,  s5_95_real,  s5_95_imag,  
                   s5_96_real,  s5_96_imag,  s5_97_real,  s5_97_imag,  s5_98_real,  s5_98_imag,  s5_99_real,  s5_99_imag,  
                   s5_100_real,  s5_100_imag,  s5_101_real,  s5_101_imag,  s5_102_real,  s5_102_imag,  s5_103_real,  s5_103_imag,  
                   s5_104_real,  s5_104_imag,  s5_105_real,  s5_105_imag,  s5_106_real,  s5_106_imag,  s5_107_real,  s5_107_imag,  
                   s5_108_real,  s5_108_imag,  s5_109_real,  s5_109_imag,  s5_110_real,  s5_110_imag,  s5_111_real,  s5_111_imag,  
                   s5_112_real,  s5_112_imag,  s5_113_real,  s5_113_imag,  s5_114_real,  s5_114_imag,  s5_115_real,  s5_115_imag,  
                   s5_116_real,  s5_116_imag,  s5_117_real,  s5_117_imag,  s5_118_real,  s5_118_imag,  s5_119_real,  s5_119_imag,  
                   s5_120_real,  s5_120_imag,  s5_121_real,  s5_121_imag,  s5_122_real,  s5_122_imag,  s5_123_real,  s5_123_imag,  
                   s5_124_real,  s5_124_imag,  s5_125_real,  s5_125_imag,  s5_126_real,  s5_126_imag,  s5_127_real,  s5_127_imag;

butterfly #(.IWIDTH(21)) bf_s5_0 (.x_real(s4_0_real_r), .x_imag(s4_0_imag_r), .y_real(s4_16_real_r), .y_imag(s4_16_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s5_0_real), .p_imag(s5_0_imag), .q_real(s5_16_real), .q_imag(s5_16_imag));
butterfly #(.IWIDTH(21)) bf_s5_1 (.x_real(s4_1_real_r), .x_imag(s4_1_imag_r), .y_real(s4_17_real_r), .y_imag(s4_17_imag_r), .w_real(W128_4_REAL), .w_imag(W128_4_IMAG), .p_real(s5_1_real), .p_imag(s5_1_imag), .q_real(s5_17_real), .q_imag(s5_17_imag));
butterfly #(.IWIDTH(21)) bf_s5_2 (.x_real(s4_2_real_r), .x_imag(s4_2_imag_r), .y_real(s4_18_real_r), .y_imag(s4_18_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s5_2_real), .p_imag(s5_2_imag), .q_real(s5_18_real), .q_imag(s5_18_imag));
butterfly #(.IWIDTH(21)) bf_s5_3 (.x_real(s4_3_real_r), .x_imag(s4_3_imag_r), .y_real(s4_19_real_r), .y_imag(s4_19_imag_r), .w_real(W128_12_REAL), .w_imag(W128_12_IMAG), .p_real(s5_3_real), .p_imag(s5_3_imag), .q_real(s5_19_real), .q_imag(s5_19_imag));
butterfly #(.IWIDTH(21)) bf_s5_4 (.x_real(s4_4_real_r), .x_imag(s4_4_imag_r), .y_real(s4_20_real_r), .y_imag(s4_20_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s5_4_real), .p_imag(s5_4_imag), .q_real(s5_20_real), .q_imag(s5_20_imag));
butterfly #(.IWIDTH(21)) bf_s5_5 (.x_real(s4_5_real_r), .x_imag(s4_5_imag_r), .y_real(s4_21_real_r), .y_imag(s4_21_imag_r), .w_real(W128_20_REAL), .w_imag(W128_20_IMAG), .p_real(s5_5_real), .p_imag(s5_5_imag), .q_real(s5_21_real), .q_imag(s5_21_imag));
butterfly #(.IWIDTH(21)) bf_s5_6 (.x_real(s4_6_real_r), .x_imag(s4_6_imag_r), .y_real(s4_22_real_r), .y_imag(s4_22_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s5_6_real), .p_imag(s5_6_imag), .q_real(s5_22_real), .q_imag(s5_22_imag));
butterfly #(.IWIDTH(21)) bf_s5_7 (.x_real(s4_7_real_r), .x_imag(s4_7_imag_r), .y_real(s4_23_real_r), .y_imag(s4_23_imag_r), .w_real(W128_28_REAL), .w_imag(W128_28_IMAG), .p_real(s5_7_real), .p_imag(s5_7_imag), .q_real(s5_23_real), .q_imag(s5_23_imag));
butterfly #(.IWIDTH(21)) bf_s5_8 (.x_real(s4_8_real_r), .x_imag(s4_8_imag_r), .y_real(s4_24_real_r), .y_imag(s4_24_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s5_8_real), .p_imag(s5_8_imag), .q_real(s5_24_real), .q_imag(s5_24_imag));
butterfly #(.IWIDTH(21)) bf_s5_9 (.x_real(s4_9_real_r), .x_imag(s4_9_imag_r), .y_real(s4_25_real_r), .y_imag(s4_25_imag_r), .w_real(W128_36_REAL), .w_imag(W128_36_IMAG), .p_real(s5_9_real), .p_imag(s5_9_imag), .q_real(s5_25_real), .q_imag(s5_25_imag));
butterfly #(.IWIDTH(21)) bf_s5_10 (.x_real(s4_10_real_r), .x_imag(s4_10_imag_r), .y_real(s4_26_real_r), .y_imag(s4_26_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s5_10_real), .p_imag(s5_10_imag), .q_real(s5_26_real), .q_imag(s5_26_imag));
butterfly #(.IWIDTH(21)) bf_s5_11 (.x_real(s4_11_real_r), .x_imag(s4_11_imag_r), .y_real(s4_27_real_r), .y_imag(s4_27_imag_r), .w_real(W128_44_REAL), .w_imag(W128_44_IMAG), .p_real(s5_11_real), .p_imag(s5_11_imag), .q_real(s5_27_real), .q_imag(s5_27_imag));
butterfly #(.IWIDTH(21)) bf_s5_12 (.x_real(s4_12_real_r), .x_imag(s4_12_imag_r), .y_real(s4_28_real_r), .y_imag(s4_28_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s5_12_real), .p_imag(s5_12_imag), .q_real(s5_28_real), .q_imag(s5_28_imag));
butterfly #(.IWIDTH(21)) bf_s5_13 (.x_real(s4_13_real_r), .x_imag(s4_13_imag_r), .y_real(s4_29_real_r), .y_imag(s4_29_imag_r), .w_real(W128_52_REAL), .w_imag(W128_52_IMAG), .p_real(s5_13_real), .p_imag(s5_13_imag), .q_real(s5_29_real), .q_imag(s5_29_imag));
butterfly #(.IWIDTH(21)) bf_s5_14 (.x_real(s4_14_real_r), .x_imag(s4_14_imag_r), .y_real(s4_30_real_r), .y_imag(s4_30_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s5_14_real), .p_imag(s5_14_imag), .q_real(s5_30_real), .q_imag(s5_30_imag));
butterfly #(.IWIDTH(21)) bf_s5_15 (.x_real(s4_15_real_r), .x_imag(s4_15_imag_r), .y_real(s4_31_real_r), .y_imag(s4_31_imag_r), .w_real(W128_60_REAL), .w_imag(W128_60_IMAG), .p_real(s5_15_real), .p_imag(s5_15_imag), .q_real(s5_31_real), .q_imag(s5_31_imag));
butterfly #(.IWIDTH(21)) bf_s5_16 (.x_real(s4_32_real_r), .x_imag(s4_32_imag_r), .y_real(s4_48_real_r), .y_imag(s4_48_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s5_32_real), .p_imag(s5_32_imag), .q_real(s5_48_real), .q_imag(s5_48_imag));
butterfly #(.IWIDTH(21)) bf_s5_17 (.x_real(s4_33_real_r), .x_imag(s4_33_imag_r), .y_real(s4_49_real_r), .y_imag(s4_49_imag_r), .w_real(W128_4_REAL), .w_imag(W128_4_IMAG), .p_real(s5_33_real), .p_imag(s5_33_imag), .q_real(s5_49_real), .q_imag(s5_49_imag));
butterfly #(.IWIDTH(21)) bf_s5_18 (.x_real(s4_34_real_r), .x_imag(s4_34_imag_r), .y_real(s4_50_real_r), .y_imag(s4_50_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s5_34_real), .p_imag(s5_34_imag), .q_real(s5_50_real), .q_imag(s5_50_imag));
butterfly #(.IWIDTH(21)) bf_s5_19 (.x_real(s4_35_real_r), .x_imag(s4_35_imag_r), .y_real(s4_51_real_r), .y_imag(s4_51_imag_r), .w_real(W128_12_REAL), .w_imag(W128_12_IMAG), .p_real(s5_35_real), .p_imag(s5_35_imag), .q_real(s5_51_real), .q_imag(s5_51_imag));
butterfly #(.IWIDTH(21)) bf_s5_20 (.x_real(s4_36_real_r), .x_imag(s4_36_imag_r), .y_real(s4_52_real_r), .y_imag(s4_52_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s5_36_real), .p_imag(s5_36_imag), .q_real(s5_52_real), .q_imag(s5_52_imag));
butterfly #(.IWIDTH(21)) bf_s5_21 (.x_real(s4_37_real_r), .x_imag(s4_37_imag_r), .y_real(s4_53_real_r), .y_imag(s4_53_imag_r), .w_real(W128_20_REAL), .w_imag(W128_20_IMAG), .p_real(s5_37_real), .p_imag(s5_37_imag), .q_real(s5_53_real), .q_imag(s5_53_imag));
butterfly #(.IWIDTH(21)) bf_s5_22 (.x_real(s4_38_real_r), .x_imag(s4_38_imag_r), .y_real(s4_54_real_r), .y_imag(s4_54_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s5_38_real), .p_imag(s5_38_imag), .q_real(s5_54_real), .q_imag(s5_54_imag));
butterfly #(.IWIDTH(21)) bf_s5_23 (.x_real(s4_39_real_r), .x_imag(s4_39_imag_r), .y_real(s4_55_real_r), .y_imag(s4_55_imag_r), .w_real(W128_28_REAL), .w_imag(W128_28_IMAG), .p_real(s5_39_real), .p_imag(s5_39_imag), .q_real(s5_55_real), .q_imag(s5_55_imag));
butterfly #(.IWIDTH(21)) bf_s5_24 (.x_real(s4_40_real_r), .x_imag(s4_40_imag_r), .y_real(s4_56_real_r), .y_imag(s4_56_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s5_40_real), .p_imag(s5_40_imag), .q_real(s5_56_real), .q_imag(s5_56_imag));
butterfly #(.IWIDTH(21)) bf_s5_25 (.x_real(s4_41_real_r), .x_imag(s4_41_imag_r), .y_real(s4_57_real_r), .y_imag(s4_57_imag_r), .w_real(W128_36_REAL), .w_imag(W128_36_IMAG), .p_real(s5_41_real), .p_imag(s5_41_imag), .q_real(s5_57_real), .q_imag(s5_57_imag));
butterfly #(.IWIDTH(21)) bf_s5_26 (.x_real(s4_42_real_r), .x_imag(s4_42_imag_r), .y_real(s4_58_real_r), .y_imag(s4_58_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s5_42_real), .p_imag(s5_42_imag), .q_real(s5_58_real), .q_imag(s5_58_imag));
butterfly #(.IWIDTH(21)) bf_s5_27 (.x_real(s4_43_real_r), .x_imag(s4_43_imag_r), .y_real(s4_59_real_r), .y_imag(s4_59_imag_r), .w_real(W128_44_REAL), .w_imag(W128_44_IMAG), .p_real(s5_43_real), .p_imag(s5_43_imag), .q_real(s5_59_real), .q_imag(s5_59_imag));
butterfly #(.IWIDTH(21)) bf_s5_28 (.x_real(s4_44_real_r), .x_imag(s4_44_imag_r), .y_real(s4_60_real_r), .y_imag(s4_60_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s5_44_real), .p_imag(s5_44_imag), .q_real(s5_60_real), .q_imag(s5_60_imag));
butterfly #(.IWIDTH(21)) bf_s5_29 (.x_real(s4_45_real_r), .x_imag(s4_45_imag_r), .y_real(s4_61_real_r), .y_imag(s4_61_imag_r), .w_real(W128_52_REAL), .w_imag(W128_52_IMAG), .p_real(s5_45_real), .p_imag(s5_45_imag), .q_real(s5_61_real), .q_imag(s5_61_imag));
butterfly #(.IWIDTH(21)) bf_s5_30 (.x_real(s4_46_real_r), .x_imag(s4_46_imag_r), .y_real(s4_62_real_r), .y_imag(s4_62_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s5_46_real), .p_imag(s5_46_imag), .q_real(s5_62_real), .q_imag(s5_62_imag));
butterfly #(.IWIDTH(21)) bf_s5_31 (.x_real(s4_47_real_r), .x_imag(s4_47_imag_r), .y_real(s4_63_real_r), .y_imag(s4_63_imag_r), .w_real(W128_60_REAL), .w_imag(W128_60_IMAG), .p_real(s5_47_real), .p_imag(s5_47_imag), .q_real(s5_63_real), .q_imag(s5_63_imag));
butterfly #(.IWIDTH(21)) bf_s5_32 (.x_real(s4_64_real_r), .x_imag(s4_64_imag_r), .y_real(s4_80_real_r), .y_imag(s4_80_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s5_64_real), .p_imag(s5_64_imag), .q_real(s5_80_real), .q_imag(s5_80_imag));
butterfly #(.IWIDTH(21)) bf_s5_33 (.x_real(s4_65_real_r), .x_imag(s4_65_imag_r), .y_real(s4_81_real_r), .y_imag(s4_81_imag_r), .w_real(W128_4_REAL), .w_imag(W128_4_IMAG), .p_real(s5_65_real), .p_imag(s5_65_imag), .q_real(s5_81_real), .q_imag(s5_81_imag));
butterfly #(.IWIDTH(21)) bf_s5_34 (.x_real(s4_66_real_r), .x_imag(s4_66_imag_r), .y_real(s4_82_real_r), .y_imag(s4_82_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s5_66_real), .p_imag(s5_66_imag), .q_real(s5_82_real), .q_imag(s5_82_imag));
butterfly #(.IWIDTH(21)) bf_s5_35 (.x_real(s4_67_real_r), .x_imag(s4_67_imag_r), .y_real(s4_83_real_r), .y_imag(s4_83_imag_r), .w_real(W128_12_REAL), .w_imag(W128_12_IMAG), .p_real(s5_67_real), .p_imag(s5_67_imag), .q_real(s5_83_real), .q_imag(s5_83_imag));
butterfly #(.IWIDTH(21)) bf_s5_36 (.x_real(s4_68_real_r), .x_imag(s4_68_imag_r), .y_real(s4_84_real_r), .y_imag(s4_84_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s5_68_real), .p_imag(s5_68_imag), .q_real(s5_84_real), .q_imag(s5_84_imag));
butterfly #(.IWIDTH(21)) bf_s5_37 (.x_real(s4_69_real_r), .x_imag(s4_69_imag_r), .y_real(s4_85_real_r), .y_imag(s4_85_imag_r), .w_real(W128_20_REAL), .w_imag(W128_20_IMAG), .p_real(s5_69_real), .p_imag(s5_69_imag), .q_real(s5_85_real), .q_imag(s5_85_imag));
butterfly #(.IWIDTH(21)) bf_s5_38 (.x_real(s4_70_real_r), .x_imag(s4_70_imag_r), .y_real(s4_86_real_r), .y_imag(s4_86_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s5_70_real), .p_imag(s5_70_imag), .q_real(s5_86_real), .q_imag(s5_86_imag));
butterfly #(.IWIDTH(21)) bf_s5_39 (.x_real(s4_71_real_r), .x_imag(s4_71_imag_r), .y_real(s4_87_real_r), .y_imag(s4_87_imag_r), .w_real(W128_28_REAL), .w_imag(W128_28_IMAG), .p_real(s5_71_real), .p_imag(s5_71_imag), .q_real(s5_87_real), .q_imag(s5_87_imag));
butterfly #(.IWIDTH(21)) bf_s5_40 (.x_real(s4_72_real_r), .x_imag(s4_72_imag_r), .y_real(s4_88_real_r), .y_imag(s4_88_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s5_72_real), .p_imag(s5_72_imag), .q_real(s5_88_real), .q_imag(s5_88_imag));
butterfly #(.IWIDTH(21)) bf_s5_41 (.x_real(s4_73_real_r), .x_imag(s4_73_imag_r), .y_real(s4_89_real_r), .y_imag(s4_89_imag_r), .w_real(W128_36_REAL), .w_imag(W128_36_IMAG), .p_real(s5_73_real), .p_imag(s5_73_imag), .q_real(s5_89_real), .q_imag(s5_89_imag));
butterfly #(.IWIDTH(21)) bf_s5_42 (.x_real(s4_74_real_r), .x_imag(s4_74_imag_r), .y_real(s4_90_real_r), .y_imag(s4_90_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s5_74_real), .p_imag(s5_74_imag), .q_real(s5_90_real), .q_imag(s5_90_imag));
butterfly #(.IWIDTH(21)) bf_s5_43 (.x_real(s4_75_real_r), .x_imag(s4_75_imag_r), .y_real(s4_91_real_r), .y_imag(s4_91_imag_r), .w_real(W128_44_REAL), .w_imag(W128_44_IMAG), .p_real(s5_75_real), .p_imag(s5_75_imag), .q_real(s5_91_real), .q_imag(s5_91_imag));
butterfly #(.IWIDTH(21)) bf_s5_44 (.x_real(s4_76_real_r), .x_imag(s4_76_imag_r), .y_real(s4_92_real_r), .y_imag(s4_92_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s5_76_real), .p_imag(s5_76_imag), .q_real(s5_92_real), .q_imag(s5_92_imag));
butterfly #(.IWIDTH(21)) bf_s5_45 (.x_real(s4_77_real_r), .x_imag(s4_77_imag_r), .y_real(s4_93_real_r), .y_imag(s4_93_imag_r), .w_real(W128_52_REAL), .w_imag(W128_52_IMAG), .p_real(s5_77_real), .p_imag(s5_77_imag), .q_real(s5_93_real), .q_imag(s5_93_imag));
butterfly #(.IWIDTH(21)) bf_s5_46 (.x_real(s4_78_real_r), .x_imag(s4_78_imag_r), .y_real(s4_94_real_r), .y_imag(s4_94_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s5_78_real), .p_imag(s5_78_imag), .q_real(s5_94_real), .q_imag(s5_94_imag));
butterfly #(.IWIDTH(21)) bf_s5_47 (.x_real(s4_79_real_r), .x_imag(s4_79_imag_r), .y_real(s4_95_real_r), .y_imag(s4_95_imag_r), .w_real(W128_60_REAL), .w_imag(W128_60_IMAG), .p_real(s5_79_real), .p_imag(s5_79_imag), .q_real(s5_95_real), .q_imag(s5_95_imag));
butterfly #(.IWIDTH(21)) bf_s5_48 (.x_real(s4_96_real_r), .x_imag(s4_96_imag_r), .y_real(s4_112_real_r), .y_imag(s4_112_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s5_96_real), .p_imag(s5_96_imag), .q_real(s5_112_real), .q_imag(s5_112_imag));
butterfly #(.IWIDTH(21)) bf_s5_49 (.x_real(s4_97_real_r), .x_imag(s4_97_imag_r), .y_real(s4_113_real_r), .y_imag(s4_113_imag_r), .w_real(W128_4_REAL), .w_imag(W128_4_IMAG), .p_real(s5_97_real), .p_imag(s5_97_imag), .q_real(s5_113_real), .q_imag(s5_113_imag));
butterfly #(.IWIDTH(21)) bf_s5_50 (.x_real(s4_98_real_r), .x_imag(s4_98_imag_r), .y_real(s4_114_real_r), .y_imag(s4_114_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s5_98_real), .p_imag(s5_98_imag), .q_real(s5_114_real), .q_imag(s5_114_imag));
butterfly #(.IWIDTH(21)) bf_s5_51 (.x_real(s4_99_real_r), .x_imag(s4_99_imag_r), .y_real(s4_115_real_r), .y_imag(s4_115_imag_r), .w_real(W128_12_REAL), .w_imag(W128_12_IMAG), .p_real(s5_99_real), .p_imag(s5_99_imag), .q_real(s5_115_real), .q_imag(s5_115_imag));
butterfly #(.IWIDTH(21)) bf_s5_52 (.x_real(s4_100_real_r), .x_imag(s4_100_imag_r), .y_real(s4_116_real_r), .y_imag(s4_116_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s5_100_real), .p_imag(s5_100_imag), .q_real(s5_116_real), .q_imag(s5_116_imag));
butterfly #(.IWIDTH(21)) bf_s5_53 (.x_real(s4_101_real_r), .x_imag(s4_101_imag_r), .y_real(s4_117_real_r), .y_imag(s4_117_imag_r), .w_real(W128_20_REAL), .w_imag(W128_20_IMAG), .p_real(s5_101_real), .p_imag(s5_101_imag), .q_real(s5_117_real), .q_imag(s5_117_imag));
butterfly #(.IWIDTH(21)) bf_s5_54 (.x_real(s4_102_real_r), .x_imag(s4_102_imag_r), .y_real(s4_118_real_r), .y_imag(s4_118_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s5_102_real), .p_imag(s5_102_imag), .q_real(s5_118_real), .q_imag(s5_118_imag));
butterfly #(.IWIDTH(21)) bf_s5_55 (.x_real(s4_103_real_r), .x_imag(s4_103_imag_r), .y_real(s4_119_real_r), .y_imag(s4_119_imag_r), .w_real(W128_28_REAL), .w_imag(W128_28_IMAG), .p_real(s5_103_real), .p_imag(s5_103_imag), .q_real(s5_119_real), .q_imag(s5_119_imag));
butterfly #(.IWIDTH(21)) bf_s5_56 (.x_real(s4_104_real_r), .x_imag(s4_104_imag_r), .y_real(s4_120_real_r), .y_imag(s4_120_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s5_104_real), .p_imag(s5_104_imag), .q_real(s5_120_real), .q_imag(s5_120_imag));
butterfly #(.IWIDTH(21)) bf_s5_57 (.x_real(s4_105_real_r), .x_imag(s4_105_imag_r), .y_real(s4_121_real_r), .y_imag(s4_121_imag_r), .w_real(W128_36_REAL), .w_imag(W128_36_IMAG), .p_real(s5_105_real), .p_imag(s5_105_imag), .q_real(s5_121_real), .q_imag(s5_121_imag));
butterfly #(.IWIDTH(21)) bf_s5_58 (.x_real(s4_106_real_r), .x_imag(s4_106_imag_r), .y_real(s4_122_real_r), .y_imag(s4_122_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s5_106_real), .p_imag(s5_106_imag), .q_real(s5_122_real), .q_imag(s5_122_imag));
butterfly #(.IWIDTH(21)) bf_s5_59 (.x_real(s4_107_real_r), .x_imag(s4_107_imag_r), .y_real(s4_123_real_r), .y_imag(s4_123_imag_r), .w_real(W128_44_REAL), .w_imag(W128_44_IMAG), .p_real(s5_107_real), .p_imag(s5_107_imag), .q_real(s5_123_real), .q_imag(s5_123_imag));
butterfly #(.IWIDTH(21)) bf_s5_60 (.x_real(s4_108_real_r), .x_imag(s4_108_imag_r), .y_real(s4_124_real_r), .y_imag(s4_124_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s5_108_real), .p_imag(s5_108_imag), .q_real(s5_124_real), .q_imag(s5_124_imag));
butterfly #(.IWIDTH(21)) bf_s5_61 (.x_real(s4_109_real_r), .x_imag(s4_109_imag_r), .y_real(s4_125_real_r), .y_imag(s4_125_imag_r), .w_real(W128_52_REAL), .w_imag(W128_52_IMAG), .p_real(s5_109_real), .p_imag(s5_109_imag), .q_real(s5_125_real), .q_imag(s5_125_imag));
butterfly #(.IWIDTH(21)) bf_s5_62 (.x_real(s4_110_real_r), .x_imag(s4_110_imag_r), .y_real(s4_126_real_r), .y_imag(s4_126_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s5_110_real), .p_imag(s5_110_imag), .q_real(s5_126_real), .q_imag(s5_126_imag));
butterfly #(.IWIDTH(21)) bf_s5_63 (.x_real(s4_111_real_r), .x_imag(s4_111_imag_r), .y_real(s4_127_real_r), .y_imag(s4_127_imag_r), .w_real(W128_60_REAL), .w_imag(W128_60_IMAG), .p_real(s5_111_real), .p_imag(s5_111_imag), .q_real(s5_127_real), .q_imag(s5_127_imag));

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
reg signed [21:0] s5_32_real_r, s5_32_imag_r;
reg signed [21:0] s5_33_real_r, s5_33_imag_r;
reg signed [21:0] s5_34_real_r, s5_34_imag_r;
reg signed [21:0] s5_35_real_r, s5_35_imag_r;
reg signed [21:0] s5_36_real_r, s5_36_imag_r;
reg signed [21:0] s5_37_real_r, s5_37_imag_r;
reg signed [21:0] s5_38_real_r, s5_38_imag_r;
reg signed [21:0] s5_39_real_r, s5_39_imag_r;
reg signed [21:0] s5_40_real_r, s5_40_imag_r;
reg signed [21:0] s5_41_real_r, s5_41_imag_r;
reg signed [21:0] s5_42_real_r, s5_42_imag_r;
reg signed [21:0] s5_43_real_r, s5_43_imag_r;
reg signed [21:0] s5_44_real_r, s5_44_imag_r;
reg signed [21:0] s5_45_real_r, s5_45_imag_r;
reg signed [21:0] s5_46_real_r, s5_46_imag_r;
reg signed [21:0] s5_47_real_r, s5_47_imag_r;
reg signed [21:0] s5_48_real_r, s5_48_imag_r;
reg signed [21:0] s5_49_real_r, s5_49_imag_r;
reg signed [21:0] s5_50_real_r, s5_50_imag_r;
reg signed [21:0] s5_51_real_r, s5_51_imag_r;
reg signed [21:0] s5_52_real_r, s5_52_imag_r;
reg signed [21:0] s5_53_real_r, s5_53_imag_r;
reg signed [21:0] s5_54_real_r, s5_54_imag_r;
reg signed [21:0] s5_55_real_r, s5_55_imag_r;
reg signed [21:0] s5_56_real_r, s5_56_imag_r;
reg signed [21:0] s5_57_real_r, s5_57_imag_r;
reg signed [21:0] s5_58_real_r, s5_58_imag_r;
reg signed [21:0] s5_59_real_r, s5_59_imag_r;
reg signed [21:0] s5_60_real_r, s5_60_imag_r;
reg signed [21:0] s5_61_real_r, s5_61_imag_r;
reg signed [21:0] s5_62_real_r, s5_62_imag_r;
reg signed [21:0] s5_63_real_r, s5_63_imag_r;
reg signed [21:0] s5_64_real_r, s5_64_imag_r;
reg signed [21:0] s5_65_real_r, s5_65_imag_r;
reg signed [21:0] s5_66_real_r, s5_66_imag_r;
reg signed [21:0] s5_67_real_r, s5_67_imag_r;
reg signed [21:0] s5_68_real_r, s5_68_imag_r;
reg signed [21:0] s5_69_real_r, s5_69_imag_r;
reg signed [21:0] s5_70_real_r, s5_70_imag_r;
reg signed [21:0] s5_71_real_r, s5_71_imag_r;
reg signed [21:0] s5_72_real_r, s5_72_imag_r;
reg signed [21:0] s5_73_real_r, s5_73_imag_r;
reg signed [21:0] s5_74_real_r, s5_74_imag_r;
reg signed [21:0] s5_75_real_r, s5_75_imag_r;
reg signed [21:0] s5_76_real_r, s5_76_imag_r;
reg signed [21:0] s5_77_real_r, s5_77_imag_r;
reg signed [21:0] s5_78_real_r, s5_78_imag_r;
reg signed [21:0] s5_79_real_r, s5_79_imag_r;
reg signed [21:0] s5_80_real_r, s5_80_imag_r;
reg signed [21:0] s5_81_real_r, s5_81_imag_r;
reg signed [21:0] s5_82_real_r, s5_82_imag_r;
reg signed [21:0] s5_83_real_r, s5_83_imag_r;
reg signed [21:0] s5_84_real_r, s5_84_imag_r;
reg signed [21:0] s5_85_real_r, s5_85_imag_r;
reg signed [21:0] s5_86_real_r, s5_86_imag_r;
reg signed [21:0] s5_87_real_r, s5_87_imag_r;
reg signed [21:0] s5_88_real_r, s5_88_imag_r;
reg signed [21:0] s5_89_real_r, s5_89_imag_r;
reg signed [21:0] s5_90_real_r, s5_90_imag_r;
reg signed [21:0] s5_91_real_r, s5_91_imag_r;
reg signed [21:0] s5_92_real_r, s5_92_imag_r;
reg signed [21:0] s5_93_real_r, s5_93_imag_r;
reg signed [21:0] s5_94_real_r, s5_94_imag_r;
reg signed [21:0] s5_95_real_r, s5_95_imag_r;
reg signed [21:0] s5_96_real_r, s5_96_imag_r;
reg signed [21:0] s5_97_real_r, s5_97_imag_r;
reg signed [21:0] s5_98_real_r, s5_98_imag_r;
reg signed [21:0] s5_99_real_r, s5_99_imag_r;
reg signed [21:0] s5_100_real_r, s5_100_imag_r;
reg signed [21:0] s5_101_real_r, s5_101_imag_r;
reg signed [21:0] s5_102_real_r, s5_102_imag_r;
reg signed [21:0] s5_103_real_r, s5_103_imag_r;
reg signed [21:0] s5_104_real_r, s5_104_imag_r;
reg signed [21:0] s5_105_real_r, s5_105_imag_r;
reg signed [21:0] s5_106_real_r, s5_106_imag_r;
reg signed [21:0] s5_107_real_r, s5_107_imag_r;
reg signed [21:0] s5_108_real_r, s5_108_imag_r;
reg signed [21:0] s5_109_real_r, s5_109_imag_r;
reg signed [21:0] s5_110_real_r, s5_110_imag_r;
reg signed [21:0] s5_111_real_r, s5_111_imag_r;
reg signed [21:0] s5_112_real_r, s5_112_imag_r;
reg signed [21:0] s5_113_real_r, s5_113_imag_r;
reg signed [21:0] s5_114_real_r, s5_114_imag_r;
reg signed [21:0] s5_115_real_r, s5_115_imag_r;
reg signed [21:0] s5_116_real_r, s5_116_imag_r;
reg signed [21:0] s5_117_real_r, s5_117_imag_r;
reg signed [21:0] s5_118_real_r, s5_118_imag_r;
reg signed [21:0] s5_119_real_r, s5_119_imag_r;
reg signed [21:0] s5_120_real_r, s5_120_imag_r;
reg signed [21:0] s5_121_real_r, s5_121_imag_r;
reg signed [21:0] s5_122_real_r, s5_122_imag_r;
reg signed [21:0] s5_123_real_r, s5_123_imag_r;
reg signed [21:0] s5_124_real_r, s5_124_imag_r;
reg signed [21:0] s5_125_real_r, s5_125_imag_r;
reg signed [21:0] s5_126_real_r, s5_126_imag_r;
reg signed [21:0] s5_127_real_r, s5_127_imag_r;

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
        s5_32_real_r <= 22'd0;  s5_32_imag_r <= 22'd0;
        s5_33_real_r <= 22'd0;  s5_33_imag_r <= 22'd0;
        s5_34_real_r <= 22'd0;  s5_34_imag_r <= 22'd0;
        s5_35_real_r <= 22'd0;  s5_35_imag_r <= 22'd0;
        s5_36_real_r <= 22'd0;  s5_36_imag_r <= 22'd0;
        s5_37_real_r <= 22'd0;  s5_37_imag_r <= 22'd0;
        s5_38_real_r <= 22'd0;  s5_38_imag_r <= 22'd0;
        s5_39_real_r <= 22'd0;  s5_39_imag_r <= 22'd0;
        s5_40_real_r <= 22'd0;  s5_40_imag_r <= 22'd0;
        s5_41_real_r <= 22'd0;  s5_41_imag_r <= 22'd0;
        s5_42_real_r <= 22'd0;  s5_42_imag_r <= 22'd0;
        s5_43_real_r <= 22'd0;  s5_43_imag_r <= 22'd0;
        s5_44_real_r <= 22'd0;  s5_44_imag_r <= 22'd0;
        s5_45_real_r <= 22'd0;  s5_45_imag_r <= 22'd0;
        s5_46_real_r <= 22'd0;  s5_46_imag_r <= 22'd0;
        s5_47_real_r <= 22'd0;  s5_47_imag_r <= 22'd0;
        s5_48_real_r <= 22'd0;  s5_48_imag_r <= 22'd0;
        s5_49_real_r <= 22'd0;  s5_49_imag_r <= 22'd0;
        s5_50_real_r <= 22'd0;  s5_50_imag_r <= 22'd0;
        s5_51_real_r <= 22'd0;  s5_51_imag_r <= 22'd0;
        s5_52_real_r <= 22'd0;  s5_52_imag_r <= 22'd0;
        s5_53_real_r <= 22'd0;  s5_53_imag_r <= 22'd0;
        s5_54_real_r <= 22'd0;  s5_54_imag_r <= 22'd0;
        s5_55_real_r <= 22'd0;  s5_55_imag_r <= 22'd0;
        s5_56_real_r <= 22'd0;  s5_56_imag_r <= 22'd0;
        s5_57_real_r <= 22'd0;  s5_57_imag_r <= 22'd0;
        s5_58_real_r <= 22'd0;  s5_58_imag_r <= 22'd0;
        s5_59_real_r <= 22'd0;  s5_59_imag_r <= 22'd0;
        s5_60_real_r <= 22'd0;  s5_60_imag_r <= 22'd0;
        s5_61_real_r <= 22'd0;  s5_61_imag_r <= 22'd0;
        s5_62_real_r <= 22'd0;  s5_62_imag_r <= 22'd0;
        s5_63_real_r <= 22'd0;  s5_63_imag_r <= 22'd0;
        s5_64_real_r <= 22'd0;  s5_64_imag_r <= 22'd0;
        s5_65_real_r <= 22'd0;  s5_65_imag_r <= 22'd0;
        s5_66_real_r <= 22'd0;  s5_66_imag_r <= 22'd0;
        s5_67_real_r <= 22'd0;  s5_67_imag_r <= 22'd0;
        s5_68_real_r <= 22'd0;  s5_68_imag_r <= 22'd0;
        s5_69_real_r <= 22'd0;  s5_69_imag_r <= 22'd0;
        s5_70_real_r <= 22'd0;  s5_70_imag_r <= 22'd0;
        s5_71_real_r <= 22'd0;  s5_71_imag_r <= 22'd0;
        s5_72_real_r <= 22'd0;  s5_72_imag_r <= 22'd0;
        s5_73_real_r <= 22'd0;  s5_73_imag_r <= 22'd0;
        s5_74_real_r <= 22'd0;  s5_74_imag_r <= 22'd0;
        s5_75_real_r <= 22'd0;  s5_75_imag_r <= 22'd0;
        s5_76_real_r <= 22'd0;  s5_76_imag_r <= 22'd0;
        s5_77_real_r <= 22'd0;  s5_77_imag_r <= 22'd0;
        s5_78_real_r <= 22'd0;  s5_78_imag_r <= 22'd0;
        s5_79_real_r <= 22'd0;  s5_79_imag_r <= 22'd0;
        s5_80_real_r <= 22'd0;  s5_80_imag_r <= 22'd0;
        s5_81_real_r <= 22'd0;  s5_81_imag_r <= 22'd0;
        s5_82_real_r <= 22'd0;  s5_82_imag_r <= 22'd0;
        s5_83_real_r <= 22'd0;  s5_83_imag_r <= 22'd0;
        s5_84_real_r <= 22'd0;  s5_84_imag_r <= 22'd0;
        s5_85_real_r <= 22'd0;  s5_85_imag_r <= 22'd0;
        s5_86_real_r <= 22'd0;  s5_86_imag_r <= 22'd0;
        s5_87_real_r <= 22'd0;  s5_87_imag_r <= 22'd0;
        s5_88_real_r <= 22'd0;  s5_88_imag_r <= 22'd0;
        s5_89_real_r <= 22'd0;  s5_89_imag_r <= 22'd0;
        s5_90_real_r <= 22'd0;  s5_90_imag_r <= 22'd0;
        s5_91_real_r <= 22'd0;  s5_91_imag_r <= 22'd0;
        s5_92_real_r <= 22'd0;  s5_92_imag_r <= 22'd0;
        s5_93_real_r <= 22'd0;  s5_93_imag_r <= 22'd0;
        s5_94_real_r <= 22'd0;  s5_94_imag_r <= 22'd0;
        s5_95_real_r <= 22'd0;  s5_95_imag_r <= 22'd0;
        s5_96_real_r <= 22'd0;  s5_96_imag_r <= 22'd0;
        s5_97_real_r <= 22'd0;  s5_97_imag_r <= 22'd0;
        s5_98_real_r <= 22'd0;  s5_98_imag_r <= 22'd0;
        s5_99_real_r <= 22'd0;  s5_99_imag_r <= 22'd0;
        s5_100_real_r <= 22'd0;  s5_100_imag_r <= 22'd0;
        s5_101_real_r <= 22'd0;  s5_101_imag_r <= 22'd0;
        s5_102_real_r <= 22'd0;  s5_102_imag_r <= 22'd0;
        s5_103_real_r <= 22'd0;  s5_103_imag_r <= 22'd0;
        s5_104_real_r <= 22'd0;  s5_104_imag_r <= 22'd0;
        s5_105_real_r <= 22'd0;  s5_105_imag_r <= 22'd0;
        s5_106_real_r <= 22'd0;  s5_106_imag_r <= 22'd0;
        s5_107_real_r <= 22'd0;  s5_107_imag_r <= 22'd0;
        s5_108_real_r <= 22'd0;  s5_108_imag_r <= 22'd0;
        s5_109_real_r <= 22'd0;  s5_109_imag_r <= 22'd0;
        s5_110_real_r <= 22'd0;  s5_110_imag_r <= 22'd0;
        s5_111_real_r <= 22'd0;  s5_111_imag_r <= 22'd0;
        s5_112_real_r <= 22'd0;  s5_112_imag_r <= 22'd0;
        s5_113_real_r <= 22'd0;  s5_113_imag_r <= 22'd0;
        s5_114_real_r <= 22'd0;  s5_114_imag_r <= 22'd0;
        s5_115_real_r <= 22'd0;  s5_115_imag_r <= 22'd0;
        s5_116_real_r <= 22'd0;  s5_116_imag_r <= 22'd0;
        s5_117_real_r <= 22'd0;  s5_117_imag_r <= 22'd0;
        s5_118_real_r <= 22'd0;  s5_118_imag_r <= 22'd0;
        s5_119_real_r <= 22'd0;  s5_119_imag_r <= 22'd0;
        s5_120_real_r <= 22'd0;  s5_120_imag_r <= 22'd0;
        s5_121_real_r <= 22'd0;  s5_121_imag_r <= 22'd0;
        s5_122_real_r <= 22'd0;  s5_122_imag_r <= 22'd0;
        s5_123_real_r <= 22'd0;  s5_123_imag_r <= 22'd0;
        s5_124_real_r <= 22'd0;  s5_124_imag_r <= 22'd0;
        s5_125_real_r <= 22'd0;  s5_125_imag_r <= 22'd0;
        s5_126_real_r <= 22'd0;  s5_126_imag_r <= 22'd0;
        s5_127_real_r <= 22'd0;  s5_127_imag_r <= 22'd0;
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
        s5_32_real_r <= s5_32_real;  s5_32_imag_r <= s5_32_imag;
        s5_33_real_r <= s5_33_real;  s5_33_imag_r <= s5_33_imag;
        s5_34_real_r <= s5_34_real;  s5_34_imag_r <= s5_34_imag;
        s5_35_real_r <= s5_35_real;  s5_35_imag_r <= s5_35_imag;
        s5_36_real_r <= s5_36_real;  s5_36_imag_r <= s5_36_imag;
        s5_37_real_r <= s5_37_real;  s5_37_imag_r <= s5_37_imag;
        s5_38_real_r <= s5_38_real;  s5_38_imag_r <= s5_38_imag;
        s5_39_real_r <= s5_39_real;  s5_39_imag_r <= s5_39_imag;
        s5_40_real_r <= s5_40_real;  s5_40_imag_r <= s5_40_imag;
        s5_41_real_r <= s5_41_real;  s5_41_imag_r <= s5_41_imag;
        s5_42_real_r <= s5_42_real;  s5_42_imag_r <= s5_42_imag;
        s5_43_real_r <= s5_43_real;  s5_43_imag_r <= s5_43_imag;
        s5_44_real_r <= s5_44_real;  s5_44_imag_r <= s5_44_imag;
        s5_45_real_r <= s5_45_real;  s5_45_imag_r <= s5_45_imag;
        s5_46_real_r <= s5_46_real;  s5_46_imag_r <= s5_46_imag;
        s5_47_real_r <= s5_47_real;  s5_47_imag_r <= s5_47_imag;
        s5_48_real_r <= s5_48_real;  s5_48_imag_r <= s5_48_imag;
        s5_49_real_r <= s5_49_real;  s5_49_imag_r <= s5_49_imag;
        s5_50_real_r <= s5_50_real;  s5_50_imag_r <= s5_50_imag;
        s5_51_real_r <= s5_51_real;  s5_51_imag_r <= s5_51_imag;
        s5_52_real_r <= s5_52_real;  s5_52_imag_r <= s5_52_imag;
        s5_53_real_r <= s5_53_real;  s5_53_imag_r <= s5_53_imag;
        s5_54_real_r <= s5_54_real;  s5_54_imag_r <= s5_54_imag;
        s5_55_real_r <= s5_55_real;  s5_55_imag_r <= s5_55_imag;
        s5_56_real_r <= s5_56_real;  s5_56_imag_r <= s5_56_imag;
        s5_57_real_r <= s5_57_real;  s5_57_imag_r <= s5_57_imag;
        s5_58_real_r <= s5_58_real;  s5_58_imag_r <= s5_58_imag;
        s5_59_real_r <= s5_59_real;  s5_59_imag_r <= s5_59_imag;
        s5_60_real_r <= s5_60_real;  s5_60_imag_r <= s5_60_imag;
        s5_61_real_r <= s5_61_real;  s5_61_imag_r <= s5_61_imag;
        s5_62_real_r <= s5_62_real;  s5_62_imag_r <= s5_62_imag;
        s5_63_real_r <= s5_63_real;  s5_63_imag_r <= s5_63_imag;
        s5_64_real_r <= s5_64_real;  s5_64_imag_r <= s5_64_imag;
        s5_65_real_r <= s5_65_real;  s5_65_imag_r <= s5_65_imag;
        s5_66_real_r <= s5_66_real;  s5_66_imag_r <= s5_66_imag;
        s5_67_real_r <= s5_67_real;  s5_67_imag_r <= s5_67_imag;
        s5_68_real_r <= s5_68_real;  s5_68_imag_r <= s5_68_imag;
        s5_69_real_r <= s5_69_real;  s5_69_imag_r <= s5_69_imag;
        s5_70_real_r <= s5_70_real;  s5_70_imag_r <= s5_70_imag;
        s5_71_real_r <= s5_71_real;  s5_71_imag_r <= s5_71_imag;
        s5_72_real_r <= s5_72_real;  s5_72_imag_r <= s5_72_imag;
        s5_73_real_r <= s5_73_real;  s5_73_imag_r <= s5_73_imag;
        s5_74_real_r <= s5_74_real;  s5_74_imag_r <= s5_74_imag;
        s5_75_real_r <= s5_75_real;  s5_75_imag_r <= s5_75_imag;
        s5_76_real_r <= s5_76_real;  s5_76_imag_r <= s5_76_imag;
        s5_77_real_r <= s5_77_real;  s5_77_imag_r <= s5_77_imag;
        s5_78_real_r <= s5_78_real;  s5_78_imag_r <= s5_78_imag;
        s5_79_real_r <= s5_79_real;  s5_79_imag_r <= s5_79_imag;
        s5_80_real_r <= s5_80_real;  s5_80_imag_r <= s5_80_imag;
        s5_81_real_r <= s5_81_real;  s5_81_imag_r <= s5_81_imag;
        s5_82_real_r <= s5_82_real;  s5_82_imag_r <= s5_82_imag;
        s5_83_real_r <= s5_83_real;  s5_83_imag_r <= s5_83_imag;
        s5_84_real_r <= s5_84_real;  s5_84_imag_r <= s5_84_imag;
        s5_85_real_r <= s5_85_real;  s5_85_imag_r <= s5_85_imag;
        s5_86_real_r <= s5_86_real;  s5_86_imag_r <= s5_86_imag;
        s5_87_real_r <= s5_87_real;  s5_87_imag_r <= s5_87_imag;
        s5_88_real_r <= s5_88_real;  s5_88_imag_r <= s5_88_imag;
        s5_89_real_r <= s5_89_real;  s5_89_imag_r <= s5_89_imag;
        s5_90_real_r <= s5_90_real;  s5_90_imag_r <= s5_90_imag;
        s5_91_real_r <= s5_91_real;  s5_91_imag_r <= s5_91_imag;
        s5_92_real_r <= s5_92_real;  s5_92_imag_r <= s5_92_imag;
        s5_93_real_r <= s5_93_real;  s5_93_imag_r <= s5_93_imag;
        s5_94_real_r <= s5_94_real;  s5_94_imag_r <= s5_94_imag;
        s5_95_real_r <= s5_95_real;  s5_95_imag_r <= s5_95_imag;
        s5_96_real_r <= s5_96_real;  s5_96_imag_r <= s5_96_imag;
        s5_97_real_r <= s5_97_real;  s5_97_imag_r <= s5_97_imag;
        s5_98_real_r <= s5_98_real;  s5_98_imag_r <= s5_98_imag;
        s5_99_real_r <= s5_99_real;  s5_99_imag_r <= s5_99_imag;
        s5_100_real_r <= s5_100_real;  s5_100_imag_r <= s5_100_imag;
        s5_101_real_r <= s5_101_real;  s5_101_imag_r <= s5_101_imag;
        s5_102_real_r <= s5_102_real;  s5_102_imag_r <= s5_102_imag;
        s5_103_real_r <= s5_103_real;  s5_103_imag_r <= s5_103_imag;
        s5_104_real_r <= s5_104_real;  s5_104_imag_r <= s5_104_imag;
        s5_105_real_r <= s5_105_real;  s5_105_imag_r <= s5_105_imag;
        s5_106_real_r <= s5_106_real;  s5_106_imag_r <= s5_106_imag;
        s5_107_real_r <= s5_107_real;  s5_107_imag_r <= s5_107_imag;
        s5_108_real_r <= s5_108_real;  s5_108_imag_r <= s5_108_imag;
        s5_109_real_r <= s5_109_real;  s5_109_imag_r <= s5_109_imag;
        s5_110_real_r <= s5_110_real;  s5_110_imag_r <= s5_110_imag;
        s5_111_real_r <= s5_111_real;  s5_111_imag_r <= s5_111_imag;
        s5_112_real_r <= s5_112_real;  s5_112_imag_r <= s5_112_imag;
        s5_113_real_r <= s5_113_real;  s5_113_imag_r <= s5_113_imag;
        s5_114_real_r <= s5_114_real;  s5_114_imag_r <= s5_114_imag;
        s5_115_real_r <= s5_115_real;  s5_115_imag_r <= s5_115_imag;
        s5_116_real_r <= s5_116_real;  s5_116_imag_r <= s5_116_imag;
        s5_117_real_r <= s5_117_real;  s5_117_imag_r <= s5_117_imag;
        s5_118_real_r <= s5_118_real;  s5_118_imag_r <= s5_118_imag;
        s5_119_real_r <= s5_119_real;  s5_119_imag_r <= s5_119_imag;
        s5_120_real_r <= s5_120_real;  s5_120_imag_r <= s5_120_imag;
        s5_121_real_r <= s5_121_real;  s5_121_imag_r <= s5_121_imag;
        s5_122_real_r <= s5_122_real;  s5_122_imag_r <= s5_122_imag;
        s5_123_real_r <= s5_123_real;  s5_123_imag_r <= s5_123_imag;
        s5_124_real_r <= s5_124_real;  s5_124_imag_r <= s5_124_imag;
        s5_125_real_r <= s5_125_real;  s5_125_imag_r <= s5_125_imag;
        s5_126_real_r <= s5_126_real;  s5_126_imag_r <= s5_126_imag;
        s5_127_real_r <= s5_127_real;  s5_127_imag_r <= s5_127_imag;
    end
end

// ============================================================
// Stage 6: 64 butterflies, 22-bit input -> 23-bit output
// ============================================================
wire signed [22:0] s6_0_real,  s6_0_imag,  s6_1_real,  s6_1_imag,  s6_2_real,  s6_2_imag,  s6_3_real,  s6_3_imag,  
                   s6_4_real,  s6_4_imag,  s6_5_real,  s6_5_imag,  s6_6_real,  s6_6_imag,  s6_7_real,  s6_7_imag,  
                   s6_8_real,  s6_8_imag,  s6_9_real,  s6_9_imag,  s6_10_real,  s6_10_imag,  s6_11_real,  s6_11_imag,  
                   s6_12_real,  s6_12_imag,  s6_13_real,  s6_13_imag,  s6_14_real,  s6_14_imag,  s6_15_real,  s6_15_imag,  
                   s6_16_real,  s6_16_imag,  s6_17_real,  s6_17_imag,  s6_18_real,  s6_18_imag,  s6_19_real,  s6_19_imag,  
                   s6_20_real,  s6_20_imag,  s6_21_real,  s6_21_imag,  s6_22_real,  s6_22_imag,  s6_23_real,  s6_23_imag,  
                   s6_24_real,  s6_24_imag,  s6_25_real,  s6_25_imag,  s6_26_real,  s6_26_imag,  s6_27_real,  s6_27_imag,  
                   s6_28_real,  s6_28_imag,  s6_29_real,  s6_29_imag,  s6_30_real,  s6_30_imag,  s6_31_real,  s6_31_imag,  
                   s6_32_real,  s6_32_imag,  s6_33_real,  s6_33_imag,  s6_34_real,  s6_34_imag,  s6_35_real,  s6_35_imag,  
                   s6_36_real,  s6_36_imag,  s6_37_real,  s6_37_imag,  s6_38_real,  s6_38_imag,  s6_39_real,  s6_39_imag,  
                   s6_40_real,  s6_40_imag,  s6_41_real,  s6_41_imag,  s6_42_real,  s6_42_imag,  s6_43_real,  s6_43_imag,  
                   s6_44_real,  s6_44_imag,  s6_45_real,  s6_45_imag,  s6_46_real,  s6_46_imag,  s6_47_real,  s6_47_imag,  
                   s6_48_real,  s6_48_imag,  s6_49_real,  s6_49_imag,  s6_50_real,  s6_50_imag,  s6_51_real,  s6_51_imag,  
                   s6_52_real,  s6_52_imag,  s6_53_real,  s6_53_imag,  s6_54_real,  s6_54_imag,  s6_55_real,  s6_55_imag,  
                   s6_56_real,  s6_56_imag,  s6_57_real,  s6_57_imag,  s6_58_real,  s6_58_imag,  s6_59_real,  s6_59_imag,  
                   s6_60_real,  s6_60_imag,  s6_61_real,  s6_61_imag,  s6_62_real,  s6_62_imag,  s6_63_real,  s6_63_imag,  
                   s6_64_real,  s6_64_imag,  s6_65_real,  s6_65_imag,  s6_66_real,  s6_66_imag,  s6_67_real,  s6_67_imag,  
                   s6_68_real,  s6_68_imag,  s6_69_real,  s6_69_imag,  s6_70_real,  s6_70_imag,  s6_71_real,  s6_71_imag,  
                   s6_72_real,  s6_72_imag,  s6_73_real,  s6_73_imag,  s6_74_real,  s6_74_imag,  s6_75_real,  s6_75_imag,  
                   s6_76_real,  s6_76_imag,  s6_77_real,  s6_77_imag,  s6_78_real,  s6_78_imag,  s6_79_real,  s6_79_imag,  
                   s6_80_real,  s6_80_imag,  s6_81_real,  s6_81_imag,  s6_82_real,  s6_82_imag,  s6_83_real,  s6_83_imag,  
                   s6_84_real,  s6_84_imag,  s6_85_real,  s6_85_imag,  s6_86_real,  s6_86_imag,  s6_87_real,  s6_87_imag,  
                   s6_88_real,  s6_88_imag,  s6_89_real,  s6_89_imag,  s6_90_real,  s6_90_imag,  s6_91_real,  s6_91_imag,  
                   s6_92_real,  s6_92_imag,  s6_93_real,  s6_93_imag,  s6_94_real,  s6_94_imag,  s6_95_real,  s6_95_imag,  
                   s6_96_real,  s6_96_imag,  s6_97_real,  s6_97_imag,  s6_98_real,  s6_98_imag,  s6_99_real,  s6_99_imag,  
                   s6_100_real,  s6_100_imag,  s6_101_real,  s6_101_imag,  s6_102_real,  s6_102_imag,  s6_103_real,  s6_103_imag,  
                   s6_104_real,  s6_104_imag,  s6_105_real,  s6_105_imag,  s6_106_real,  s6_106_imag,  s6_107_real,  s6_107_imag,  
                   s6_108_real,  s6_108_imag,  s6_109_real,  s6_109_imag,  s6_110_real,  s6_110_imag,  s6_111_real,  s6_111_imag,  
                   s6_112_real,  s6_112_imag,  s6_113_real,  s6_113_imag,  s6_114_real,  s6_114_imag,  s6_115_real,  s6_115_imag,  
                   s6_116_real,  s6_116_imag,  s6_117_real,  s6_117_imag,  s6_118_real,  s6_118_imag,  s6_119_real,  s6_119_imag,  
                   s6_120_real,  s6_120_imag,  s6_121_real,  s6_121_imag,  s6_122_real,  s6_122_imag,  s6_123_real,  s6_123_imag,  
                   s6_124_real,  s6_124_imag,  s6_125_real,  s6_125_imag,  s6_126_real,  s6_126_imag,  s6_127_real,  s6_127_imag;

butterfly #(.IWIDTH(22)) bf_s6_0 (.x_real(s5_0_real_r), .x_imag(s5_0_imag_r), .y_real(s5_32_real_r), .y_imag(s5_32_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s6_0_real), .p_imag(s6_0_imag), .q_real(s6_32_real), .q_imag(s6_32_imag));
butterfly #(.IWIDTH(22)) bf_s6_1 (.x_real(s5_1_real_r), .x_imag(s5_1_imag_r), .y_real(s5_33_real_r), .y_imag(s5_33_imag_r), .w_real(W128_2_REAL), .w_imag(W128_2_IMAG), .p_real(s6_1_real), .p_imag(s6_1_imag), .q_real(s6_33_real), .q_imag(s6_33_imag));
butterfly #(.IWIDTH(22)) bf_s6_2 (.x_real(s5_2_real_r), .x_imag(s5_2_imag_r), .y_real(s5_34_real_r), .y_imag(s5_34_imag_r), .w_real(W128_4_REAL), .w_imag(W128_4_IMAG), .p_real(s6_2_real), .p_imag(s6_2_imag), .q_real(s6_34_real), .q_imag(s6_34_imag));
butterfly #(.IWIDTH(22)) bf_s6_3 (.x_real(s5_3_real_r), .x_imag(s5_3_imag_r), .y_real(s5_35_real_r), .y_imag(s5_35_imag_r), .w_real(W128_6_REAL), .w_imag(W128_6_IMAG), .p_real(s6_3_real), .p_imag(s6_3_imag), .q_real(s6_35_real), .q_imag(s6_35_imag));
butterfly #(.IWIDTH(22)) bf_s6_4 (.x_real(s5_4_real_r), .x_imag(s5_4_imag_r), .y_real(s5_36_real_r), .y_imag(s5_36_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s6_4_real), .p_imag(s6_4_imag), .q_real(s6_36_real), .q_imag(s6_36_imag));
butterfly #(.IWIDTH(22)) bf_s6_5 (.x_real(s5_5_real_r), .x_imag(s5_5_imag_r), .y_real(s5_37_real_r), .y_imag(s5_37_imag_r), .w_real(W128_10_REAL), .w_imag(W128_10_IMAG), .p_real(s6_5_real), .p_imag(s6_5_imag), .q_real(s6_37_real), .q_imag(s6_37_imag));
butterfly #(.IWIDTH(22)) bf_s6_6 (.x_real(s5_6_real_r), .x_imag(s5_6_imag_r), .y_real(s5_38_real_r), .y_imag(s5_38_imag_r), .w_real(W128_12_REAL), .w_imag(W128_12_IMAG), .p_real(s6_6_real), .p_imag(s6_6_imag), .q_real(s6_38_real), .q_imag(s6_38_imag));
butterfly #(.IWIDTH(22)) bf_s6_7 (.x_real(s5_7_real_r), .x_imag(s5_7_imag_r), .y_real(s5_39_real_r), .y_imag(s5_39_imag_r), .w_real(W128_14_REAL), .w_imag(W128_14_IMAG), .p_real(s6_7_real), .p_imag(s6_7_imag), .q_real(s6_39_real), .q_imag(s6_39_imag));
butterfly #(.IWIDTH(22)) bf_s6_8 (.x_real(s5_8_real_r), .x_imag(s5_8_imag_r), .y_real(s5_40_real_r), .y_imag(s5_40_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s6_8_real), .p_imag(s6_8_imag), .q_real(s6_40_real), .q_imag(s6_40_imag));
butterfly #(.IWIDTH(22)) bf_s6_9 (.x_real(s5_9_real_r), .x_imag(s5_9_imag_r), .y_real(s5_41_real_r), .y_imag(s5_41_imag_r), .w_real(W128_18_REAL), .w_imag(W128_18_IMAG), .p_real(s6_9_real), .p_imag(s6_9_imag), .q_real(s6_41_real), .q_imag(s6_41_imag));
butterfly #(.IWIDTH(22)) bf_s6_10 (.x_real(s5_10_real_r), .x_imag(s5_10_imag_r), .y_real(s5_42_real_r), .y_imag(s5_42_imag_r), .w_real(W128_20_REAL), .w_imag(W128_20_IMAG), .p_real(s6_10_real), .p_imag(s6_10_imag), .q_real(s6_42_real), .q_imag(s6_42_imag));
butterfly #(.IWIDTH(22)) bf_s6_11 (.x_real(s5_11_real_r), .x_imag(s5_11_imag_r), .y_real(s5_43_real_r), .y_imag(s5_43_imag_r), .w_real(W128_22_REAL), .w_imag(W128_22_IMAG), .p_real(s6_11_real), .p_imag(s6_11_imag), .q_real(s6_43_real), .q_imag(s6_43_imag));
butterfly #(.IWIDTH(22)) bf_s6_12 (.x_real(s5_12_real_r), .x_imag(s5_12_imag_r), .y_real(s5_44_real_r), .y_imag(s5_44_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s6_12_real), .p_imag(s6_12_imag), .q_real(s6_44_real), .q_imag(s6_44_imag));
butterfly #(.IWIDTH(22)) bf_s6_13 (.x_real(s5_13_real_r), .x_imag(s5_13_imag_r), .y_real(s5_45_real_r), .y_imag(s5_45_imag_r), .w_real(W128_26_REAL), .w_imag(W128_26_IMAG), .p_real(s6_13_real), .p_imag(s6_13_imag), .q_real(s6_45_real), .q_imag(s6_45_imag));
butterfly #(.IWIDTH(22)) bf_s6_14 (.x_real(s5_14_real_r), .x_imag(s5_14_imag_r), .y_real(s5_46_real_r), .y_imag(s5_46_imag_r), .w_real(W128_28_REAL), .w_imag(W128_28_IMAG), .p_real(s6_14_real), .p_imag(s6_14_imag), .q_real(s6_46_real), .q_imag(s6_46_imag));
butterfly #(.IWIDTH(22)) bf_s6_15 (.x_real(s5_15_real_r), .x_imag(s5_15_imag_r), .y_real(s5_47_real_r), .y_imag(s5_47_imag_r), .w_real(W128_30_REAL), .w_imag(W128_30_IMAG), .p_real(s6_15_real), .p_imag(s6_15_imag), .q_real(s6_47_real), .q_imag(s6_47_imag));
butterfly #(.IWIDTH(22)) bf_s6_16 (.x_real(s5_16_real_r), .x_imag(s5_16_imag_r), .y_real(s5_48_real_r), .y_imag(s5_48_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s6_16_real), .p_imag(s6_16_imag), .q_real(s6_48_real), .q_imag(s6_48_imag));
butterfly #(.IWIDTH(22)) bf_s6_17 (.x_real(s5_17_real_r), .x_imag(s5_17_imag_r), .y_real(s5_49_real_r), .y_imag(s5_49_imag_r), .w_real(W128_34_REAL), .w_imag(W128_34_IMAG), .p_real(s6_17_real), .p_imag(s6_17_imag), .q_real(s6_49_real), .q_imag(s6_49_imag));
butterfly #(.IWIDTH(22)) bf_s6_18 (.x_real(s5_18_real_r), .x_imag(s5_18_imag_r), .y_real(s5_50_real_r), .y_imag(s5_50_imag_r), .w_real(W128_36_REAL), .w_imag(W128_36_IMAG), .p_real(s6_18_real), .p_imag(s6_18_imag), .q_real(s6_50_real), .q_imag(s6_50_imag));
butterfly #(.IWIDTH(22)) bf_s6_19 (.x_real(s5_19_real_r), .x_imag(s5_19_imag_r), .y_real(s5_51_real_r), .y_imag(s5_51_imag_r), .w_real(W128_38_REAL), .w_imag(W128_38_IMAG), .p_real(s6_19_real), .p_imag(s6_19_imag), .q_real(s6_51_real), .q_imag(s6_51_imag));
butterfly #(.IWIDTH(22)) bf_s6_20 (.x_real(s5_20_real_r), .x_imag(s5_20_imag_r), .y_real(s5_52_real_r), .y_imag(s5_52_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s6_20_real), .p_imag(s6_20_imag), .q_real(s6_52_real), .q_imag(s6_52_imag));
butterfly #(.IWIDTH(22)) bf_s6_21 (.x_real(s5_21_real_r), .x_imag(s5_21_imag_r), .y_real(s5_53_real_r), .y_imag(s5_53_imag_r), .w_real(W128_42_REAL), .w_imag(W128_42_IMAG), .p_real(s6_21_real), .p_imag(s6_21_imag), .q_real(s6_53_real), .q_imag(s6_53_imag));
butterfly #(.IWIDTH(22)) bf_s6_22 (.x_real(s5_22_real_r), .x_imag(s5_22_imag_r), .y_real(s5_54_real_r), .y_imag(s5_54_imag_r), .w_real(W128_44_REAL), .w_imag(W128_44_IMAG), .p_real(s6_22_real), .p_imag(s6_22_imag), .q_real(s6_54_real), .q_imag(s6_54_imag));
butterfly #(.IWIDTH(22)) bf_s6_23 (.x_real(s5_23_real_r), .x_imag(s5_23_imag_r), .y_real(s5_55_real_r), .y_imag(s5_55_imag_r), .w_real(W128_46_REAL), .w_imag(W128_46_IMAG), .p_real(s6_23_real), .p_imag(s6_23_imag), .q_real(s6_55_real), .q_imag(s6_55_imag));
butterfly #(.IWIDTH(22)) bf_s6_24 (.x_real(s5_24_real_r), .x_imag(s5_24_imag_r), .y_real(s5_56_real_r), .y_imag(s5_56_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s6_24_real), .p_imag(s6_24_imag), .q_real(s6_56_real), .q_imag(s6_56_imag));
butterfly #(.IWIDTH(22)) bf_s6_25 (.x_real(s5_25_real_r), .x_imag(s5_25_imag_r), .y_real(s5_57_real_r), .y_imag(s5_57_imag_r), .w_real(W128_50_REAL), .w_imag(W128_50_IMAG), .p_real(s6_25_real), .p_imag(s6_25_imag), .q_real(s6_57_real), .q_imag(s6_57_imag));
butterfly #(.IWIDTH(22)) bf_s6_26 (.x_real(s5_26_real_r), .x_imag(s5_26_imag_r), .y_real(s5_58_real_r), .y_imag(s5_58_imag_r), .w_real(W128_52_REAL), .w_imag(W128_52_IMAG), .p_real(s6_26_real), .p_imag(s6_26_imag), .q_real(s6_58_real), .q_imag(s6_58_imag));
butterfly #(.IWIDTH(22)) bf_s6_27 (.x_real(s5_27_real_r), .x_imag(s5_27_imag_r), .y_real(s5_59_real_r), .y_imag(s5_59_imag_r), .w_real(W128_54_REAL), .w_imag(W128_54_IMAG), .p_real(s6_27_real), .p_imag(s6_27_imag), .q_real(s6_59_real), .q_imag(s6_59_imag));
butterfly #(.IWIDTH(22)) bf_s6_28 (.x_real(s5_28_real_r), .x_imag(s5_28_imag_r), .y_real(s5_60_real_r), .y_imag(s5_60_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s6_28_real), .p_imag(s6_28_imag), .q_real(s6_60_real), .q_imag(s6_60_imag));
butterfly #(.IWIDTH(22)) bf_s6_29 (.x_real(s5_29_real_r), .x_imag(s5_29_imag_r), .y_real(s5_61_real_r), .y_imag(s5_61_imag_r), .w_real(W128_58_REAL), .w_imag(W128_58_IMAG), .p_real(s6_29_real), .p_imag(s6_29_imag), .q_real(s6_61_real), .q_imag(s6_61_imag));
butterfly #(.IWIDTH(22)) bf_s6_30 (.x_real(s5_30_real_r), .x_imag(s5_30_imag_r), .y_real(s5_62_real_r), .y_imag(s5_62_imag_r), .w_real(W128_60_REAL), .w_imag(W128_60_IMAG), .p_real(s6_30_real), .p_imag(s6_30_imag), .q_real(s6_62_real), .q_imag(s6_62_imag));
butterfly #(.IWIDTH(22)) bf_s6_31 (.x_real(s5_31_real_r), .x_imag(s5_31_imag_r), .y_real(s5_63_real_r), .y_imag(s5_63_imag_r), .w_real(W128_62_REAL), .w_imag(W128_62_IMAG), .p_real(s6_31_real), .p_imag(s6_31_imag), .q_real(s6_63_real), .q_imag(s6_63_imag));
butterfly #(.IWIDTH(22)) bf_s6_32 (.x_real(s5_64_real_r), .x_imag(s5_64_imag_r), .y_real(s5_96_real_r), .y_imag(s5_96_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s6_64_real), .p_imag(s6_64_imag), .q_real(s6_96_real), .q_imag(s6_96_imag));
butterfly #(.IWIDTH(22)) bf_s6_33 (.x_real(s5_65_real_r), .x_imag(s5_65_imag_r), .y_real(s5_97_real_r), .y_imag(s5_97_imag_r), .w_real(W128_2_REAL), .w_imag(W128_2_IMAG), .p_real(s6_65_real), .p_imag(s6_65_imag), .q_real(s6_97_real), .q_imag(s6_97_imag));
butterfly #(.IWIDTH(22)) bf_s6_34 (.x_real(s5_66_real_r), .x_imag(s5_66_imag_r), .y_real(s5_98_real_r), .y_imag(s5_98_imag_r), .w_real(W128_4_REAL), .w_imag(W128_4_IMAG), .p_real(s6_66_real), .p_imag(s6_66_imag), .q_real(s6_98_real), .q_imag(s6_98_imag));
butterfly #(.IWIDTH(22)) bf_s6_35 (.x_real(s5_67_real_r), .x_imag(s5_67_imag_r), .y_real(s5_99_real_r), .y_imag(s5_99_imag_r), .w_real(W128_6_REAL), .w_imag(W128_6_IMAG), .p_real(s6_67_real), .p_imag(s6_67_imag), .q_real(s6_99_real), .q_imag(s6_99_imag));
butterfly #(.IWIDTH(22)) bf_s6_36 (.x_real(s5_68_real_r), .x_imag(s5_68_imag_r), .y_real(s5_100_real_r), .y_imag(s5_100_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s6_68_real), .p_imag(s6_68_imag), .q_real(s6_100_real), .q_imag(s6_100_imag));
butterfly #(.IWIDTH(22)) bf_s6_37 (.x_real(s5_69_real_r), .x_imag(s5_69_imag_r), .y_real(s5_101_real_r), .y_imag(s5_101_imag_r), .w_real(W128_10_REAL), .w_imag(W128_10_IMAG), .p_real(s6_69_real), .p_imag(s6_69_imag), .q_real(s6_101_real), .q_imag(s6_101_imag));
butterfly #(.IWIDTH(22)) bf_s6_38 (.x_real(s5_70_real_r), .x_imag(s5_70_imag_r), .y_real(s5_102_real_r), .y_imag(s5_102_imag_r), .w_real(W128_12_REAL), .w_imag(W128_12_IMAG), .p_real(s6_70_real), .p_imag(s6_70_imag), .q_real(s6_102_real), .q_imag(s6_102_imag));
butterfly #(.IWIDTH(22)) bf_s6_39 (.x_real(s5_71_real_r), .x_imag(s5_71_imag_r), .y_real(s5_103_real_r), .y_imag(s5_103_imag_r), .w_real(W128_14_REAL), .w_imag(W128_14_IMAG), .p_real(s6_71_real), .p_imag(s6_71_imag), .q_real(s6_103_real), .q_imag(s6_103_imag));
butterfly #(.IWIDTH(22)) bf_s6_40 (.x_real(s5_72_real_r), .x_imag(s5_72_imag_r), .y_real(s5_104_real_r), .y_imag(s5_104_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s6_72_real), .p_imag(s6_72_imag), .q_real(s6_104_real), .q_imag(s6_104_imag));
butterfly #(.IWIDTH(22)) bf_s6_41 (.x_real(s5_73_real_r), .x_imag(s5_73_imag_r), .y_real(s5_105_real_r), .y_imag(s5_105_imag_r), .w_real(W128_18_REAL), .w_imag(W128_18_IMAG), .p_real(s6_73_real), .p_imag(s6_73_imag), .q_real(s6_105_real), .q_imag(s6_105_imag));
butterfly #(.IWIDTH(22)) bf_s6_42 (.x_real(s5_74_real_r), .x_imag(s5_74_imag_r), .y_real(s5_106_real_r), .y_imag(s5_106_imag_r), .w_real(W128_20_REAL), .w_imag(W128_20_IMAG), .p_real(s6_74_real), .p_imag(s6_74_imag), .q_real(s6_106_real), .q_imag(s6_106_imag));
butterfly #(.IWIDTH(22)) bf_s6_43 (.x_real(s5_75_real_r), .x_imag(s5_75_imag_r), .y_real(s5_107_real_r), .y_imag(s5_107_imag_r), .w_real(W128_22_REAL), .w_imag(W128_22_IMAG), .p_real(s6_75_real), .p_imag(s6_75_imag), .q_real(s6_107_real), .q_imag(s6_107_imag));
butterfly #(.IWIDTH(22)) bf_s6_44 (.x_real(s5_76_real_r), .x_imag(s5_76_imag_r), .y_real(s5_108_real_r), .y_imag(s5_108_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s6_76_real), .p_imag(s6_76_imag), .q_real(s6_108_real), .q_imag(s6_108_imag));
butterfly #(.IWIDTH(22)) bf_s6_45 (.x_real(s5_77_real_r), .x_imag(s5_77_imag_r), .y_real(s5_109_real_r), .y_imag(s5_109_imag_r), .w_real(W128_26_REAL), .w_imag(W128_26_IMAG), .p_real(s6_77_real), .p_imag(s6_77_imag), .q_real(s6_109_real), .q_imag(s6_109_imag));
butterfly #(.IWIDTH(22)) bf_s6_46 (.x_real(s5_78_real_r), .x_imag(s5_78_imag_r), .y_real(s5_110_real_r), .y_imag(s5_110_imag_r), .w_real(W128_28_REAL), .w_imag(W128_28_IMAG), .p_real(s6_78_real), .p_imag(s6_78_imag), .q_real(s6_110_real), .q_imag(s6_110_imag));
butterfly #(.IWIDTH(22)) bf_s6_47 (.x_real(s5_79_real_r), .x_imag(s5_79_imag_r), .y_real(s5_111_real_r), .y_imag(s5_111_imag_r), .w_real(W128_30_REAL), .w_imag(W128_30_IMAG), .p_real(s6_79_real), .p_imag(s6_79_imag), .q_real(s6_111_real), .q_imag(s6_111_imag));
butterfly #(.IWIDTH(22)) bf_s6_48 (.x_real(s5_80_real_r), .x_imag(s5_80_imag_r), .y_real(s5_112_real_r), .y_imag(s5_112_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s6_80_real), .p_imag(s6_80_imag), .q_real(s6_112_real), .q_imag(s6_112_imag));
butterfly #(.IWIDTH(22)) bf_s6_49 (.x_real(s5_81_real_r), .x_imag(s5_81_imag_r), .y_real(s5_113_real_r), .y_imag(s5_113_imag_r), .w_real(W128_34_REAL), .w_imag(W128_34_IMAG), .p_real(s6_81_real), .p_imag(s6_81_imag), .q_real(s6_113_real), .q_imag(s6_113_imag));
butterfly #(.IWIDTH(22)) bf_s6_50 (.x_real(s5_82_real_r), .x_imag(s5_82_imag_r), .y_real(s5_114_real_r), .y_imag(s5_114_imag_r), .w_real(W128_36_REAL), .w_imag(W128_36_IMAG), .p_real(s6_82_real), .p_imag(s6_82_imag), .q_real(s6_114_real), .q_imag(s6_114_imag));
butterfly #(.IWIDTH(22)) bf_s6_51 (.x_real(s5_83_real_r), .x_imag(s5_83_imag_r), .y_real(s5_115_real_r), .y_imag(s5_115_imag_r), .w_real(W128_38_REAL), .w_imag(W128_38_IMAG), .p_real(s6_83_real), .p_imag(s6_83_imag), .q_real(s6_115_real), .q_imag(s6_115_imag));
butterfly #(.IWIDTH(22)) bf_s6_52 (.x_real(s5_84_real_r), .x_imag(s5_84_imag_r), .y_real(s5_116_real_r), .y_imag(s5_116_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s6_84_real), .p_imag(s6_84_imag), .q_real(s6_116_real), .q_imag(s6_116_imag));
butterfly #(.IWIDTH(22)) bf_s6_53 (.x_real(s5_85_real_r), .x_imag(s5_85_imag_r), .y_real(s5_117_real_r), .y_imag(s5_117_imag_r), .w_real(W128_42_REAL), .w_imag(W128_42_IMAG), .p_real(s6_85_real), .p_imag(s6_85_imag), .q_real(s6_117_real), .q_imag(s6_117_imag));
butterfly #(.IWIDTH(22)) bf_s6_54 (.x_real(s5_86_real_r), .x_imag(s5_86_imag_r), .y_real(s5_118_real_r), .y_imag(s5_118_imag_r), .w_real(W128_44_REAL), .w_imag(W128_44_IMAG), .p_real(s6_86_real), .p_imag(s6_86_imag), .q_real(s6_118_real), .q_imag(s6_118_imag));
butterfly #(.IWIDTH(22)) bf_s6_55 (.x_real(s5_87_real_r), .x_imag(s5_87_imag_r), .y_real(s5_119_real_r), .y_imag(s5_119_imag_r), .w_real(W128_46_REAL), .w_imag(W128_46_IMAG), .p_real(s6_87_real), .p_imag(s6_87_imag), .q_real(s6_119_real), .q_imag(s6_119_imag));
butterfly #(.IWIDTH(22)) bf_s6_56 (.x_real(s5_88_real_r), .x_imag(s5_88_imag_r), .y_real(s5_120_real_r), .y_imag(s5_120_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s6_88_real), .p_imag(s6_88_imag), .q_real(s6_120_real), .q_imag(s6_120_imag));
butterfly #(.IWIDTH(22)) bf_s6_57 (.x_real(s5_89_real_r), .x_imag(s5_89_imag_r), .y_real(s5_121_real_r), .y_imag(s5_121_imag_r), .w_real(W128_50_REAL), .w_imag(W128_50_IMAG), .p_real(s6_89_real), .p_imag(s6_89_imag), .q_real(s6_121_real), .q_imag(s6_121_imag));
butterfly #(.IWIDTH(22)) bf_s6_58 (.x_real(s5_90_real_r), .x_imag(s5_90_imag_r), .y_real(s5_122_real_r), .y_imag(s5_122_imag_r), .w_real(W128_52_REAL), .w_imag(W128_52_IMAG), .p_real(s6_90_real), .p_imag(s6_90_imag), .q_real(s6_122_real), .q_imag(s6_122_imag));
butterfly #(.IWIDTH(22)) bf_s6_59 (.x_real(s5_91_real_r), .x_imag(s5_91_imag_r), .y_real(s5_123_real_r), .y_imag(s5_123_imag_r), .w_real(W128_54_REAL), .w_imag(W128_54_IMAG), .p_real(s6_91_real), .p_imag(s6_91_imag), .q_real(s6_123_real), .q_imag(s6_123_imag));
butterfly #(.IWIDTH(22)) bf_s6_60 (.x_real(s5_92_real_r), .x_imag(s5_92_imag_r), .y_real(s5_124_real_r), .y_imag(s5_124_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s6_92_real), .p_imag(s6_92_imag), .q_real(s6_124_real), .q_imag(s6_124_imag));
butterfly #(.IWIDTH(22)) bf_s6_61 (.x_real(s5_93_real_r), .x_imag(s5_93_imag_r), .y_real(s5_125_real_r), .y_imag(s5_125_imag_r), .w_real(W128_58_REAL), .w_imag(W128_58_IMAG), .p_real(s6_93_real), .p_imag(s6_93_imag), .q_real(s6_125_real), .q_imag(s6_125_imag));
butterfly #(.IWIDTH(22)) bf_s6_62 (.x_real(s5_94_real_r), .x_imag(s5_94_imag_r), .y_real(s5_126_real_r), .y_imag(s5_126_imag_r), .w_real(W128_60_REAL), .w_imag(W128_60_IMAG), .p_real(s6_94_real), .p_imag(s6_94_imag), .q_real(s6_126_real), .q_imag(s6_126_imag));
butterfly #(.IWIDTH(22)) bf_s6_63 (.x_real(s5_95_real_r), .x_imag(s5_95_imag_r), .y_real(s5_127_real_r), .y_imag(s5_127_imag_r), .w_real(W128_62_REAL), .w_imag(W128_62_IMAG), .p_real(s6_95_real), .p_imag(s6_95_imag), .q_real(s6_127_real), .q_imag(s6_127_imag));

// Pipeline registers after Stage 6
reg signed [22:0] s6_0_real_r, s6_0_imag_r;
reg signed [22:0] s6_1_real_r, s6_1_imag_r;
reg signed [22:0] s6_2_real_r, s6_2_imag_r;
reg signed [22:0] s6_3_real_r, s6_3_imag_r;
reg signed [22:0] s6_4_real_r, s6_4_imag_r;
reg signed [22:0] s6_5_real_r, s6_5_imag_r;
reg signed [22:0] s6_6_real_r, s6_6_imag_r;
reg signed [22:0] s6_7_real_r, s6_7_imag_r;
reg signed [22:0] s6_8_real_r, s6_8_imag_r;
reg signed [22:0] s6_9_real_r, s6_9_imag_r;
reg signed [22:0] s6_10_real_r, s6_10_imag_r;
reg signed [22:0] s6_11_real_r, s6_11_imag_r;
reg signed [22:0] s6_12_real_r, s6_12_imag_r;
reg signed [22:0] s6_13_real_r, s6_13_imag_r;
reg signed [22:0] s6_14_real_r, s6_14_imag_r;
reg signed [22:0] s6_15_real_r, s6_15_imag_r;
reg signed [22:0] s6_16_real_r, s6_16_imag_r;
reg signed [22:0] s6_17_real_r, s6_17_imag_r;
reg signed [22:0] s6_18_real_r, s6_18_imag_r;
reg signed [22:0] s6_19_real_r, s6_19_imag_r;
reg signed [22:0] s6_20_real_r, s6_20_imag_r;
reg signed [22:0] s6_21_real_r, s6_21_imag_r;
reg signed [22:0] s6_22_real_r, s6_22_imag_r;
reg signed [22:0] s6_23_real_r, s6_23_imag_r;
reg signed [22:0] s6_24_real_r, s6_24_imag_r;
reg signed [22:0] s6_25_real_r, s6_25_imag_r;
reg signed [22:0] s6_26_real_r, s6_26_imag_r;
reg signed [22:0] s6_27_real_r, s6_27_imag_r;
reg signed [22:0] s6_28_real_r, s6_28_imag_r;
reg signed [22:0] s6_29_real_r, s6_29_imag_r;
reg signed [22:0] s6_30_real_r, s6_30_imag_r;
reg signed [22:0] s6_31_real_r, s6_31_imag_r;
reg signed [22:0] s6_32_real_r, s6_32_imag_r;
reg signed [22:0] s6_33_real_r, s6_33_imag_r;
reg signed [22:0] s6_34_real_r, s6_34_imag_r;
reg signed [22:0] s6_35_real_r, s6_35_imag_r;
reg signed [22:0] s6_36_real_r, s6_36_imag_r;
reg signed [22:0] s6_37_real_r, s6_37_imag_r;
reg signed [22:0] s6_38_real_r, s6_38_imag_r;
reg signed [22:0] s6_39_real_r, s6_39_imag_r;
reg signed [22:0] s6_40_real_r, s6_40_imag_r;
reg signed [22:0] s6_41_real_r, s6_41_imag_r;
reg signed [22:0] s6_42_real_r, s6_42_imag_r;
reg signed [22:0] s6_43_real_r, s6_43_imag_r;
reg signed [22:0] s6_44_real_r, s6_44_imag_r;
reg signed [22:0] s6_45_real_r, s6_45_imag_r;
reg signed [22:0] s6_46_real_r, s6_46_imag_r;
reg signed [22:0] s6_47_real_r, s6_47_imag_r;
reg signed [22:0] s6_48_real_r, s6_48_imag_r;
reg signed [22:0] s6_49_real_r, s6_49_imag_r;
reg signed [22:0] s6_50_real_r, s6_50_imag_r;
reg signed [22:0] s6_51_real_r, s6_51_imag_r;
reg signed [22:0] s6_52_real_r, s6_52_imag_r;
reg signed [22:0] s6_53_real_r, s6_53_imag_r;
reg signed [22:0] s6_54_real_r, s6_54_imag_r;
reg signed [22:0] s6_55_real_r, s6_55_imag_r;
reg signed [22:0] s6_56_real_r, s6_56_imag_r;
reg signed [22:0] s6_57_real_r, s6_57_imag_r;
reg signed [22:0] s6_58_real_r, s6_58_imag_r;
reg signed [22:0] s6_59_real_r, s6_59_imag_r;
reg signed [22:0] s6_60_real_r, s6_60_imag_r;
reg signed [22:0] s6_61_real_r, s6_61_imag_r;
reg signed [22:0] s6_62_real_r, s6_62_imag_r;
reg signed [22:0] s6_63_real_r, s6_63_imag_r;
reg signed [22:0] s6_64_real_r, s6_64_imag_r;
reg signed [22:0] s6_65_real_r, s6_65_imag_r;
reg signed [22:0] s6_66_real_r, s6_66_imag_r;
reg signed [22:0] s6_67_real_r, s6_67_imag_r;
reg signed [22:0] s6_68_real_r, s6_68_imag_r;
reg signed [22:0] s6_69_real_r, s6_69_imag_r;
reg signed [22:0] s6_70_real_r, s6_70_imag_r;
reg signed [22:0] s6_71_real_r, s6_71_imag_r;
reg signed [22:0] s6_72_real_r, s6_72_imag_r;
reg signed [22:0] s6_73_real_r, s6_73_imag_r;
reg signed [22:0] s6_74_real_r, s6_74_imag_r;
reg signed [22:0] s6_75_real_r, s6_75_imag_r;
reg signed [22:0] s6_76_real_r, s6_76_imag_r;
reg signed [22:0] s6_77_real_r, s6_77_imag_r;
reg signed [22:0] s6_78_real_r, s6_78_imag_r;
reg signed [22:0] s6_79_real_r, s6_79_imag_r;
reg signed [22:0] s6_80_real_r, s6_80_imag_r;
reg signed [22:0] s6_81_real_r, s6_81_imag_r;
reg signed [22:0] s6_82_real_r, s6_82_imag_r;
reg signed [22:0] s6_83_real_r, s6_83_imag_r;
reg signed [22:0] s6_84_real_r, s6_84_imag_r;
reg signed [22:0] s6_85_real_r, s6_85_imag_r;
reg signed [22:0] s6_86_real_r, s6_86_imag_r;
reg signed [22:0] s6_87_real_r, s6_87_imag_r;
reg signed [22:0] s6_88_real_r, s6_88_imag_r;
reg signed [22:0] s6_89_real_r, s6_89_imag_r;
reg signed [22:0] s6_90_real_r, s6_90_imag_r;
reg signed [22:0] s6_91_real_r, s6_91_imag_r;
reg signed [22:0] s6_92_real_r, s6_92_imag_r;
reg signed [22:0] s6_93_real_r, s6_93_imag_r;
reg signed [22:0] s6_94_real_r, s6_94_imag_r;
reg signed [22:0] s6_95_real_r, s6_95_imag_r;
reg signed [22:0] s6_96_real_r, s6_96_imag_r;
reg signed [22:0] s6_97_real_r, s6_97_imag_r;
reg signed [22:0] s6_98_real_r, s6_98_imag_r;
reg signed [22:0] s6_99_real_r, s6_99_imag_r;
reg signed [22:0] s6_100_real_r, s6_100_imag_r;
reg signed [22:0] s6_101_real_r, s6_101_imag_r;
reg signed [22:0] s6_102_real_r, s6_102_imag_r;
reg signed [22:0] s6_103_real_r, s6_103_imag_r;
reg signed [22:0] s6_104_real_r, s6_104_imag_r;
reg signed [22:0] s6_105_real_r, s6_105_imag_r;
reg signed [22:0] s6_106_real_r, s6_106_imag_r;
reg signed [22:0] s6_107_real_r, s6_107_imag_r;
reg signed [22:0] s6_108_real_r, s6_108_imag_r;
reg signed [22:0] s6_109_real_r, s6_109_imag_r;
reg signed [22:0] s6_110_real_r, s6_110_imag_r;
reg signed [22:0] s6_111_real_r, s6_111_imag_r;
reg signed [22:0] s6_112_real_r, s6_112_imag_r;
reg signed [22:0] s6_113_real_r, s6_113_imag_r;
reg signed [22:0] s6_114_real_r, s6_114_imag_r;
reg signed [22:0] s6_115_real_r, s6_115_imag_r;
reg signed [22:0] s6_116_real_r, s6_116_imag_r;
reg signed [22:0] s6_117_real_r, s6_117_imag_r;
reg signed [22:0] s6_118_real_r, s6_118_imag_r;
reg signed [22:0] s6_119_real_r, s6_119_imag_r;
reg signed [22:0] s6_120_real_r, s6_120_imag_r;
reg signed [22:0] s6_121_real_r, s6_121_imag_r;
reg signed [22:0] s6_122_real_r, s6_122_imag_r;
reg signed [22:0] s6_123_real_r, s6_123_imag_r;
reg signed [22:0] s6_124_real_r, s6_124_imag_r;
reg signed [22:0] s6_125_real_r, s6_125_imag_r;
reg signed [22:0] s6_126_real_r, s6_126_imag_r;
reg signed [22:0] s6_127_real_r, s6_127_imag_r;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        s6_0_real_r <= 23'd0;  s6_0_imag_r <= 23'd0;
        s6_1_real_r <= 23'd0;  s6_1_imag_r <= 23'd0;
        s6_2_real_r <= 23'd0;  s6_2_imag_r <= 23'd0;
        s6_3_real_r <= 23'd0;  s6_3_imag_r <= 23'd0;
        s6_4_real_r <= 23'd0;  s6_4_imag_r <= 23'd0;
        s6_5_real_r <= 23'd0;  s6_5_imag_r <= 23'd0;
        s6_6_real_r <= 23'd0;  s6_6_imag_r <= 23'd0;
        s6_7_real_r <= 23'd0;  s6_7_imag_r <= 23'd0;
        s6_8_real_r <= 23'd0;  s6_8_imag_r <= 23'd0;
        s6_9_real_r <= 23'd0;  s6_9_imag_r <= 23'd0;
        s6_10_real_r <= 23'd0;  s6_10_imag_r <= 23'd0;
        s6_11_real_r <= 23'd0;  s6_11_imag_r <= 23'd0;
        s6_12_real_r <= 23'd0;  s6_12_imag_r <= 23'd0;
        s6_13_real_r <= 23'd0;  s6_13_imag_r <= 23'd0;
        s6_14_real_r <= 23'd0;  s6_14_imag_r <= 23'd0;
        s6_15_real_r <= 23'd0;  s6_15_imag_r <= 23'd0;
        s6_16_real_r <= 23'd0;  s6_16_imag_r <= 23'd0;
        s6_17_real_r <= 23'd0;  s6_17_imag_r <= 23'd0;
        s6_18_real_r <= 23'd0;  s6_18_imag_r <= 23'd0;
        s6_19_real_r <= 23'd0;  s6_19_imag_r <= 23'd0;
        s6_20_real_r <= 23'd0;  s6_20_imag_r <= 23'd0;
        s6_21_real_r <= 23'd0;  s6_21_imag_r <= 23'd0;
        s6_22_real_r <= 23'd0;  s6_22_imag_r <= 23'd0;
        s6_23_real_r <= 23'd0;  s6_23_imag_r <= 23'd0;
        s6_24_real_r <= 23'd0;  s6_24_imag_r <= 23'd0;
        s6_25_real_r <= 23'd0;  s6_25_imag_r <= 23'd0;
        s6_26_real_r <= 23'd0;  s6_26_imag_r <= 23'd0;
        s6_27_real_r <= 23'd0;  s6_27_imag_r <= 23'd0;
        s6_28_real_r <= 23'd0;  s6_28_imag_r <= 23'd0;
        s6_29_real_r <= 23'd0;  s6_29_imag_r <= 23'd0;
        s6_30_real_r <= 23'd0;  s6_30_imag_r <= 23'd0;
        s6_31_real_r <= 23'd0;  s6_31_imag_r <= 23'd0;
        s6_32_real_r <= 23'd0;  s6_32_imag_r <= 23'd0;
        s6_33_real_r <= 23'd0;  s6_33_imag_r <= 23'd0;
        s6_34_real_r <= 23'd0;  s6_34_imag_r <= 23'd0;
        s6_35_real_r <= 23'd0;  s6_35_imag_r <= 23'd0;
        s6_36_real_r <= 23'd0;  s6_36_imag_r <= 23'd0;
        s6_37_real_r <= 23'd0;  s6_37_imag_r <= 23'd0;
        s6_38_real_r <= 23'd0;  s6_38_imag_r <= 23'd0;
        s6_39_real_r <= 23'd0;  s6_39_imag_r <= 23'd0;
        s6_40_real_r <= 23'd0;  s6_40_imag_r <= 23'd0;
        s6_41_real_r <= 23'd0;  s6_41_imag_r <= 23'd0;
        s6_42_real_r <= 23'd0;  s6_42_imag_r <= 23'd0;
        s6_43_real_r <= 23'd0;  s6_43_imag_r <= 23'd0;
        s6_44_real_r <= 23'd0;  s6_44_imag_r <= 23'd0;
        s6_45_real_r <= 23'd0;  s6_45_imag_r <= 23'd0;
        s6_46_real_r <= 23'd0;  s6_46_imag_r <= 23'd0;
        s6_47_real_r <= 23'd0;  s6_47_imag_r <= 23'd0;
        s6_48_real_r <= 23'd0;  s6_48_imag_r <= 23'd0;
        s6_49_real_r <= 23'd0;  s6_49_imag_r <= 23'd0;
        s6_50_real_r <= 23'd0;  s6_50_imag_r <= 23'd0;
        s6_51_real_r <= 23'd0;  s6_51_imag_r <= 23'd0;
        s6_52_real_r <= 23'd0;  s6_52_imag_r <= 23'd0;
        s6_53_real_r <= 23'd0;  s6_53_imag_r <= 23'd0;
        s6_54_real_r <= 23'd0;  s6_54_imag_r <= 23'd0;
        s6_55_real_r <= 23'd0;  s6_55_imag_r <= 23'd0;
        s6_56_real_r <= 23'd0;  s6_56_imag_r <= 23'd0;
        s6_57_real_r <= 23'd0;  s6_57_imag_r <= 23'd0;
        s6_58_real_r <= 23'd0;  s6_58_imag_r <= 23'd0;
        s6_59_real_r <= 23'd0;  s6_59_imag_r <= 23'd0;
        s6_60_real_r <= 23'd0;  s6_60_imag_r <= 23'd0;
        s6_61_real_r <= 23'd0;  s6_61_imag_r <= 23'd0;
        s6_62_real_r <= 23'd0;  s6_62_imag_r <= 23'd0;
        s6_63_real_r <= 23'd0;  s6_63_imag_r <= 23'd0;
        s6_64_real_r <= 23'd0;  s6_64_imag_r <= 23'd0;
        s6_65_real_r <= 23'd0;  s6_65_imag_r <= 23'd0;
        s6_66_real_r <= 23'd0;  s6_66_imag_r <= 23'd0;
        s6_67_real_r <= 23'd0;  s6_67_imag_r <= 23'd0;
        s6_68_real_r <= 23'd0;  s6_68_imag_r <= 23'd0;
        s6_69_real_r <= 23'd0;  s6_69_imag_r <= 23'd0;
        s6_70_real_r <= 23'd0;  s6_70_imag_r <= 23'd0;
        s6_71_real_r <= 23'd0;  s6_71_imag_r <= 23'd0;
        s6_72_real_r <= 23'd0;  s6_72_imag_r <= 23'd0;
        s6_73_real_r <= 23'd0;  s6_73_imag_r <= 23'd0;
        s6_74_real_r <= 23'd0;  s6_74_imag_r <= 23'd0;
        s6_75_real_r <= 23'd0;  s6_75_imag_r <= 23'd0;
        s6_76_real_r <= 23'd0;  s6_76_imag_r <= 23'd0;
        s6_77_real_r <= 23'd0;  s6_77_imag_r <= 23'd0;
        s6_78_real_r <= 23'd0;  s6_78_imag_r <= 23'd0;
        s6_79_real_r <= 23'd0;  s6_79_imag_r <= 23'd0;
        s6_80_real_r <= 23'd0;  s6_80_imag_r <= 23'd0;
        s6_81_real_r <= 23'd0;  s6_81_imag_r <= 23'd0;
        s6_82_real_r <= 23'd0;  s6_82_imag_r <= 23'd0;
        s6_83_real_r <= 23'd0;  s6_83_imag_r <= 23'd0;
        s6_84_real_r <= 23'd0;  s6_84_imag_r <= 23'd0;
        s6_85_real_r <= 23'd0;  s6_85_imag_r <= 23'd0;
        s6_86_real_r <= 23'd0;  s6_86_imag_r <= 23'd0;
        s6_87_real_r <= 23'd0;  s6_87_imag_r <= 23'd0;
        s6_88_real_r <= 23'd0;  s6_88_imag_r <= 23'd0;
        s6_89_real_r <= 23'd0;  s6_89_imag_r <= 23'd0;
        s6_90_real_r <= 23'd0;  s6_90_imag_r <= 23'd0;
        s6_91_real_r <= 23'd0;  s6_91_imag_r <= 23'd0;
        s6_92_real_r <= 23'd0;  s6_92_imag_r <= 23'd0;
        s6_93_real_r <= 23'd0;  s6_93_imag_r <= 23'd0;
        s6_94_real_r <= 23'd0;  s6_94_imag_r <= 23'd0;
        s6_95_real_r <= 23'd0;  s6_95_imag_r <= 23'd0;
        s6_96_real_r <= 23'd0;  s6_96_imag_r <= 23'd0;
        s6_97_real_r <= 23'd0;  s6_97_imag_r <= 23'd0;
        s6_98_real_r <= 23'd0;  s6_98_imag_r <= 23'd0;
        s6_99_real_r <= 23'd0;  s6_99_imag_r <= 23'd0;
        s6_100_real_r <= 23'd0;  s6_100_imag_r <= 23'd0;
        s6_101_real_r <= 23'd0;  s6_101_imag_r <= 23'd0;
        s6_102_real_r <= 23'd0;  s6_102_imag_r <= 23'd0;
        s6_103_real_r <= 23'd0;  s6_103_imag_r <= 23'd0;
        s6_104_real_r <= 23'd0;  s6_104_imag_r <= 23'd0;
        s6_105_real_r <= 23'd0;  s6_105_imag_r <= 23'd0;
        s6_106_real_r <= 23'd0;  s6_106_imag_r <= 23'd0;
        s6_107_real_r <= 23'd0;  s6_107_imag_r <= 23'd0;
        s6_108_real_r <= 23'd0;  s6_108_imag_r <= 23'd0;
        s6_109_real_r <= 23'd0;  s6_109_imag_r <= 23'd0;
        s6_110_real_r <= 23'd0;  s6_110_imag_r <= 23'd0;
        s6_111_real_r <= 23'd0;  s6_111_imag_r <= 23'd0;
        s6_112_real_r <= 23'd0;  s6_112_imag_r <= 23'd0;
        s6_113_real_r <= 23'd0;  s6_113_imag_r <= 23'd0;
        s6_114_real_r <= 23'd0;  s6_114_imag_r <= 23'd0;
        s6_115_real_r <= 23'd0;  s6_115_imag_r <= 23'd0;
        s6_116_real_r <= 23'd0;  s6_116_imag_r <= 23'd0;
        s6_117_real_r <= 23'd0;  s6_117_imag_r <= 23'd0;
        s6_118_real_r <= 23'd0;  s6_118_imag_r <= 23'd0;
        s6_119_real_r <= 23'd0;  s6_119_imag_r <= 23'd0;
        s6_120_real_r <= 23'd0;  s6_120_imag_r <= 23'd0;
        s6_121_real_r <= 23'd0;  s6_121_imag_r <= 23'd0;
        s6_122_real_r <= 23'd0;  s6_122_imag_r <= 23'd0;
        s6_123_real_r <= 23'd0;  s6_123_imag_r <= 23'd0;
        s6_124_real_r <= 23'd0;  s6_124_imag_r <= 23'd0;
        s6_125_real_r <= 23'd0;  s6_125_imag_r <= 23'd0;
        s6_126_real_r <= 23'd0;  s6_126_imag_r <= 23'd0;
        s6_127_real_r <= 23'd0;  s6_127_imag_r <= 23'd0;
    end else begin
        s6_0_real_r <= s6_0_real;  s6_0_imag_r <= s6_0_imag;
        s6_1_real_r <= s6_1_real;  s6_1_imag_r <= s6_1_imag;
        s6_2_real_r <= s6_2_real;  s6_2_imag_r <= s6_2_imag;
        s6_3_real_r <= s6_3_real;  s6_3_imag_r <= s6_3_imag;
        s6_4_real_r <= s6_4_real;  s6_4_imag_r <= s6_4_imag;
        s6_5_real_r <= s6_5_real;  s6_5_imag_r <= s6_5_imag;
        s6_6_real_r <= s6_6_real;  s6_6_imag_r <= s6_6_imag;
        s6_7_real_r <= s6_7_real;  s6_7_imag_r <= s6_7_imag;
        s6_8_real_r <= s6_8_real;  s6_8_imag_r <= s6_8_imag;
        s6_9_real_r <= s6_9_real;  s6_9_imag_r <= s6_9_imag;
        s6_10_real_r <= s6_10_real;  s6_10_imag_r <= s6_10_imag;
        s6_11_real_r <= s6_11_real;  s6_11_imag_r <= s6_11_imag;
        s6_12_real_r <= s6_12_real;  s6_12_imag_r <= s6_12_imag;
        s6_13_real_r <= s6_13_real;  s6_13_imag_r <= s6_13_imag;
        s6_14_real_r <= s6_14_real;  s6_14_imag_r <= s6_14_imag;
        s6_15_real_r <= s6_15_real;  s6_15_imag_r <= s6_15_imag;
        s6_16_real_r <= s6_16_real;  s6_16_imag_r <= s6_16_imag;
        s6_17_real_r <= s6_17_real;  s6_17_imag_r <= s6_17_imag;
        s6_18_real_r <= s6_18_real;  s6_18_imag_r <= s6_18_imag;
        s6_19_real_r <= s6_19_real;  s6_19_imag_r <= s6_19_imag;
        s6_20_real_r <= s6_20_real;  s6_20_imag_r <= s6_20_imag;
        s6_21_real_r <= s6_21_real;  s6_21_imag_r <= s6_21_imag;
        s6_22_real_r <= s6_22_real;  s6_22_imag_r <= s6_22_imag;
        s6_23_real_r <= s6_23_real;  s6_23_imag_r <= s6_23_imag;
        s6_24_real_r <= s6_24_real;  s6_24_imag_r <= s6_24_imag;
        s6_25_real_r <= s6_25_real;  s6_25_imag_r <= s6_25_imag;
        s6_26_real_r <= s6_26_real;  s6_26_imag_r <= s6_26_imag;
        s6_27_real_r <= s6_27_real;  s6_27_imag_r <= s6_27_imag;
        s6_28_real_r <= s6_28_real;  s6_28_imag_r <= s6_28_imag;
        s6_29_real_r <= s6_29_real;  s6_29_imag_r <= s6_29_imag;
        s6_30_real_r <= s6_30_real;  s6_30_imag_r <= s6_30_imag;
        s6_31_real_r <= s6_31_real;  s6_31_imag_r <= s6_31_imag;
        s6_32_real_r <= s6_32_real;  s6_32_imag_r <= s6_32_imag;
        s6_33_real_r <= s6_33_real;  s6_33_imag_r <= s6_33_imag;
        s6_34_real_r <= s6_34_real;  s6_34_imag_r <= s6_34_imag;
        s6_35_real_r <= s6_35_real;  s6_35_imag_r <= s6_35_imag;
        s6_36_real_r <= s6_36_real;  s6_36_imag_r <= s6_36_imag;
        s6_37_real_r <= s6_37_real;  s6_37_imag_r <= s6_37_imag;
        s6_38_real_r <= s6_38_real;  s6_38_imag_r <= s6_38_imag;
        s6_39_real_r <= s6_39_real;  s6_39_imag_r <= s6_39_imag;
        s6_40_real_r <= s6_40_real;  s6_40_imag_r <= s6_40_imag;
        s6_41_real_r <= s6_41_real;  s6_41_imag_r <= s6_41_imag;
        s6_42_real_r <= s6_42_real;  s6_42_imag_r <= s6_42_imag;
        s6_43_real_r <= s6_43_real;  s6_43_imag_r <= s6_43_imag;
        s6_44_real_r <= s6_44_real;  s6_44_imag_r <= s6_44_imag;
        s6_45_real_r <= s6_45_real;  s6_45_imag_r <= s6_45_imag;
        s6_46_real_r <= s6_46_real;  s6_46_imag_r <= s6_46_imag;
        s6_47_real_r <= s6_47_real;  s6_47_imag_r <= s6_47_imag;
        s6_48_real_r <= s6_48_real;  s6_48_imag_r <= s6_48_imag;
        s6_49_real_r <= s6_49_real;  s6_49_imag_r <= s6_49_imag;
        s6_50_real_r <= s6_50_real;  s6_50_imag_r <= s6_50_imag;
        s6_51_real_r <= s6_51_real;  s6_51_imag_r <= s6_51_imag;
        s6_52_real_r <= s6_52_real;  s6_52_imag_r <= s6_52_imag;
        s6_53_real_r <= s6_53_real;  s6_53_imag_r <= s6_53_imag;
        s6_54_real_r <= s6_54_real;  s6_54_imag_r <= s6_54_imag;
        s6_55_real_r <= s6_55_real;  s6_55_imag_r <= s6_55_imag;
        s6_56_real_r <= s6_56_real;  s6_56_imag_r <= s6_56_imag;
        s6_57_real_r <= s6_57_real;  s6_57_imag_r <= s6_57_imag;
        s6_58_real_r <= s6_58_real;  s6_58_imag_r <= s6_58_imag;
        s6_59_real_r <= s6_59_real;  s6_59_imag_r <= s6_59_imag;
        s6_60_real_r <= s6_60_real;  s6_60_imag_r <= s6_60_imag;
        s6_61_real_r <= s6_61_real;  s6_61_imag_r <= s6_61_imag;
        s6_62_real_r <= s6_62_real;  s6_62_imag_r <= s6_62_imag;
        s6_63_real_r <= s6_63_real;  s6_63_imag_r <= s6_63_imag;
        s6_64_real_r <= s6_64_real;  s6_64_imag_r <= s6_64_imag;
        s6_65_real_r <= s6_65_real;  s6_65_imag_r <= s6_65_imag;
        s6_66_real_r <= s6_66_real;  s6_66_imag_r <= s6_66_imag;
        s6_67_real_r <= s6_67_real;  s6_67_imag_r <= s6_67_imag;
        s6_68_real_r <= s6_68_real;  s6_68_imag_r <= s6_68_imag;
        s6_69_real_r <= s6_69_real;  s6_69_imag_r <= s6_69_imag;
        s6_70_real_r <= s6_70_real;  s6_70_imag_r <= s6_70_imag;
        s6_71_real_r <= s6_71_real;  s6_71_imag_r <= s6_71_imag;
        s6_72_real_r <= s6_72_real;  s6_72_imag_r <= s6_72_imag;
        s6_73_real_r <= s6_73_real;  s6_73_imag_r <= s6_73_imag;
        s6_74_real_r <= s6_74_real;  s6_74_imag_r <= s6_74_imag;
        s6_75_real_r <= s6_75_real;  s6_75_imag_r <= s6_75_imag;
        s6_76_real_r <= s6_76_real;  s6_76_imag_r <= s6_76_imag;
        s6_77_real_r <= s6_77_real;  s6_77_imag_r <= s6_77_imag;
        s6_78_real_r <= s6_78_real;  s6_78_imag_r <= s6_78_imag;
        s6_79_real_r <= s6_79_real;  s6_79_imag_r <= s6_79_imag;
        s6_80_real_r <= s6_80_real;  s6_80_imag_r <= s6_80_imag;
        s6_81_real_r <= s6_81_real;  s6_81_imag_r <= s6_81_imag;
        s6_82_real_r <= s6_82_real;  s6_82_imag_r <= s6_82_imag;
        s6_83_real_r <= s6_83_real;  s6_83_imag_r <= s6_83_imag;
        s6_84_real_r <= s6_84_real;  s6_84_imag_r <= s6_84_imag;
        s6_85_real_r <= s6_85_real;  s6_85_imag_r <= s6_85_imag;
        s6_86_real_r <= s6_86_real;  s6_86_imag_r <= s6_86_imag;
        s6_87_real_r <= s6_87_real;  s6_87_imag_r <= s6_87_imag;
        s6_88_real_r <= s6_88_real;  s6_88_imag_r <= s6_88_imag;
        s6_89_real_r <= s6_89_real;  s6_89_imag_r <= s6_89_imag;
        s6_90_real_r <= s6_90_real;  s6_90_imag_r <= s6_90_imag;
        s6_91_real_r <= s6_91_real;  s6_91_imag_r <= s6_91_imag;
        s6_92_real_r <= s6_92_real;  s6_92_imag_r <= s6_92_imag;
        s6_93_real_r <= s6_93_real;  s6_93_imag_r <= s6_93_imag;
        s6_94_real_r <= s6_94_real;  s6_94_imag_r <= s6_94_imag;
        s6_95_real_r <= s6_95_real;  s6_95_imag_r <= s6_95_imag;
        s6_96_real_r <= s6_96_real;  s6_96_imag_r <= s6_96_imag;
        s6_97_real_r <= s6_97_real;  s6_97_imag_r <= s6_97_imag;
        s6_98_real_r <= s6_98_real;  s6_98_imag_r <= s6_98_imag;
        s6_99_real_r <= s6_99_real;  s6_99_imag_r <= s6_99_imag;
        s6_100_real_r <= s6_100_real;  s6_100_imag_r <= s6_100_imag;
        s6_101_real_r <= s6_101_real;  s6_101_imag_r <= s6_101_imag;
        s6_102_real_r <= s6_102_real;  s6_102_imag_r <= s6_102_imag;
        s6_103_real_r <= s6_103_real;  s6_103_imag_r <= s6_103_imag;
        s6_104_real_r <= s6_104_real;  s6_104_imag_r <= s6_104_imag;
        s6_105_real_r <= s6_105_real;  s6_105_imag_r <= s6_105_imag;
        s6_106_real_r <= s6_106_real;  s6_106_imag_r <= s6_106_imag;
        s6_107_real_r <= s6_107_real;  s6_107_imag_r <= s6_107_imag;
        s6_108_real_r <= s6_108_real;  s6_108_imag_r <= s6_108_imag;
        s6_109_real_r <= s6_109_real;  s6_109_imag_r <= s6_109_imag;
        s6_110_real_r <= s6_110_real;  s6_110_imag_r <= s6_110_imag;
        s6_111_real_r <= s6_111_real;  s6_111_imag_r <= s6_111_imag;
        s6_112_real_r <= s6_112_real;  s6_112_imag_r <= s6_112_imag;
        s6_113_real_r <= s6_113_real;  s6_113_imag_r <= s6_113_imag;
        s6_114_real_r <= s6_114_real;  s6_114_imag_r <= s6_114_imag;
        s6_115_real_r <= s6_115_real;  s6_115_imag_r <= s6_115_imag;
        s6_116_real_r <= s6_116_real;  s6_116_imag_r <= s6_116_imag;
        s6_117_real_r <= s6_117_real;  s6_117_imag_r <= s6_117_imag;
        s6_118_real_r <= s6_118_real;  s6_118_imag_r <= s6_118_imag;
        s6_119_real_r <= s6_119_real;  s6_119_imag_r <= s6_119_imag;
        s6_120_real_r <= s6_120_real;  s6_120_imag_r <= s6_120_imag;
        s6_121_real_r <= s6_121_real;  s6_121_imag_r <= s6_121_imag;
        s6_122_real_r <= s6_122_real;  s6_122_imag_r <= s6_122_imag;
        s6_123_real_r <= s6_123_real;  s6_123_imag_r <= s6_123_imag;
        s6_124_real_r <= s6_124_real;  s6_124_imag_r <= s6_124_imag;
        s6_125_real_r <= s6_125_real;  s6_125_imag_r <= s6_125_imag;
        s6_126_real_r <= s6_126_real;  s6_126_imag_r <= s6_126_imag;
        s6_127_real_r <= s6_127_real;  s6_127_imag_r <= s6_127_imag;
    end
end

// ============================================================
// Stage 7: 64 butterflies, 23-bit input -> 24-bit output
// ============================================================
wire signed [23:0] s7_0_real,  s7_0_imag,  s7_1_real,  s7_1_imag,  s7_2_real,  s7_2_imag,  s7_3_real,  s7_3_imag,  
                   s7_4_real,  s7_4_imag,  s7_5_real,  s7_5_imag,  s7_6_real,  s7_6_imag,  s7_7_real,  s7_7_imag,  
                   s7_8_real,  s7_8_imag,  s7_9_real,  s7_9_imag,  s7_10_real,  s7_10_imag,  s7_11_real,  s7_11_imag,  
                   s7_12_real,  s7_12_imag,  s7_13_real,  s7_13_imag,  s7_14_real,  s7_14_imag,  s7_15_real,  s7_15_imag,  
                   s7_16_real,  s7_16_imag,  s7_17_real,  s7_17_imag,  s7_18_real,  s7_18_imag,  s7_19_real,  s7_19_imag,  
                   s7_20_real,  s7_20_imag,  s7_21_real,  s7_21_imag,  s7_22_real,  s7_22_imag,  s7_23_real,  s7_23_imag,  
                   s7_24_real,  s7_24_imag,  s7_25_real,  s7_25_imag,  s7_26_real,  s7_26_imag,  s7_27_real,  s7_27_imag,  
                   s7_28_real,  s7_28_imag,  s7_29_real,  s7_29_imag,  s7_30_real,  s7_30_imag,  s7_31_real,  s7_31_imag,  
                   s7_32_real,  s7_32_imag,  s7_33_real,  s7_33_imag,  s7_34_real,  s7_34_imag,  s7_35_real,  s7_35_imag,  
                   s7_36_real,  s7_36_imag,  s7_37_real,  s7_37_imag,  s7_38_real,  s7_38_imag,  s7_39_real,  s7_39_imag,  
                   s7_40_real,  s7_40_imag,  s7_41_real,  s7_41_imag,  s7_42_real,  s7_42_imag,  s7_43_real,  s7_43_imag,  
                   s7_44_real,  s7_44_imag,  s7_45_real,  s7_45_imag,  s7_46_real,  s7_46_imag,  s7_47_real,  s7_47_imag,  
                   s7_48_real,  s7_48_imag,  s7_49_real,  s7_49_imag,  s7_50_real,  s7_50_imag,  s7_51_real,  s7_51_imag,  
                   s7_52_real,  s7_52_imag,  s7_53_real,  s7_53_imag,  s7_54_real,  s7_54_imag,  s7_55_real,  s7_55_imag,  
                   s7_56_real,  s7_56_imag,  s7_57_real,  s7_57_imag,  s7_58_real,  s7_58_imag,  s7_59_real,  s7_59_imag,  
                   s7_60_real,  s7_60_imag,  s7_61_real,  s7_61_imag,  s7_62_real,  s7_62_imag,  s7_63_real,  s7_63_imag,  
                   s7_64_real,  s7_64_imag,  s7_65_real,  s7_65_imag,  s7_66_real,  s7_66_imag,  s7_67_real,  s7_67_imag,  
                   s7_68_real,  s7_68_imag,  s7_69_real,  s7_69_imag,  s7_70_real,  s7_70_imag,  s7_71_real,  s7_71_imag,  
                   s7_72_real,  s7_72_imag,  s7_73_real,  s7_73_imag,  s7_74_real,  s7_74_imag,  s7_75_real,  s7_75_imag,  
                   s7_76_real,  s7_76_imag,  s7_77_real,  s7_77_imag,  s7_78_real,  s7_78_imag,  s7_79_real,  s7_79_imag,  
                   s7_80_real,  s7_80_imag,  s7_81_real,  s7_81_imag,  s7_82_real,  s7_82_imag,  s7_83_real,  s7_83_imag,  
                   s7_84_real,  s7_84_imag,  s7_85_real,  s7_85_imag,  s7_86_real,  s7_86_imag,  s7_87_real,  s7_87_imag,  
                   s7_88_real,  s7_88_imag,  s7_89_real,  s7_89_imag,  s7_90_real,  s7_90_imag,  s7_91_real,  s7_91_imag,  
                   s7_92_real,  s7_92_imag,  s7_93_real,  s7_93_imag,  s7_94_real,  s7_94_imag,  s7_95_real,  s7_95_imag,  
                   s7_96_real,  s7_96_imag,  s7_97_real,  s7_97_imag,  s7_98_real,  s7_98_imag,  s7_99_real,  s7_99_imag,  
                   s7_100_real,  s7_100_imag,  s7_101_real,  s7_101_imag,  s7_102_real,  s7_102_imag,  s7_103_real,  s7_103_imag,  
                   s7_104_real,  s7_104_imag,  s7_105_real,  s7_105_imag,  s7_106_real,  s7_106_imag,  s7_107_real,  s7_107_imag,  
                   s7_108_real,  s7_108_imag,  s7_109_real,  s7_109_imag,  s7_110_real,  s7_110_imag,  s7_111_real,  s7_111_imag,  
                   s7_112_real,  s7_112_imag,  s7_113_real,  s7_113_imag,  s7_114_real,  s7_114_imag,  s7_115_real,  s7_115_imag,  
                   s7_116_real,  s7_116_imag,  s7_117_real,  s7_117_imag,  s7_118_real,  s7_118_imag,  s7_119_real,  s7_119_imag,  
                   s7_120_real,  s7_120_imag,  s7_121_real,  s7_121_imag,  s7_122_real,  s7_122_imag,  s7_123_real,  s7_123_imag,  
                   s7_124_real,  s7_124_imag,  s7_125_real,  s7_125_imag,  s7_126_real,  s7_126_imag,  s7_127_real,  s7_127_imag;

butterfly #(.IWIDTH(23)) bf_s7_0 (.x_real(s6_0_real_r), .x_imag(s6_0_imag_r), .y_real(s6_64_real_r), .y_imag(s6_64_imag_r), .w_real(W128_0_REAL), .w_imag(W128_0_IMAG), .p_real(s7_0_real), .p_imag(s7_0_imag), .q_real(s7_64_real), .q_imag(s7_64_imag));
butterfly #(.IWIDTH(23)) bf_s7_1 (.x_real(s6_1_real_r), .x_imag(s6_1_imag_r), .y_real(s6_65_real_r), .y_imag(s6_65_imag_r), .w_real(W128_1_REAL), .w_imag(W128_1_IMAG), .p_real(s7_1_real), .p_imag(s7_1_imag), .q_real(s7_65_real), .q_imag(s7_65_imag));
butterfly #(.IWIDTH(23)) bf_s7_2 (.x_real(s6_2_real_r), .x_imag(s6_2_imag_r), .y_real(s6_66_real_r), .y_imag(s6_66_imag_r), .w_real(W128_2_REAL), .w_imag(W128_2_IMAG), .p_real(s7_2_real), .p_imag(s7_2_imag), .q_real(s7_66_real), .q_imag(s7_66_imag));
butterfly #(.IWIDTH(23)) bf_s7_3 (.x_real(s6_3_real_r), .x_imag(s6_3_imag_r), .y_real(s6_67_real_r), .y_imag(s6_67_imag_r), .w_real(W128_3_REAL), .w_imag(W128_3_IMAG), .p_real(s7_3_real), .p_imag(s7_3_imag), .q_real(s7_67_real), .q_imag(s7_67_imag));
butterfly #(.IWIDTH(23)) bf_s7_4 (.x_real(s6_4_real_r), .x_imag(s6_4_imag_r), .y_real(s6_68_real_r), .y_imag(s6_68_imag_r), .w_real(W128_4_REAL), .w_imag(W128_4_IMAG), .p_real(s7_4_real), .p_imag(s7_4_imag), .q_real(s7_68_real), .q_imag(s7_68_imag));
butterfly #(.IWIDTH(23)) bf_s7_5 (.x_real(s6_5_real_r), .x_imag(s6_5_imag_r), .y_real(s6_69_real_r), .y_imag(s6_69_imag_r), .w_real(W128_5_REAL), .w_imag(W128_5_IMAG), .p_real(s7_5_real), .p_imag(s7_5_imag), .q_real(s7_69_real), .q_imag(s7_69_imag));
butterfly #(.IWIDTH(23)) bf_s7_6 (.x_real(s6_6_real_r), .x_imag(s6_6_imag_r), .y_real(s6_70_real_r), .y_imag(s6_70_imag_r), .w_real(W128_6_REAL), .w_imag(W128_6_IMAG), .p_real(s7_6_real), .p_imag(s7_6_imag), .q_real(s7_70_real), .q_imag(s7_70_imag));
butterfly #(.IWIDTH(23)) bf_s7_7 (.x_real(s6_7_real_r), .x_imag(s6_7_imag_r), .y_real(s6_71_real_r), .y_imag(s6_71_imag_r), .w_real(W128_7_REAL), .w_imag(W128_7_IMAG), .p_real(s7_7_real), .p_imag(s7_7_imag), .q_real(s7_71_real), .q_imag(s7_71_imag));
butterfly #(.IWIDTH(23)) bf_s7_8 (.x_real(s6_8_real_r), .x_imag(s6_8_imag_r), .y_real(s6_72_real_r), .y_imag(s6_72_imag_r), .w_real(W128_8_REAL), .w_imag(W128_8_IMAG), .p_real(s7_8_real), .p_imag(s7_8_imag), .q_real(s7_72_real), .q_imag(s7_72_imag));
butterfly #(.IWIDTH(23)) bf_s7_9 (.x_real(s6_9_real_r), .x_imag(s6_9_imag_r), .y_real(s6_73_real_r), .y_imag(s6_73_imag_r), .w_real(W128_9_REAL), .w_imag(W128_9_IMAG), .p_real(s7_9_real), .p_imag(s7_9_imag), .q_real(s7_73_real), .q_imag(s7_73_imag));
butterfly #(.IWIDTH(23)) bf_s7_10 (.x_real(s6_10_real_r), .x_imag(s6_10_imag_r), .y_real(s6_74_real_r), .y_imag(s6_74_imag_r), .w_real(W128_10_REAL), .w_imag(W128_10_IMAG), .p_real(s7_10_real), .p_imag(s7_10_imag), .q_real(s7_74_real), .q_imag(s7_74_imag));
butterfly #(.IWIDTH(23)) bf_s7_11 (.x_real(s6_11_real_r), .x_imag(s6_11_imag_r), .y_real(s6_75_real_r), .y_imag(s6_75_imag_r), .w_real(W128_11_REAL), .w_imag(W128_11_IMAG), .p_real(s7_11_real), .p_imag(s7_11_imag), .q_real(s7_75_real), .q_imag(s7_75_imag));
butterfly #(.IWIDTH(23)) bf_s7_12 (.x_real(s6_12_real_r), .x_imag(s6_12_imag_r), .y_real(s6_76_real_r), .y_imag(s6_76_imag_r), .w_real(W128_12_REAL), .w_imag(W128_12_IMAG), .p_real(s7_12_real), .p_imag(s7_12_imag), .q_real(s7_76_real), .q_imag(s7_76_imag));
butterfly #(.IWIDTH(23)) bf_s7_13 (.x_real(s6_13_real_r), .x_imag(s6_13_imag_r), .y_real(s6_77_real_r), .y_imag(s6_77_imag_r), .w_real(W128_13_REAL), .w_imag(W128_13_IMAG), .p_real(s7_13_real), .p_imag(s7_13_imag), .q_real(s7_77_real), .q_imag(s7_77_imag));
butterfly #(.IWIDTH(23)) bf_s7_14 (.x_real(s6_14_real_r), .x_imag(s6_14_imag_r), .y_real(s6_78_real_r), .y_imag(s6_78_imag_r), .w_real(W128_14_REAL), .w_imag(W128_14_IMAG), .p_real(s7_14_real), .p_imag(s7_14_imag), .q_real(s7_78_real), .q_imag(s7_78_imag));
butterfly #(.IWIDTH(23)) bf_s7_15 (.x_real(s6_15_real_r), .x_imag(s6_15_imag_r), .y_real(s6_79_real_r), .y_imag(s6_79_imag_r), .w_real(W128_15_REAL), .w_imag(W128_15_IMAG), .p_real(s7_15_real), .p_imag(s7_15_imag), .q_real(s7_79_real), .q_imag(s7_79_imag));
butterfly #(.IWIDTH(23)) bf_s7_16 (.x_real(s6_16_real_r), .x_imag(s6_16_imag_r), .y_real(s6_80_real_r), .y_imag(s6_80_imag_r), .w_real(W128_16_REAL), .w_imag(W128_16_IMAG), .p_real(s7_16_real), .p_imag(s7_16_imag), .q_real(s7_80_real), .q_imag(s7_80_imag));
butterfly #(.IWIDTH(23)) bf_s7_17 (.x_real(s6_17_real_r), .x_imag(s6_17_imag_r), .y_real(s6_81_real_r), .y_imag(s6_81_imag_r), .w_real(W128_17_REAL), .w_imag(W128_17_IMAG), .p_real(s7_17_real), .p_imag(s7_17_imag), .q_real(s7_81_real), .q_imag(s7_81_imag));
butterfly #(.IWIDTH(23)) bf_s7_18 (.x_real(s6_18_real_r), .x_imag(s6_18_imag_r), .y_real(s6_82_real_r), .y_imag(s6_82_imag_r), .w_real(W128_18_REAL), .w_imag(W128_18_IMAG), .p_real(s7_18_real), .p_imag(s7_18_imag), .q_real(s7_82_real), .q_imag(s7_82_imag));
butterfly #(.IWIDTH(23)) bf_s7_19 (.x_real(s6_19_real_r), .x_imag(s6_19_imag_r), .y_real(s6_83_real_r), .y_imag(s6_83_imag_r), .w_real(W128_19_REAL), .w_imag(W128_19_IMAG), .p_real(s7_19_real), .p_imag(s7_19_imag), .q_real(s7_83_real), .q_imag(s7_83_imag));
butterfly #(.IWIDTH(23)) bf_s7_20 (.x_real(s6_20_real_r), .x_imag(s6_20_imag_r), .y_real(s6_84_real_r), .y_imag(s6_84_imag_r), .w_real(W128_20_REAL), .w_imag(W128_20_IMAG), .p_real(s7_20_real), .p_imag(s7_20_imag), .q_real(s7_84_real), .q_imag(s7_84_imag));
butterfly #(.IWIDTH(23)) bf_s7_21 (.x_real(s6_21_real_r), .x_imag(s6_21_imag_r), .y_real(s6_85_real_r), .y_imag(s6_85_imag_r), .w_real(W128_21_REAL), .w_imag(W128_21_IMAG), .p_real(s7_21_real), .p_imag(s7_21_imag), .q_real(s7_85_real), .q_imag(s7_85_imag));
butterfly #(.IWIDTH(23)) bf_s7_22 (.x_real(s6_22_real_r), .x_imag(s6_22_imag_r), .y_real(s6_86_real_r), .y_imag(s6_86_imag_r), .w_real(W128_22_REAL), .w_imag(W128_22_IMAG), .p_real(s7_22_real), .p_imag(s7_22_imag), .q_real(s7_86_real), .q_imag(s7_86_imag));
butterfly #(.IWIDTH(23)) bf_s7_23 (.x_real(s6_23_real_r), .x_imag(s6_23_imag_r), .y_real(s6_87_real_r), .y_imag(s6_87_imag_r), .w_real(W128_23_REAL), .w_imag(W128_23_IMAG), .p_real(s7_23_real), .p_imag(s7_23_imag), .q_real(s7_87_real), .q_imag(s7_87_imag));
butterfly #(.IWIDTH(23)) bf_s7_24 (.x_real(s6_24_real_r), .x_imag(s6_24_imag_r), .y_real(s6_88_real_r), .y_imag(s6_88_imag_r), .w_real(W128_24_REAL), .w_imag(W128_24_IMAG), .p_real(s7_24_real), .p_imag(s7_24_imag), .q_real(s7_88_real), .q_imag(s7_88_imag));
butterfly #(.IWIDTH(23)) bf_s7_25 (.x_real(s6_25_real_r), .x_imag(s6_25_imag_r), .y_real(s6_89_real_r), .y_imag(s6_89_imag_r), .w_real(W128_25_REAL), .w_imag(W128_25_IMAG), .p_real(s7_25_real), .p_imag(s7_25_imag), .q_real(s7_89_real), .q_imag(s7_89_imag));
butterfly #(.IWIDTH(23)) bf_s7_26 (.x_real(s6_26_real_r), .x_imag(s6_26_imag_r), .y_real(s6_90_real_r), .y_imag(s6_90_imag_r), .w_real(W128_26_REAL), .w_imag(W128_26_IMAG), .p_real(s7_26_real), .p_imag(s7_26_imag), .q_real(s7_90_real), .q_imag(s7_90_imag));
butterfly #(.IWIDTH(23)) bf_s7_27 (.x_real(s6_27_real_r), .x_imag(s6_27_imag_r), .y_real(s6_91_real_r), .y_imag(s6_91_imag_r), .w_real(W128_27_REAL), .w_imag(W128_27_IMAG), .p_real(s7_27_real), .p_imag(s7_27_imag), .q_real(s7_91_real), .q_imag(s7_91_imag));
butterfly #(.IWIDTH(23)) bf_s7_28 (.x_real(s6_28_real_r), .x_imag(s6_28_imag_r), .y_real(s6_92_real_r), .y_imag(s6_92_imag_r), .w_real(W128_28_REAL), .w_imag(W128_28_IMAG), .p_real(s7_28_real), .p_imag(s7_28_imag), .q_real(s7_92_real), .q_imag(s7_92_imag));
butterfly #(.IWIDTH(23)) bf_s7_29 (.x_real(s6_29_real_r), .x_imag(s6_29_imag_r), .y_real(s6_93_real_r), .y_imag(s6_93_imag_r), .w_real(W128_29_REAL), .w_imag(W128_29_IMAG), .p_real(s7_29_real), .p_imag(s7_29_imag), .q_real(s7_93_real), .q_imag(s7_93_imag));
butterfly #(.IWIDTH(23)) bf_s7_30 (.x_real(s6_30_real_r), .x_imag(s6_30_imag_r), .y_real(s6_94_real_r), .y_imag(s6_94_imag_r), .w_real(W128_30_REAL), .w_imag(W128_30_IMAG), .p_real(s7_30_real), .p_imag(s7_30_imag), .q_real(s7_94_real), .q_imag(s7_94_imag));
butterfly #(.IWIDTH(23)) bf_s7_31 (.x_real(s6_31_real_r), .x_imag(s6_31_imag_r), .y_real(s6_95_real_r), .y_imag(s6_95_imag_r), .w_real(W128_31_REAL), .w_imag(W128_31_IMAG), .p_real(s7_31_real), .p_imag(s7_31_imag), .q_real(s7_95_real), .q_imag(s7_95_imag));
butterfly #(.IWIDTH(23)) bf_s7_32 (.x_real(s6_32_real_r), .x_imag(s6_32_imag_r), .y_real(s6_96_real_r), .y_imag(s6_96_imag_r), .w_real(W128_32_REAL), .w_imag(W128_32_IMAG), .p_real(s7_32_real), .p_imag(s7_32_imag), .q_real(s7_96_real), .q_imag(s7_96_imag));
butterfly #(.IWIDTH(23)) bf_s7_33 (.x_real(s6_33_real_r), .x_imag(s6_33_imag_r), .y_real(s6_97_real_r), .y_imag(s6_97_imag_r), .w_real(W128_33_REAL), .w_imag(W128_33_IMAG), .p_real(s7_33_real), .p_imag(s7_33_imag), .q_real(s7_97_real), .q_imag(s7_97_imag));
butterfly #(.IWIDTH(23)) bf_s7_34 (.x_real(s6_34_real_r), .x_imag(s6_34_imag_r), .y_real(s6_98_real_r), .y_imag(s6_98_imag_r), .w_real(W128_34_REAL), .w_imag(W128_34_IMAG), .p_real(s7_34_real), .p_imag(s7_34_imag), .q_real(s7_98_real), .q_imag(s7_98_imag));
butterfly #(.IWIDTH(23)) bf_s7_35 (.x_real(s6_35_real_r), .x_imag(s6_35_imag_r), .y_real(s6_99_real_r), .y_imag(s6_99_imag_r), .w_real(W128_35_REAL), .w_imag(W128_35_IMAG), .p_real(s7_35_real), .p_imag(s7_35_imag), .q_real(s7_99_real), .q_imag(s7_99_imag));
butterfly #(.IWIDTH(23)) bf_s7_36 (.x_real(s6_36_real_r), .x_imag(s6_36_imag_r), .y_real(s6_100_real_r), .y_imag(s6_100_imag_r), .w_real(W128_36_REAL), .w_imag(W128_36_IMAG), .p_real(s7_36_real), .p_imag(s7_36_imag), .q_real(s7_100_real), .q_imag(s7_100_imag));
butterfly #(.IWIDTH(23)) bf_s7_37 (.x_real(s6_37_real_r), .x_imag(s6_37_imag_r), .y_real(s6_101_real_r), .y_imag(s6_101_imag_r), .w_real(W128_37_REAL), .w_imag(W128_37_IMAG), .p_real(s7_37_real), .p_imag(s7_37_imag), .q_real(s7_101_real), .q_imag(s7_101_imag));
butterfly #(.IWIDTH(23)) bf_s7_38 (.x_real(s6_38_real_r), .x_imag(s6_38_imag_r), .y_real(s6_102_real_r), .y_imag(s6_102_imag_r), .w_real(W128_38_REAL), .w_imag(W128_38_IMAG), .p_real(s7_38_real), .p_imag(s7_38_imag), .q_real(s7_102_real), .q_imag(s7_102_imag));
butterfly #(.IWIDTH(23)) bf_s7_39 (.x_real(s6_39_real_r), .x_imag(s6_39_imag_r), .y_real(s6_103_real_r), .y_imag(s6_103_imag_r), .w_real(W128_39_REAL), .w_imag(W128_39_IMAG), .p_real(s7_39_real), .p_imag(s7_39_imag), .q_real(s7_103_real), .q_imag(s7_103_imag));
butterfly #(.IWIDTH(23)) bf_s7_40 (.x_real(s6_40_real_r), .x_imag(s6_40_imag_r), .y_real(s6_104_real_r), .y_imag(s6_104_imag_r), .w_real(W128_40_REAL), .w_imag(W128_40_IMAG), .p_real(s7_40_real), .p_imag(s7_40_imag), .q_real(s7_104_real), .q_imag(s7_104_imag));
butterfly #(.IWIDTH(23)) bf_s7_41 (.x_real(s6_41_real_r), .x_imag(s6_41_imag_r), .y_real(s6_105_real_r), .y_imag(s6_105_imag_r), .w_real(W128_41_REAL), .w_imag(W128_41_IMAG), .p_real(s7_41_real), .p_imag(s7_41_imag), .q_real(s7_105_real), .q_imag(s7_105_imag));
butterfly #(.IWIDTH(23)) bf_s7_42 (.x_real(s6_42_real_r), .x_imag(s6_42_imag_r), .y_real(s6_106_real_r), .y_imag(s6_106_imag_r), .w_real(W128_42_REAL), .w_imag(W128_42_IMAG), .p_real(s7_42_real), .p_imag(s7_42_imag), .q_real(s7_106_real), .q_imag(s7_106_imag));
butterfly #(.IWIDTH(23)) bf_s7_43 (.x_real(s6_43_real_r), .x_imag(s6_43_imag_r), .y_real(s6_107_real_r), .y_imag(s6_107_imag_r), .w_real(W128_43_REAL), .w_imag(W128_43_IMAG), .p_real(s7_43_real), .p_imag(s7_43_imag), .q_real(s7_107_real), .q_imag(s7_107_imag));
butterfly #(.IWIDTH(23)) bf_s7_44 (.x_real(s6_44_real_r), .x_imag(s6_44_imag_r), .y_real(s6_108_real_r), .y_imag(s6_108_imag_r), .w_real(W128_44_REAL), .w_imag(W128_44_IMAG), .p_real(s7_44_real), .p_imag(s7_44_imag), .q_real(s7_108_real), .q_imag(s7_108_imag));
butterfly #(.IWIDTH(23)) bf_s7_45 (.x_real(s6_45_real_r), .x_imag(s6_45_imag_r), .y_real(s6_109_real_r), .y_imag(s6_109_imag_r), .w_real(W128_45_REAL), .w_imag(W128_45_IMAG), .p_real(s7_45_real), .p_imag(s7_45_imag), .q_real(s7_109_real), .q_imag(s7_109_imag));
butterfly #(.IWIDTH(23)) bf_s7_46 (.x_real(s6_46_real_r), .x_imag(s6_46_imag_r), .y_real(s6_110_real_r), .y_imag(s6_110_imag_r), .w_real(W128_46_REAL), .w_imag(W128_46_IMAG), .p_real(s7_46_real), .p_imag(s7_46_imag), .q_real(s7_110_real), .q_imag(s7_110_imag));
butterfly #(.IWIDTH(23)) bf_s7_47 (.x_real(s6_47_real_r), .x_imag(s6_47_imag_r), .y_real(s6_111_real_r), .y_imag(s6_111_imag_r), .w_real(W128_47_REAL), .w_imag(W128_47_IMAG), .p_real(s7_47_real), .p_imag(s7_47_imag), .q_real(s7_111_real), .q_imag(s7_111_imag));
butterfly #(.IWIDTH(23)) bf_s7_48 (.x_real(s6_48_real_r), .x_imag(s6_48_imag_r), .y_real(s6_112_real_r), .y_imag(s6_112_imag_r), .w_real(W128_48_REAL), .w_imag(W128_48_IMAG), .p_real(s7_48_real), .p_imag(s7_48_imag), .q_real(s7_112_real), .q_imag(s7_112_imag));
butterfly #(.IWIDTH(23)) bf_s7_49 (.x_real(s6_49_real_r), .x_imag(s6_49_imag_r), .y_real(s6_113_real_r), .y_imag(s6_113_imag_r), .w_real(W128_49_REAL), .w_imag(W128_49_IMAG), .p_real(s7_49_real), .p_imag(s7_49_imag), .q_real(s7_113_real), .q_imag(s7_113_imag));
butterfly #(.IWIDTH(23)) bf_s7_50 (.x_real(s6_50_real_r), .x_imag(s6_50_imag_r), .y_real(s6_114_real_r), .y_imag(s6_114_imag_r), .w_real(W128_50_REAL), .w_imag(W128_50_IMAG), .p_real(s7_50_real), .p_imag(s7_50_imag), .q_real(s7_114_real), .q_imag(s7_114_imag));
butterfly #(.IWIDTH(23)) bf_s7_51 (.x_real(s6_51_real_r), .x_imag(s6_51_imag_r), .y_real(s6_115_real_r), .y_imag(s6_115_imag_r), .w_real(W128_51_REAL), .w_imag(W128_51_IMAG), .p_real(s7_51_real), .p_imag(s7_51_imag), .q_real(s7_115_real), .q_imag(s7_115_imag));
butterfly #(.IWIDTH(23)) bf_s7_52 (.x_real(s6_52_real_r), .x_imag(s6_52_imag_r), .y_real(s6_116_real_r), .y_imag(s6_116_imag_r), .w_real(W128_52_REAL), .w_imag(W128_52_IMAG), .p_real(s7_52_real), .p_imag(s7_52_imag), .q_real(s7_116_real), .q_imag(s7_116_imag));
butterfly #(.IWIDTH(23)) bf_s7_53 (.x_real(s6_53_real_r), .x_imag(s6_53_imag_r), .y_real(s6_117_real_r), .y_imag(s6_117_imag_r), .w_real(W128_53_REAL), .w_imag(W128_53_IMAG), .p_real(s7_53_real), .p_imag(s7_53_imag), .q_real(s7_117_real), .q_imag(s7_117_imag));
butterfly #(.IWIDTH(23)) bf_s7_54 (.x_real(s6_54_real_r), .x_imag(s6_54_imag_r), .y_real(s6_118_real_r), .y_imag(s6_118_imag_r), .w_real(W128_54_REAL), .w_imag(W128_54_IMAG), .p_real(s7_54_real), .p_imag(s7_54_imag), .q_real(s7_118_real), .q_imag(s7_118_imag));
butterfly #(.IWIDTH(23)) bf_s7_55 (.x_real(s6_55_real_r), .x_imag(s6_55_imag_r), .y_real(s6_119_real_r), .y_imag(s6_119_imag_r), .w_real(W128_55_REAL), .w_imag(W128_55_IMAG), .p_real(s7_55_real), .p_imag(s7_55_imag), .q_real(s7_119_real), .q_imag(s7_119_imag));
butterfly #(.IWIDTH(23)) bf_s7_56 (.x_real(s6_56_real_r), .x_imag(s6_56_imag_r), .y_real(s6_120_real_r), .y_imag(s6_120_imag_r), .w_real(W128_56_REAL), .w_imag(W128_56_IMAG), .p_real(s7_56_real), .p_imag(s7_56_imag), .q_real(s7_120_real), .q_imag(s7_120_imag));
butterfly #(.IWIDTH(23)) bf_s7_57 (.x_real(s6_57_real_r), .x_imag(s6_57_imag_r), .y_real(s6_121_real_r), .y_imag(s6_121_imag_r), .w_real(W128_57_REAL), .w_imag(W128_57_IMAG), .p_real(s7_57_real), .p_imag(s7_57_imag), .q_real(s7_121_real), .q_imag(s7_121_imag));
butterfly #(.IWIDTH(23)) bf_s7_58 (.x_real(s6_58_real_r), .x_imag(s6_58_imag_r), .y_real(s6_122_real_r), .y_imag(s6_122_imag_r), .w_real(W128_58_REAL), .w_imag(W128_58_IMAG), .p_real(s7_58_real), .p_imag(s7_58_imag), .q_real(s7_122_real), .q_imag(s7_122_imag));
butterfly #(.IWIDTH(23)) bf_s7_59 (.x_real(s6_59_real_r), .x_imag(s6_59_imag_r), .y_real(s6_123_real_r), .y_imag(s6_123_imag_r), .w_real(W128_59_REAL), .w_imag(W128_59_IMAG), .p_real(s7_59_real), .p_imag(s7_59_imag), .q_real(s7_123_real), .q_imag(s7_123_imag));
butterfly #(.IWIDTH(23)) bf_s7_60 (.x_real(s6_60_real_r), .x_imag(s6_60_imag_r), .y_real(s6_124_real_r), .y_imag(s6_124_imag_r), .w_real(W128_60_REAL), .w_imag(W128_60_IMAG), .p_real(s7_60_real), .p_imag(s7_60_imag), .q_real(s7_124_real), .q_imag(s7_124_imag));
butterfly #(.IWIDTH(23)) bf_s7_61 (.x_real(s6_61_real_r), .x_imag(s6_61_imag_r), .y_real(s6_125_real_r), .y_imag(s6_125_imag_r), .w_real(W128_61_REAL), .w_imag(W128_61_IMAG), .p_real(s7_61_real), .p_imag(s7_61_imag), .q_real(s7_125_real), .q_imag(s7_125_imag));
butterfly #(.IWIDTH(23)) bf_s7_62 (.x_real(s6_62_real_r), .x_imag(s6_62_imag_r), .y_real(s6_126_real_r), .y_imag(s6_126_imag_r), .w_real(W128_62_REAL), .w_imag(W128_62_IMAG), .p_real(s7_62_real), .p_imag(s7_62_imag), .q_real(s7_126_real), .q_imag(s7_126_imag));
butterfly #(.IWIDTH(23)) bf_s7_63 (.x_real(s6_63_real_r), .x_imag(s6_63_imag_r), .y_real(s6_127_real_r), .y_imag(s6_127_imag_r), .w_real(W128_63_REAL), .w_imag(W128_63_IMAG), .p_real(s7_63_real), .p_imag(s7_63_imag), .q_real(s7_127_real), .q_imag(s7_127_imag));

// Pipeline registers after Stage 7
reg signed [23:0] s7_0_real_r, s7_0_imag_r;
reg signed [23:0] s7_1_real_r, s7_1_imag_r;
reg signed [23:0] s7_2_real_r, s7_2_imag_r;
reg signed [23:0] s7_3_real_r, s7_3_imag_r;
reg signed [23:0] s7_4_real_r, s7_4_imag_r;
reg signed [23:0] s7_5_real_r, s7_5_imag_r;
reg signed [23:0] s7_6_real_r, s7_6_imag_r;
reg signed [23:0] s7_7_real_r, s7_7_imag_r;
reg signed [23:0] s7_8_real_r, s7_8_imag_r;
reg signed [23:0] s7_9_real_r, s7_9_imag_r;
reg signed [23:0] s7_10_real_r, s7_10_imag_r;
reg signed [23:0] s7_11_real_r, s7_11_imag_r;
reg signed [23:0] s7_12_real_r, s7_12_imag_r;
reg signed [23:0] s7_13_real_r, s7_13_imag_r;
reg signed [23:0] s7_14_real_r, s7_14_imag_r;
reg signed [23:0] s7_15_real_r, s7_15_imag_r;
reg signed [23:0] s7_16_real_r, s7_16_imag_r;
reg signed [23:0] s7_17_real_r, s7_17_imag_r;
reg signed [23:0] s7_18_real_r, s7_18_imag_r;
reg signed [23:0] s7_19_real_r, s7_19_imag_r;
reg signed [23:0] s7_20_real_r, s7_20_imag_r;
reg signed [23:0] s7_21_real_r, s7_21_imag_r;
reg signed [23:0] s7_22_real_r, s7_22_imag_r;
reg signed [23:0] s7_23_real_r, s7_23_imag_r;
reg signed [23:0] s7_24_real_r, s7_24_imag_r;
reg signed [23:0] s7_25_real_r, s7_25_imag_r;
reg signed [23:0] s7_26_real_r, s7_26_imag_r;
reg signed [23:0] s7_27_real_r, s7_27_imag_r;
reg signed [23:0] s7_28_real_r, s7_28_imag_r;
reg signed [23:0] s7_29_real_r, s7_29_imag_r;
reg signed [23:0] s7_30_real_r, s7_30_imag_r;
reg signed [23:0] s7_31_real_r, s7_31_imag_r;
reg signed [23:0] s7_32_real_r, s7_32_imag_r;
reg signed [23:0] s7_33_real_r, s7_33_imag_r;
reg signed [23:0] s7_34_real_r, s7_34_imag_r;
reg signed [23:0] s7_35_real_r, s7_35_imag_r;
reg signed [23:0] s7_36_real_r, s7_36_imag_r;
reg signed [23:0] s7_37_real_r, s7_37_imag_r;
reg signed [23:0] s7_38_real_r, s7_38_imag_r;
reg signed [23:0] s7_39_real_r, s7_39_imag_r;
reg signed [23:0] s7_40_real_r, s7_40_imag_r;
reg signed [23:0] s7_41_real_r, s7_41_imag_r;
reg signed [23:0] s7_42_real_r, s7_42_imag_r;
reg signed [23:0] s7_43_real_r, s7_43_imag_r;
reg signed [23:0] s7_44_real_r, s7_44_imag_r;
reg signed [23:0] s7_45_real_r, s7_45_imag_r;
reg signed [23:0] s7_46_real_r, s7_46_imag_r;
reg signed [23:0] s7_47_real_r, s7_47_imag_r;
reg signed [23:0] s7_48_real_r, s7_48_imag_r;
reg signed [23:0] s7_49_real_r, s7_49_imag_r;
reg signed [23:0] s7_50_real_r, s7_50_imag_r;
reg signed [23:0] s7_51_real_r, s7_51_imag_r;
reg signed [23:0] s7_52_real_r, s7_52_imag_r;
reg signed [23:0] s7_53_real_r, s7_53_imag_r;
reg signed [23:0] s7_54_real_r, s7_54_imag_r;
reg signed [23:0] s7_55_real_r, s7_55_imag_r;
reg signed [23:0] s7_56_real_r, s7_56_imag_r;
reg signed [23:0] s7_57_real_r, s7_57_imag_r;
reg signed [23:0] s7_58_real_r, s7_58_imag_r;
reg signed [23:0] s7_59_real_r, s7_59_imag_r;
reg signed [23:0] s7_60_real_r, s7_60_imag_r;
reg signed [23:0] s7_61_real_r, s7_61_imag_r;
reg signed [23:0] s7_62_real_r, s7_62_imag_r;
reg signed [23:0] s7_63_real_r, s7_63_imag_r;
reg signed [23:0] s7_64_real_r, s7_64_imag_r;
reg signed [23:0] s7_65_real_r, s7_65_imag_r;
reg signed [23:0] s7_66_real_r, s7_66_imag_r;
reg signed [23:0] s7_67_real_r, s7_67_imag_r;
reg signed [23:0] s7_68_real_r, s7_68_imag_r;
reg signed [23:0] s7_69_real_r, s7_69_imag_r;
reg signed [23:0] s7_70_real_r, s7_70_imag_r;
reg signed [23:0] s7_71_real_r, s7_71_imag_r;
reg signed [23:0] s7_72_real_r, s7_72_imag_r;
reg signed [23:0] s7_73_real_r, s7_73_imag_r;
reg signed [23:0] s7_74_real_r, s7_74_imag_r;
reg signed [23:0] s7_75_real_r, s7_75_imag_r;
reg signed [23:0] s7_76_real_r, s7_76_imag_r;
reg signed [23:0] s7_77_real_r, s7_77_imag_r;
reg signed [23:0] s7_78_real_r, s7_78_imag_r;
reg signed [23:0] s7_79_real_r, s7_79_imag_r;
reg signed [23:0] s7_80_real_r, s7_80_imag_r;
reg signed [23:0] s7_81_real_r, s7_81_imag_r;
reg signed [23:0] s7_82_real_r, s7_82_imag_r;
reg signed [23:0] s7_83_real_r, s7_83_imag_r;
reg signed [23:0] s7_84_real_r, s7_84_imag_r;
reg signed [23:0] s7_85_real_r, s7_85_imag_r;
reg signed [23:0] s7_86_real_r, s7_86_imag_r;
reg signed [23:0] s7_87_real_r, s7_87_imag_r;
reg signed [23:0] s7_88_real_r, s7_88_imag_r;
reg signed [23:0] s7_89_real_r, s7_89_imag_r;
reg signed [23:0] s7_90_real_r, s7_90_imag_r;
reg signed [23:0] s7_91_real_r, s7_91_imag_r;
reg signed [23:0] s7_92_real_r, s7_92_imag_r;
reg signed [23:0] s7_93_real_r, s7_93_imag_r;
reg signed [23:0] s7_94_real_r, s7_94_imag_r;
reg signed [23:0] s7_95_real_r, s7_95_imag_r;
reg signed [23:0] s7_96_real_r, s7_96_imag_r;
reg signed [23:0] s7_97_real_r, s7_97_imag_r;
reg signed [23:0] s7_98_real_r, s7_98_imag_r;
reg signed [23:0] s7_99_real_r, s7_99_imag_r;
reg signed [23:0] s7_100_real_r, s7_100_imag_r;
reg signed [23:0] s7_101_real_r, s7_101_imag_r;
reg signed [23:0] s7_102_real_r, s7_102_imag_r;
reg signed [23:0] s7_103_real_r, s7_103_imag_r;
reg signed [23:0] s7_104_real_r, s7_104_imag_r;
reg signed [23:0] s7_105_real_r, s7_105_imag_r;
reg signed [23:0] s7_106_real_r, s7_106_imag_r;
reg signed [23:0] s7_107_real_r, s7_107_imag_r;
reg signed [23:0] s7_108_real_r, s7_108_imag_r;
reg signed [23:0] s7_109_real_r, s7_109_imag_r;
reg signed [23:0] s7_110_real_r, s7_110_imag_r;
reg signed [23:0] s7_111_real_r, s7_111_imag_r;
reg signed [23:0] s7_112_real_r, s7_112_imag_r;
reg signed [23:0] s7_113_real_r, s7_113_imag_r;
reg signed [23:0] s7_114_real_r, s7_114_imag_r;
reg signed [23:0] s7_115_real_r, s7_115_imag_r;
reg signed [23:0] s7_116_real_r, s7_116_imag_r;
reg signed [23:0] s7_117_real_r, s7_117_imag_r;
reg signed [23:0] s7_118_real_r, s7_118_imag_r;
reg signed [23:0] s7_119_real_r, s7_119_imag_r;
reg signed [23:0] s7_120_real_r, s7_120_imag_r;
reg signed [23:0] s7_121_real_r, s7_121_imag_r;
reg signed [23:0] s7_122_real_r, s7_122_imag_r;
reg signed [23:0] s7_123_real_r, s7_123_imag_r;
reg signed [23:0] s7_124_real_r, s7_124_imag_r;
reg signed [23:0] s7_125_real_r, s7_125_imag_r;
reg signed [23:0] s7_126_real_r, s7_126_imag_r;
reg signed [23:0] s7_127_real_r, s7_127_imag_r;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        s7_0_real_r <= 24'd0;  s7_0_imag_r <= 24'd0;
        s7_1_real_r <= 24'd0;  s7_1_imag_r <= 24'd0;
        s7_2_real_r <= 24'd0;  s7_2_imag_r <= 24'd0;
        s7_3_real_r <= 24'd0;  s7_3_imag_r <= 24'd0;
        s7_4_real_r <= 24'd0;  s7_4_imag_r <= 24'd0;
        s7_5_real_r <= 24'd0;  s7_5_imag_r <= 24'd0;
        s7_6_real_r <= 24'd0;  s7_6_imag_r <= 24'd0;
        s7_7_real_r <= 24'd0;  s7_7_imag_r <= 24'd0;
        s7_8_real_r <= 24'd0;  s7_8_imag_r <= 24'd0;
        s7_9_real_r <= 24'd0;  s7_9_imag_r <= 24'd0;
        s7_10_real_r <= 24'd0;  s7_10_imag_r <= 24'd0;
        s7_11_real_r <= 24'd0;  s7_11_imag_r <= 24'd0;
        s7_12_real_r <= 24'd0;  s7_12_imag_r <= 24'd0;
        s7_13_real_r <= 24'd0;  s7_13_imag_r <= 24'd0;
        s7_14_real_r <= 24'd0;  s7_14_imag_r <= 24'd0;
        s7_15_real_r <= 24'd0;  s7_15_imag_r <= 24'd0;
        s7_16_real_r <= 24'd0;  s7_16_imag_r <= 24'd0;
        s7_17_real_r <= 24'd0;  s7_17_imag_r <= 24'd0;
        s7_18_real_r <= 24'd0;  s7_18_imag_r <= 24'd0;
        s7_19_real_r <= 24'd0;  s7_19_imag_r <= 24'd0;
        s7_20_real_r <= 24'd0;  s7_20_imag_r <= 24'd0;
        s7_21_real_r <= 24'd0;  s7_21_imag_r <= 24'd0;
        s7_22_real_r <= 24'd0;  s7_22_imag_r <= 24'd0;
        s7_23_real_r <= 24'd0;  s7_23_imag_r <= 24'd0;
        s7_24_real_r <= 24'd0;  s7_24_imag_r <= 24'd0;
        s7_25_real_r <= 24'd0;  s7_25_imag_r <= 24'd0;
        s7_26_real_r <= 24'd0;  s7_26_imag_r <= 24'd0;
        s7_27_real_r <= 24'd0;  s7_27_imag_r <= 24'd0;
        s7_28_real_r <= 24'd0;  s7_28_imag_r <= 24'd0;
        s7_29_real_r <= 24'd0;  s7_29_imag_r <= 24'd0;
        s7_30_real_r <= 24'd0;  s7_30_imag_r <= 24'd0;
        s7_31_real_r <= 24'd0;  s7_31_imag_r <= 24'd0;
        s7_32_real_r <= 24'd0;  s7_32_imag_r <= 24'd0;
        s7_33_real_r <= 24'd0;  s7_33_imag_r <= 24'd0;
        s7_34_real_r <= 24'd0;  s7_34_imag_r <= 24'd0;
        s7_35_real_r <= 24'd0;  s7_35_imag_r <= 24'd0;
        s7_36_real_r <= 24'd0;  s7_36_imag_r <= 24'd0;
        s7_37_real_r <= 24'd0;  s7_37_imag_r <= 24'd0;
        s7_38_real_r <= 24'd0;  s7_38_imag_r <= 24'd0;
        s7_39_real_r <= 24'd0;  s7_39_imag_r <= 24'd0;
        s7_40_real_r <= 24'd0;  s7_40_imag_r <= 24'd0;
        s7_41_real_r <= 24'd0;  s7_41_imag_r <= 24'd0;
        s7_42_real_r <= 24'd0;  s7_42_imag_r <= 24'd0;
        s7_43_real_r <= 24'd0;  s7_43_imag_r <= 24'd0;
        s7_44_real_r <= 24'd0;  s7_44_imag_r <= 24'd0;
        s7_45_real_r <= 24'd0;  s7_45_imag_r <= 24'd0;
        s7_46_real_r <= 24'd0;  s7_46_imag_r <= 24'd0;
        s7_47_real_r <= 24'd0;  s7_47_imag_r <= 24'd0;
        s7_48_real_r <= 24'd0;  s7_48_imag_r <= 24'd0;
        s7_49_real_r <= 24'd0;  s7_49_imag_r <= 24'd0;
        s7_50_real_r <= 24'd0;  s7_50_imag_r <= 24'd0;
        s7_51_real_r <= 24'd0;  s7_51_imag_r <= 24'd0;
        s7_52_real_r <= 24'd0;  s7_52_imag_r <= 24'd0;
        s7_53_real_r <= 24'd0;  s7_53_imag_r <= 24'd0;
        s7_54_real_r <= 24'd0;  s7_54_imag_r <= 24'd0;
        s7_55_real_r <= 24'd0;  s7_55_imag_r <= 24'd0;
        s7_56_real_r <= 24'd0;  s7_56_imag_r <= 24'd0;
        s7_57_real_r <= 24'd0;  s7_57_imag_r <= 24'd0;
        s7_58_real_r <= 24'd0;  s7_58_imag_r <= 24'd0;
        s7_59_real_r <= 24'd0;  s7_59_imag_r <= 24'd0;
        s7_60_real_r <= 24'd0;  s7_60_imag_r <= 24'd0;
        s7_61_real_r <= 24'd0;  s7_61_imag_r <= 24'd0;
        s7_62_real_r <= 24'd0;  s7_62_imag_r <= 24'd0;
        s7_63_real_r <= 24'd0;  s7_63_imag_r <= 24'd0;
        s7_64_real_r <= 24'd0;  s7_64_imag_r <= 24'd0;
        s7_65_real_r <= 24'd0;  s7_65_imag_r <= 24'd0;
        s7_66_real_r <= 24'd0;  s7_66_imag_r <= 24'd0;
        s7_67_real_r <= 24'd0;  s7_67_imag_r <= 24'd0;
        s7_68_real_r <= 24'd0;  s7_68_imag_r <= 24'd0;
        s7_69_real_r <= 24'd0;  s7_69_imag_r <= 24'd0;
        s7_70_real_r <= 24'd0;  s7_70_imag_r <= 24'd0;
        s7_71_real_r <= 24'd0;  s7_71_imag_r <= 24'd0;
        s7_72_real_r <= 24'd0;  s7_72_imag_r <= 24'd0;
        s7_73_real_r <= 24'd0;  s7_73_imag_r <= 24'd0;
        s7_74_real_r <= 24'd0;  s7_74_imag_r <= 24'd0;
        s7_75_real_r <= 24'd0;  s7_75_imag_r <= 24'd0;
        s7_76_real_r <= 24'd0;  s7_76_imag_r <= 24'd0;
        s7_77_real_r <= 24'd0;  s7_77_imag_r <= 24'd0;
        s7_78_real_r <= 24'd0;  s7_78_imag_r <= 24'd0;
        s7_79_real_r <= 24'd0;  s7_79_imag_r <= 24'd0;
        s7_80_real_r <= 24'd0;  s7_80_imag_r <= 24'd0;
        s7_81_real_r <= 24'd0;  s7_81_imag_r <= 24'd0;
        s7_82_real_r <= 24'd0;  s7_82_imag_r <= 24'd0;
        s7_83_real_r <= 24'd0;  s7_83_imag_r <= 24'd0;
        s7_84_real_r <= 24'd0;  s7_84_imag_r <= 24'd0;
        s7_85_real_r <= 24'd0;  s7_85_imag_r <= 24'd0;
        s7_86_real_r <= 24'd0;  s7_86_imag_r <= 24'd0;
        s7_87_real_r <= 24'd0;  s7_87_imag_r <= 24'd0;
        s7_88_real_r <= 24'd0;  s7_88_imag_r <= 24'd0;
        s7_89_real_r <= 24'd0;  s7_89_imag_r <= 24'd0;
        s7_90_real_r <= 24'd0;  s7_90_imag_r <= 24'd0;
        s7_91_real_r <= 24'd0;  s7_91_imag_r <= 24'd0;
        s7_92_real_r <= 24'd0;  s7_92_imag_r <= 24'd0;
        s7_93_real_r <= 24'd0;  s7_93_imag_r <= 24'd0;
        s7_94_real_r <= 24'd0;  s7_94_imag_r <= 24'd0;
        s7_95_real_r <= 24'd0;  s7_95_imag_r <= 24'd0;
        s7_96_real_r <= 24'd0;  s7_96_imag_r <= 24'd0;
        s7_97_real_r <= 24'd0;  s7_97_imag_r <= 24'd0;
        s7_98_real_r <= 24'd0;  s7_98_imag_r <= 24'd0;
        s7_99_real_r <= 24'd0;  s7_99_imag_r <= 24'd0;
        s7_100_real_r <= 24'd0;  s7_100_imag_r <= 24'd0;
        s7_101_real_r <= 24'd0;  s7_101_imag_r <= 24'd0;
        s7_102_real_r <= 24'd0;  s7_102_imag_r <= 24'd0;
        s7_103_real_r <= 24'd0;  s7_103_imag_r <= 24'd0;
        s7_104_real_r <= 24'd0;  s7_104_imag_r <= 24'd0;
        s7_105_real_r <= 24'd0;  s7_105_imag_r <= 24'd0;
        s7_106_real_r <= 24'd0;  s7_106_imag_r <= 24'd0;
        s7_107_real_r <= 24'd0;  s7_107_imag_r <= 24'd0;
        s7_108_real_r <= 24'd0;  s7_108_imag_r <= 24'd0;
        s7_109_real_r <= 24'd0;  s7_109_imag_r <= 24'd0;
        s7_110_real_r <= 24'd0;  s7_110_imag_r <= 24'd0;
        s7_111_real_r <= 24'd0;  s7_111_imag_r <= 24'd0;
        s7_112_real_r <= 24'd0;  s7_112_imag_r <= 24'd0;
        s7_113_real_r <= 24'd0;  s7_113_imag_r <= 24'd0;
        s7_114_real_r <= 24'd0;  s7_114_imag_r <= 24'd0;
        s7_115_real_r <= 24'd0;  s7_115_imag_r <= 24'd0;
        s7_116_real_r <= 24'd0;  s7_116_imag_r <= 24'd0;
        s7_117_real_r <= 24'd0;  s7_117_imag_r <= 24'd0;
        s7_118_real_r <= 24'd0;  s7_118_imag_r <= 24'd0;
        s7_119_real_r <= 24'd0;  s7_119_imag_r <= 24'd0;
        s7_120_real_r <= 24'd0;  s7_120_imag_r <= 24'd0;
        s7_121_real_r <= 24'd0;  s7_121_imag_r <= 24'd0;
        s7_122_real_r <= 24'd0;  s7_122_imag_r <= 24'd0;
        s7_123_real_r <= 24'd0;  s7_123_imag_r <= 24'd0;
        s7_124_real_r <= 24'd0;  s7_124_imag_r <= 24'd0;
        s7_125_real_r <= 24'd0;  s7_125_imag_r <= 24'd0;
        s7_126_real_r <= 24'd0;  s7_126_imag_r <= 24'd0;
        s7_127_real_r <= 24'd0;  s7_127_imag_r <= 24'd0;
    end else begin
        s7_0_real_r <= s7_0_real;  s7_0_imag_r <= s7_0_imag;
        s7_1_real_r <= s7_1_real;  s7_1_imag_r <= s7_1_imag;
        s7_2_real_r <= s7_2_real;  s7_2_imag_r <= s7_2_imag;
        s7_3_real_r <= s7_3_real;  s7_3_imag_r <= s7_3_imag;
        s7_4_real_r <= s7_4_real;  s7_4_imag_r <= s7_4_imag;
        s7_5_real_r <= s7_5_real;  s7_5_imag_r <= s7_5_imag;
        s7_6_real_r <= s7_6_real;  s7_6_imag_r <= s7_6_imag;
        s7_7_real_r <= s7_7_real;  s7_7_imag_r <= s7_7_imag;
        s7_8_real_r <= s7_8_real;  s7_8_imag_r <= s7_8_imag;
        s7_9_real_r <= s7_9_real;  s7_9_imag_r <= s7_9_imag;
        s7_10_real_r <= s7_10_real;  s7_10_imag_r <= s7_10_imag;
        s7_11_real_r <= s7_11_real;  s7_11_imag_r <= s7_11_imag;
        s7_12_real_r <= s7_12_real;  s7_12_imag_r <= s7_12_imag;
        s7_13_real_r <= s7_13_real;  s7_13_imag_r <= s7_13_imag;
        s7_14_real_r <= s7_14_real;  s7_14_imag_r <= s7_14_imag;
        s7_15_real_r <= s7_15_real;  s7_15_imag_r <= s7_15_imag;
        s7_16_real_r <= s7_16_real;  s7_16_imag_r <= s7_16_imag;
        s7_17_real_r <= s7_17_real;  s7_17_imag_r <= s7_17_imag;
        s7_18_real_r <= s7_18_real;  s7_18_imag_r <= s7_18_imag;
        s7_19_real_r <= s7_19_real;  s7_19_imag_r <= s7_19_imag;
        s7_20_real_r <= s7_20_real;  s7_20_imag_r <= s7_20_imag;
        s7_21_real_r <= s7_21_real;  s7_21_imag_r <= s7_21_imag;
        s7_22_real_r <= s7_22_real;  s7_22_imag_r <= s7_22_imag;
        s7_23_real_r <= s7_23_real;  s7_23_imag_r <= s7_23_imag;
        s7_24_real_r <= s7_24_real;  s7_24_imag_r <= s7_24_imag;
        s7_25_real_r <= s7_25_real;  s7_25_imag_r <= s7_25_imag;
        s7_26_real_r <= s7_26_real;  s7_26_imag_r <= s7_26_imag;
        s7_27_real_r <= s7_27_real;  s7_27_imag_r <= s7_27_imag;
        s7_28_real_r <= s7_28_real;  s7_28_imag_r <= s7_28_imag;
        s7_29_real_r <= s7_29_real;  s7_29_imag_r <= s7_29_imag;
        s7_30_real_r <= s7_30_real;  s7_30_imag_r <= s7_30_imag;
        s7_31_real_r <= s7_31_real;  s7_31_imag_r <= s7_31_imag;
        s7_32_real_r <= s7_32_real;  s7_32_imag_r <= s7_32_imag;
        s7_33_real_r <= s7_33_real;  s7_33_imag_r <= s7_33_imag;
        s7_34_real_r <= s7_34_real;  s7_34_imag_r <= s7_34_imag;
        s7_35_real_r <= s7_35_real;  s7_35_imag_r <= s7_35_imag;
        s7_36_real_r <= s7_36_real;  s7_36_imag_r <= s7_36_imag;
        s7_37_real_r <= s7_37_real;  s7_37_imag_r <= s7_37_imag;
        s7_38_real_r <= s7_38_real;  s7_38_imag_r <= s7_38_imag;
        s7_39_real_r <= s7_39_real;  s7_39_imag_r <= s7_39_imag;
        s7_40_real_r <= s7_40_real;  s7_40_imag_r <= s7_40_imag;
        s7_41_real_r <= s7_41_real;  s7_41_imag_r <= s7_41_imag;
        s7_42_real_r <= s7_42_real;  s7_42_imag_r <= s7_42_imag;
        s7_43_real_r <= s7_43_real;  s7_43_imag_r <= s7_43_imag;
        s7_44_real_r <= s7_44_real;  s7_44_imag_r <= s7_44_imag;
        s7_45_real_r <= s7_45_real;  s7_45_imag_r <= s7_45_imag;
        s7_46_real_r <= s7_46_real;  s7_46_imag_r <= s7_46_imag;
        s7_47_real_r <= s7_47_real;  s7_47_imag_r <= s7_47_imag;
        s7_48_real_r <= s7_48_real;  s7_48_imag_r <= s7_48_imag;
        s7_49_real_r <= s7_49_real;  s7_49_imag_r <= s7_49_imag;
        s7_50_real_r <= s7_50_real;  s7_50_imag_r <= s7_50_imag;
        s7_51_real_r <= s7_51_real;  s7_51_imag_r <= s7_51_imag;
        s7_52_real_r <= s7_52_real;  s7_52_imag_r <= s7_52_imag;
        s7_53_real_r <= s7_53_real;  s7_53_imag_r <= s7_53_imag;
        s7_54_real_r <= s7_54_real;  s7_54_imag_r <= s7_54_imag;
        s7_55_real_r <= s7_55_real;  s7_55_imag_r <= s7_55_imag;
        s7_56_real_r <= s7_56_real;  s7_56_imag_r <= s7_56_imag;
        s7_57_real_r <= s7_57_real;  s7_57_imag_r <= s7_57_imag;
        s7_58_real_r <= s7_58_real;  s7_58_imag_r <= s7_58_imag;
        s7_59_real_r <= s7_59_real;  s7_59_imag_r <= s7_59_imag;
        s7_60_real_r <= s7_60_real;  s7_60_imag_r <= s7_60_imag;
        s7_61_real_r <= s7_61_real;  s7_61_imag_r <= s7_61_imag;
        s7_62_real_r <= s7_62_real;  s7_62_imag_r <= s7_62_imag;
        s7_63_real_r <= s7_63_real;  s7_63_imag_r <= s7_63_imag;
        s7_64_real_r <= s7_64_real;  s7_64_imag_r <= s7_64_imag;
        s7_65_real_r <= s7_65_real;  s7_65_imag_r <= s7_65_imag;
        s7_66_real_r <= s7_66_real;  s7_66_imag_r <= s7_66_imag;
        s7_67_real_r <= s7_67_real;  s7_67_imag_r <= s7_67_imag;
        s7_68_real_r <= s7_68_real;  s7_68_imag_r <= s7_68_imag;
        s7_69_real_r <= s7_69_real;  s7_69_imag_r <= s7_69_imag;
        s7_70_real_r <= s7_70_real;  s7_70_imag_r <= s7_70_imag;
        s7_71_real_r <= s7_71_real;  s7_71_imag_r <= s7_71_imag;
        s7_72_real_r <= s7_72_real;  s7_72_imag_r <= s7_72_imag;
        s7_73_real_r <= s7_73_real;  s7_73_imag_r <= s7_73_imag;
        s7_74_real_r <= s7_74_real;  s7_74_imag_r <= s7_74_imag;
        s7_75_real_r <= s7_75_real;  s7_75_imag_r <= s7_75_imag;
        s7_76_real_r <= s7_76_real;  s7_76_imag_r <= s7_76_imag;
        s7_77_real_r <= s7_77_real;  s7_77_imag_r <= s7_77_imag;
        s7_78_real_r <= s7_78_real;  s7_78_imag_r <= s7_78_imag;
        s7_79_real_r <= s7_79_real;  s7_79_imag_r <= s7_79_imag;
        s7_80_real_r <= s7_80_real;  s7_80_imag_r <= s7_80_imag;
        s7_81_real_r <= s7_81_real;  s7_81_imag_r <= s7_81_imag;
        s7_82_real_r <= s7_82_real;  s7_82_imag_r <= s7_82_imag;
        s7_83_real_r <= s7_83_real;  s7_83_imag_r <= s7_83_imag;
        s7_84_real_r <= s7_84_real;  s7_84_imag_r <= s7_84_imag;
        s7_85_real_r <= s7_85_real;  s7_85_imag_r <= s7_85_imag;
        s7_86_real_r <= s7_86_real;  s7_86_imag_r <= s7_86_imag;
        s7_87_real_r <= s7_87_real;  s7_87_imag_r <= s7_87_imag;
        s7_88_real_r <= s7_88_real;  s7_88_imag_r <= s7_88_imag;
        s7_89_real_r <= s7_89_real;  s7_89_imag_r <= s7_89_imag;
        s7_90_real_r <= s7_90_real;  s7_90_imag_r <= s7_90_imag;
        s7_91_real_r <= s7_91_real;  s7_91_imag_r <= s7_91_imag;
        s7_92_real_r <= s7_92_real;  s7_92_imag_r <= s7_92_imag;
        s7_93_real_r <= s7_93_real;  s7_93_imag_r <= s7_93_imag;
        s7_94_real_r <= s7_94_real;  s7_94_imag_r <= s7_94_imag;
        s7_95_real_r <= s7_95_real;  s7_95_imag_r <= s7_95_imag;
        s7_96_real_r <= s7_96_real;  s7_96_imag_r <= s7_96_imag;
        s7_97_real_r <= s7_97_real;  s7_97_imag_r <= s7_97_imag;
        s7_98_real_r <= s7_98_real;  s7_98_imag_r <= s7_98_imag;
        s7_99_real_r <= s7_99_real;  s7_99_imag_r <= s7_99_imag;
        s7_100_real_r <= s7_100_real;  s7_100_imag_r <= s7_100_imag;
        s7_101_real_r <= s7_101_real;  s7_101_imag_r <= s7_101_imag;
        s7_102_real_r <= s7_102_real;  s7_102_imag_r <= s7_102_imag;
        s7_103_real_r <= s7_103_real;  s7_103_imag_r <= s7_103_imag;
        s7_104_real_r <= s7_104_real;  s7_104_imag_r <= s7_104_imag;
        s7_105_real_r <= s7_105_real;  s7_105_imag_r <= s7_105_imag;
        s7_106_real_r <= s7_106_real;  s7_106_imag_r <= s7_106_imag;
        s7_107_real_r <= s7_107_real;  s7_107_imag_r <= s7_107_imag;
        s7_108_real_r <= s7_108_real;  s7_108_imag_r <= s7_108_imag;
        s7_109_real_r <= s7_109_real;  s7_109_imag_r <= s7_109_imag;
        s7_110_real_r <= s7_110_real;  s7_110_imag_r <= s7_110_imag;
        s7_111_real_r <= s7_111_real;  s7_111_imag_r <= s7_111_imag;
        s7_112_real_r <= s7_112_real;  s7_112_imag_r <= s7_112_imag;
        s7_113_real_r <= s7_113_real;  s7_113_imag_r <= s7_113_imag;
        s7_114_real_r <= s7_114_real;  s7_114_imag_r <= s7_114_imag;
        s7_115_real_r <= s7_115_real;  s7_115_imag_r <= s7_115_imag;
        s7_116_real_r <= s7_116_real;  s7_116_imag_r <= s7_116_imag;
        s7_117_real_r <= s7_117_real;  s7_117_imag_r <= s7_117_imag;
        s7_118_real_r <= s7_118_real;  s7_118_imag_r <= s7_118_imag;
        s7_119_real_r <= s7_119_real;  s7_119_imag_r <= s7_119_imag;
        s7_120_real_r <= s7_120_real;  s7_120_imag_r <= s7_120_imag;
        s7_121_real_r <= s7_121_real;  s7_121_imag_r <= s7_121_imag;
        s7_122_real_r <= s7_122_real;  s7_122_imag_r <= s7_122_imag;
        s7_123_real_r <= s7_123_real;  s7_123_imag_r <= s7_123_imag;
        s7_124_real_r <= s7_124_real;  s7_124_imag_r <= s7_124_imag;
        s7_125_real_r <= s7_125_real;  s7_125_imag_r <= s7_125_imag;
        s7_126_real_r <= s7_126_real;  s7_126_imag_r <= s7_126_imag;
        s7_127_real_r <= s7_127_real;  s7_127_imag_r <= s7_127_imag;
    end
end

// ============================================================
// Output Assignment
// ============================================================
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        y0_real <= 24'd0;  y0_imag <= 24'd0;
        y1_real <= 24'd0;  y1_imag <= 24'd0;
        y2_real <= 24'd0;  y2_imag <= 24'd0;
        y3_real <= 24'd0;  y3_imag <= 24'd0;
        y4_real <= 24'd0;  y4_imag <= 24'd0;
        y5_real <= 24'd0;  y5_imag <= 24'd0;
        y6_real <= 24'd0;  y6_imag <= 24'd0;
        y7_real <= 24'd0;  y7_imag <= 24'd0;
        y8_real <= 24'd0;  y8_imag <= 24'd0;
        y9_real <= 24'd0;  y9_imag <= 24'd0;
        y10_real <= 24'd0;  y10_imag <= 24'd0;
        y11_real <= 24'd0;  y11_imag <= 24'd0;
        y12_real <= 24'd0;  y12_imag <= 24'd0;
        y13_real <= 24'd0;  y13_imag <= 24'd0;
        y14_real <= 24'd0;  y14_imag <= 24'd0;
        y15_real <= 24'd0;  y15_imag <= 24'd0;
        y16_real <= 24'd0;  y16_imag <= 24'd0;
        y17_real <= 24'd0;  y17_imag <= 24'd0;
        y18_real <= 24'd0;  y18_imag <= 24'd0;
        y19_real <= 24'd0;  y19_imag <= 24'd0;
        y20_real <= 24'd0;  y20_imag <= 24'd0;
        y21_real <= 24'd0;  y21_imag <= 24'd0;
        y22_real <= 24'd0;  y22_imag <= 24'd0;
        y23_real <= 24'd0;  y23_imag <= 24'd0;
        y24_real <= 24'd0;  y24_imag <= 24'd0;
        y25_real <= 24'd0;  y25_imag <= 24'd0;
        y26_real <= 24'd0;  y26_imag <= 24'd0;
        y27_real <= 24'd0;  y27_imag <= 24'd0;
        y28_real <= 24'd0;  y28_imag <= 24'd0;
        y29_real <= 24'd0;  y29_imag <= 24'd0;
        y30_real <= 24'd0;  y30_imag <= 24'd0;
        y31_real <= 24'd0;  y31_imag <= 24'd0;
        y32_real <= 24'd0;  y32_imag <= 24'd0;
        y33_real <= 24'd0;  y33_imag <= 24'd0;
        y34_real <= 24'd0;  y34_imag <= 24'd0;
        y35_real <= 24'd0;  y35_imag <= 24'd0;
        y36_real <= 24'd0;  y36_imag <= 24'd0;
        y37_real <= 24'd0;  y37_imag <= 24'd0;
        y38_real <= 24'd0;  y38_imag <= 24'd0;
        y39_real <= 24'd0;  y39_imag <= 24'd0;
        y40_real <= 24'd0;  y40_imag <= 24'd0;
        y41_real <= 24'd0;  y41_imag <= 24'd0;
        y42_real <= 24'd0;  y42_imag <= 24'd0;
        y43_real <= 24'd0;  y43_imag <= 24'd0;
        y44_real <= 24'd0;  y44_imag <= 24'd0;
        y45_real <= 24'd0;  y45_imag <= 24'd0;
        y46_real <= 24'd0;  y46_imag <= 24'd0;
        y47_real <= 24'd0;  y47_imag <= 24'd0;
        y48_real <= 24'd0;  y48_imag <= 24'd0;
        y49_real <= 24'd0;  y49_imag <= 24'd0;
        y50_real <= 24'd0;  y50_imag <= 24'd0;
        y51_real <= 24'd0;  y51_imag <= 24'd0;
        y52_real <= 24'd0;  y52_imag <= 24'd0;
        y53_real <= 24'd0;  y53_imag <= 24'd0;
        y54_real <= 24'd0;  y54_imag <= 24'd0;
        y55_real <= 24'd0;  y55_imag <= 24'd0;
        y56_real <= 24'd0;  y56_imag <= 24'd0;
        y57_real <= 24'd0;  y57_imag <= 24'd0;
        y58_real <= 24'd0;  y58_imag <= 24'd0;
        y59_real <= 24'd0;  y59_imag <= 24'd0;
        y60_real <= 24'd0;  y60_imag <= 24'd0;
        y61_real <= 24'd0;  y61_imag <= 24'd0;
        y62_real <= 24'd0;  y62_imag <= 24'd0;
        y63_real <= 24'd0;  y63_imag <= 24'd0;
        y64_real <= 24'd0;  y64_imag <= 24'd0;
        y65_real <= 24'd0;  y65_imag <= 24'd0;
        y66_real <= 24'd0;  y66_imag <= 24'd0;
        y67_real <= 24'd0;  y67_imag <= 24'd0;
        y68_real <= 24'd0;  y68_imag <= 24'd0;
        y69_real <= 24'd0;  y69_imag <= 24'd0;
        y70_real <= 24'd0;  y70_imag <= 24'd0;
        y71_real <= 24'd0;  y71_imag <= 24'd0;
        y72_real <= 24'd0;  y72_imag <= 24'd0;
        y73_real <= 24'd0;  y73_imag <= 24'd0;
        y74_real <= 24'd0;  y74_imag <= 24'd0;
        y75_real <= 24'd0;  y75_imag <= 24'd0;
        y76_real <= 24'd0;  y76_imag <= 24'd0;
        y77_real <= 24'd0;  y77_imag <= 24'd0;
        y78_real <= 24'd0;  y78_imag <= 24'd0;
        y79_real <= 24'd0;  y79_imag <= 24'd0;
        y80_real <= 24'd0;  y80_imag <= 24'd0;
        y81_real <= 24'd0;  y81_imag <= 24'd0;
        y82_real <= 24'd0;  y82_imag <= 24'd0;
        y83_real <= 24'd0;  y83_imag <= 24'd0;
        y84_real <= 24'd0;  y84_imag <= 24'd0;
        y85_real <= 24'd0;  y85_imag <= 24'd0;
        y86_real <= 24'd0;  y86_imag <= 24'd0;
        y87_real <= 24'd0;  y87_imag <= 24'd0;
        y88_real <= 24'd0;  y88_imag <= 24'd0;
        y89_real <= 24'd0;  y89_imag <= 24'd0;
        y90_real <= 24'd0;  y90_imag <= 24'd0;
        y91_real <= 24'd0;  y91_imag <= 24'd0;
        y92_real <= 24'd0;  y92_imag <= 24'd0;
        y93_real <= 24'd0;  y93_imag <= 24'd0;
        y94_real <= 24'd0;  y94_imag <= 24'd0;
        y95_real <= 24'd0;  y95_imag <= 24'd0;
        y96_real <= 24'd0;  y96_imag <= 24'd0;
        y97_real <= 24'd0;  y97_imag <= 24'd0;
        y98_real <= 24'd0;  y98_imag <= 24'd0;
        y99_real <= 24'd0;  y99_imag <= 24'd0;
        y100_real <= 24'd0;  y100_imag <= 24'd0;
        y101_real <= 24'd0;  y101_imag <= 24'd0;
        y102_real <= 24'd0;  y102_imag <= 24'd0;
        y103_real <= 24'd0;  y103_imag <= 24'd0;
        y104_real <= 24'd0;  y104_imag <= 24'd0;
        y105_real <= 24'd0;  y105_imag <= 24'd0;
        y106_real <= 24'd0;  y106_imag <= 24'd0;
        y107_real <= 24'd0;  y107_imag <= 24'd0;
        y108_real <= 24'd0;  y108_imag <= 24'd0;
        y109_real <= 24'd0;  y109_imag <= 24'd0;
        y110_real <= 24'd0;  y110_imag <= 24'd0;
        y111_real <= 24'd0;  y111_imag <= 24'd0;
        y112_real <= 24'd0;  y112_imag <= 24'd0;
        y113_real <= 24'd0;  y113_imag <= 24'd0;
        y114_real <= 24'd0;  y114_imag <= 24'd0;
        y115_real <= 24'd0;  y115_imag <= 24'd0;
        y116_real <= 24'd0;  y116_imag <= 24'd0;
        y117_real <= 24'd0;  y117_imag <= 24'd0;
        y118_real <= 24'd0;  y118_imag <= 24'd0;
        y119_real <= 24'd0;  y119_imag <= 24'd0;
        y120_real <= 24'd0;  y120_imag <= 24'd0;
        y121_real <= 24'd0;  y121_imag <= 24'd0;
        y122_real <= 24'd0;  y122_imag <= 24'd0;
        y123_real <= 24'd0;  y123_imag <= 24'd0;
        y124_real <= 24'd0;  y124_imag <= 24'd0;
        y125_real <= 24'd0;  y125_imag <= 24'd0;
        y126_real <= 24'd0;  y126_imag <= 24'd0;
        y127_real <= 24'd0;  y127_imag <= 24'd0;
    end else begin
        y0_real <= s7_0_real_r;  y0_imag <= s7_0_imag_r;
        y1_real <= s7_1_real_r;  y1_imag <= s7_1_imag_r;
        y2_real <= s7_2_real_r;  y2_imag <= s7_2_imag_r;
        y3_real <= s7_3_real_r;  y3_imag <= s7_3_imag_r;
        y4_real <= s7_4_real_r;  y4_imag <= s7_4_imag_r;
        y5_real <= s7_5_real_r;  y5_imag <= s7_5_imag_r;
        y6_real <= s7_6_real_r;  y6_imag <= s7_6_imag_r;
        y7_real <= s7_7_real_r;  y7_imag <= s7_7_imag_r;
        y8_real <= s7_8_real_r;  y8_imag <= s7_8_imag_r;
        y9_real <= s7_9_real_r;  y9_imag <= s7_9_imag_r;
        y10_real <= s7_10_real_r;  y10_imag <= s7_10_imag_r;
        y11_real <= s7_11_real_r;  y11_imag <= s7_11_imag_r;
        y12_real <= s7_12_real_r;  y12_imag <= s7_12_imag_r;
        y13_real <= s7_13_real_r;  y13_imag <= s7_13_imag_r;
        y14_real <= s7_14_real_r;  y14_imag <= s7_14_imag_r;
        y15_real <= s7_15_real_r;  y15_imag <= s7_15_imag_r;
        y16_real <= s7_16_real_r;  y16_imag <= s7_16_imag_r;
        y17_real <= s7_17_real_r;  y17_imag <= s7_17_imag_r;
        y18_real <= s7_18_real_r;  y18_imag <= s7_18_imag_r;
        y19_real <= s7_19_real_r;  y19_imag <= s7_19_imag_r;
        y20_real <= s7_20_real_r;  y20_imag <= s7_20_imag_r;
        y21_real <= s7_21_real_r;  y21_imag <= s7_21_imag_r;
        y22_real <= s7_22_real_r;  y22_imag <= s7_22_imag_r;
        y23_real <= s7_23_real_r;  y23_imag <= s7_23_imag_r;
        y24_real <= s7_24_real_r;  y24_imag <= s7_24_imag_r;
        y25_real <= s7_25_real_r;  y25_imag <= s7_25_imag_r;
        y26_real <= s7_26_real_r;  y26_imag <= s7_26_imag_r;
        y27_real <= s7_27_real_r;  y27_imag <= s7_27_imag_r;
        y28_real <= s7_28_real_r;  y28_imag <= s7_28_imag_r;
        y29_real <= s7_29_real_r;  y29_imag <= s7_29_imag_r;
        y30_real <= s7_30_real_r;  y30_imag <= s7_30_imag_r;
        y31_real <= s7_31_real_r;  y31_imag <= s7_31_imag_r;
        y32_real <= s7_32_real_r;  y32_imag <= s7_32_imag_r;
        y33_real <= s7_33_real_r;  y33_imag <= s7_33_imag_r;
        y34_real <= s7_34_real_r;  y34_imag <= s7_34_imag_r;
        y35_real <= s7_35_real_r;  y35_imag <= s7_35_imag_r;
        y36_real <= s7_36_real_r;  y36_imag <= s7_36_imag_r;
        y37_real <= s7_37_real_r;  y37_imag <= s7_37_imag_r;
        y38_real <= s7_38_real_r;  y38_imag <= s7_38_imag_r;
        y39_real <= s7_39_real_r;  y39_imag <= s7_39_imag_r;
        y40_real <= s7_40_real_r;  y40_imag <= s7_40_imag_r;
        y41_real <= s7_41_real_r;  y41_imag <= s7_41_imag_r;
        y42_real <= s7_42_real_r;  y42_imag <= s7_42_imag_r;
        y43_real <= s7_43_real_r;  y43_imag <= s7_43_imag_r;
        y44_real <= s7_44_real_r;  y44_imag <= s7_44_imag_r;
        y45_real <= s7_45_real_r;  y45_imag <= s7_45_imag_r;
        y46_real <= s7_46_real_r;  y46_imag <= s7_46_imag_r;
        y47_real <= s7_47_real_r;  y47_imag <= s7_47_imag_r;
        y48_real <= s7_48_real_r;  y48_imag <= s7_48_imag_r;
        y49_real <= s7_49_real_r;  y49_imag <= s7_49_imag_r;
        y50_real <= s7_50_real_r;  y50_imag <= s7_50_imag_r;
        y51_real <= s7_51_real_r;  y51_imag <= s7_51_imag_r;
        y52_real <= s7_52_real_r;  y52_imag <= s7_52_imag_r;
        y53_real <= s7_53_real_r;  y53_imag <= s7_53_imag_r;
        y54_real <= s7_54_real_r;  y54_imag <= s7_54_imag_r;
        y55_real <= s7_55_real_r;  y55_imag <= s7_55_imag_r;
        y56_real <= s7_56_real_r;  y56_imag <= s7_56_imag_r;
        y57_real <= s7_57_real_r;  y57_imag <= s7_57_imag_r;
        y58_real <= s7_58_real_r;  y58_imag <= s7_58_imag_r;
        y59_real <= s7_59_real_r;  y59_imag <= s7_59_imag_r;
        y60_real <= s7_60_real_r;  y60_imag <= s7_60_imag_r;
        y61_real <= s7_61_real_r;  y61_imag <= s7_61_imag_r;
        y62_real <= s7_62_real_r;  y62_imag <= s7_62_imag_r;
        y63_real <= s7_63_real_r;  y63_imag <= s7_63_imag_r;
        y64_real <= s7_64_real_r;  y64_imag <= s7_64_imag_r;
        y65_real <= s7_65_real_r;  y65_imag <= s7_65_imag_r;
        y66_real <= s7_66_real_r;  y66_imag <= s7_66_imag_r;
        y67_real <= s7_67_real_r;  y67_imag <= s7_67_imag_r;
        y68_real <= s7_68_real_r;  y68_imag <= s7_68_imag_r;
        y69_real <= s7_69_real_r;  y69_imag <= s7_69_imag_r;
        y70_real <= s7_70_real_r;  y70_imag <= s7_70_imag_r;
        y71_real <= s7_71_real_r;  y71_imag <= s7_71_imag_r;
        y72_real <= s7_72_real_r;  y72_imag <= s7_72_imag_r;
        y73_real <= s7_73_real_r;  y73_imag <= s7_73_imag_r;
        y74_real <= s7_74_real_r;  y74_imag <= s7_74_imag_r;
        y75_real <= s7_75_real_r;  y75_imag <= s7_75_imag_r;
        y76_real <= s7_76_real_r;  y76_imag <= s7_76_imag_r;
        y77_real <= s7_77_real_r;  y77_imag <= s7_77_imag_r;
        y78_real <= s7_78_real_r;  y78_imag <= s7_78_imag_r;
        y79_real <= s7_79_real_r;  y79_imag <= s7_79_imag_r;
        y80_real <= s7_80_real_r;  y80_imag <= s7_80_imag_r;
        y81_real <= s7_81_real_r;  y81_imag <= s7_81_imag_r;
        y82_real <= s7_82_real_r;  y82_imag <= s7_82_imag_r;
        y83_real <= s7_83_real_r;  y83_imag <= s7_83_imag_r;
        y84_real <= s7_84_real_r;  y84_imag <= s7_84_imag_r;
        y85_real <= s7_85_real_r;  y85_imag <= s7_85_imag_r;
        y86_real <= s7_86_real_r;  y86_imag <= s7_86_imag_r;
        y87_real <= s7_87_real_r;  y87_imag <= s7_87_imag_r;
        y88_real <= s7_88_real_r;  y88_imag <= s7_88_imag_r;
        y89_real <= s7_89_real_r;  y89_imag <= s7_89_imag_r;
        y90_real <= s7_90_real_r;  y90_imag <= s7_90_imag_r;
        y91_real <= s7_91_real_r;  y91_imag <= s7_91_imag_r;
        y92_real <= s7_92_real_r;  y92_imag <= s7_92_imag_r;
        y93_real <= s7_93_real_r;  y93_imag <= s7_93_imag_r;
        y94_real <= s7_94_real_r;  y94_imag <= s7_94_imag_r;
        y95_real <= s7_95_real_r;  y95_imag <= s7_95_imag_r;
        y96_real <= s7_96_real_r;  y96_imag <= s7_96_imag_r;
        y97_real <= s7_97_real_r;  y97_imag <= s7_97_imag_r;
        y98_real <= s7_98_real_r;  y98_imag <= s7_98_imag_r;
        y99_real <= s7_99_real_r;  y99_imag <= s7_99_imag_r;
        y100_real <= s7_100_real_r;  y100_imag <= s7_100_imag_r;
        y101_real <= s7_101_real_r;  y101_imag <= s7_101_imag_r;
        y102_real <= s7_102_real_r;  y102_imag <= s7_102_imag_r;
        y103_real <= s7_103_real_r;  y103_imag <= s7_103_imag_r;
        y104_real <= s7_104_real_r;  y104_imag <= s7_104_imag_r;
        y105_real <= s7_105_real_r;  y105_imag <= s7_105_imag_r;
        y106_real <= s7_106_real_r;  y106_imag <= s7_106_imag_r;
        y107_real <= s7_107_real_r;  y107_imag <= s7_107_imag_r;
        y108_real <= s7_108_real_r;  y108_imag <= s7_108_imag_r;
        y109_real <= s7_109_real_r;  y109_imag <= s7_109_imag_r;
        y110_real <= s7_110_real_r;  y110_imag <= s7_110_imag_r;
        y111_real <= s7_111_real_r;  y111_imag <= s7_111_imag_r;
        y112_real <= s7_112_real_r;  y112_imag <= s7_112_imag_r;
        y113_real <= s7_113_real_r;  y113_imag <= s7_113_imag_r;
        y114_real <= s7_114_real_r;  y114_imag <= s7_114_imag_r;
        y115_real <= s7_115_real_r;  y115_imag <= s7_115_imag_r;
        y116_real <= s7_116_real_r;  y116_imag <= s7_116_imag_r;
        y117_real <= s7_117_real_r;  y117_imag <= s7_117_imag_r;
        y118_real <= s7_118_real_r;  y118_imag <= s7_118_imag_r;
        y119_real <= s7_119_real_r;  y119_imag <= s7_119_imag_r;
        y120_real <= s7_120_real_r;  y120_imag <= s7_120_imag_r;
        y121_real <= s7_121_real_r;  y121_imag <= s7_121_imag_r;
        y122_real <= s7_122_real_r;  y122_imag <= s7_122_imag_r;
        y123_real <= s7_123_real_r;  y123_imag <= s7_123_imag_r;
        y124_real <= s7_124_real_r;  y124_imag <= s7_124_imag_r;
        y125_real <= s7_125_real_r;  y125_imag <= s7_125_imag_r;
        y126_real <= s7_126_real_r;  y126_imag <= s7_126_imag_r;
        y127_real <= s7_127_real_r;  y127_imag <= s7_127_imag_r;
    end
end

endmodule
