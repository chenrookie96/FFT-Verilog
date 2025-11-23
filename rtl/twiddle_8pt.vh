// Twiddle Factors for 8-point FFT
// Format: Q4.12 (17-bit signed fixed-point)
// W_8^k = cos(2*pi*k/8) - j*sin(2*pi*k/8)
// Generated manually (will be replaced by MATLAB script)

// W_8^0 = 1.000000 + 0.000000j
parameter signed [16:0] W8_0_REAL = 17'sd4096;   // 1.0 * 4096
parameter signed [16:0] W8_0_IMAG = 17'sd0;      // 0.0 * 4096

// W_8^1 = 0.707107 - 0.707107j
parameter signed [16:0] W8_1_REAL = 17'sd2896;   // 0.707107 * 4096 ≈ 2896
parameter signed [16:0] W8_1_IMAG = -17'sd2896;  // -0.707107 * 4096 ≈ -2896

// W_8^2 = 0.000000 - 1.000000j
parameter signed [16:0] W8_2_REAL = 17'sd0;      // 0.0 * 4096
parameter signed [16:0] W8_2_IMAG = -17'sd4096;  // -1.0 * 4096

// W_8^3 = -0.707107 - 0.707107j
parameter signed [16:0] W8_3_REAL = -17'sd2896;  // -0.707107 * 4096 ≈ -2896
parameter signed [16:0] W8_3_IMAG = -17'sd2896;  // -0.707107 * 4096 ≈ -2896

// W_8^4 = -1.000000 + 0.000000j
parameter signed [16:0] W8_4_REAL = -17'sd4096;  // -1.0 * 4096
parameter signed [16:0] W8_4_IMAG = 17'sd0;      // 0.0 * 4096

// W_8^5 = -0.707107 + 0.707107j
parameter signed [16:0] W8_5_REAL = -17'sd2896;  // -0.707107 * 4096 ≈ -2896
parameter signed [16:0] W8_5_IMAG = 17'sd2896;   // 0.707107 * 4096 ≈ 2896

// W_8^6 = 0.000000 + 1.000000j
parameter signed [16:0] W8_6_REAL = 17'sd0;      // 0.0 * 4096
parameter signed [16:0] W8_6_IMAG = 17'sd4096;   // 1.0 * 4096

// W_8^7 = 0.707107 + 0.707107j
parameter signed [16:0] W8_7_REAL = 17'sd2896;   // 0.707107 * 4096 ≈ 2896
parameter signed [16:0] W8_7_IMAG = 17'sd2896;   // 0.707107 * 4096 ≈ 2896
