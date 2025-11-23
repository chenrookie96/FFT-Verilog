// 32-Point FFT Testbench - Complete 6 Test Suite
// Outputs all 32 points for MATLAB verification

`timescale 1ns / 1ps

module fft_32pt_tb;

// Test signals
reg  signed [16:0] x0_real, x0_imag, x1_real, x1_imag;
reg  signed [16:0] x2_real, x2_imag, x3_real, x3_imag;
reg  signed [16:0] x4_real, x4_imag, x5_real, x5_imag;
reg  signed [16:0] x6_real, x6_imag, x7_real, x7_imag;
reg  signed [16:0] x8_real, x8_imag, x9_real, x9_imag;
reg  signed [16:0] x10_real, x10_imag, x11_real, x11_imag;
reg  signed [16:0] x12_real, x12_imag, x13_real, x13_imag;
reg  signed [16:0] x14_real, x14_imag, x15_real, x15_imag;
reg  signed [16:0] x16_real, x16_imag, x17_real, x17_imag;
reg  signed [16:0] x18_real, x18_imag, x19_real, x19_imag;
reg  signed [16:0] x20_real, x20_imag, x21_real, x21_imag;
reg  signed [16:0] x22_real, x22_imag, x23_real, x23_imag;
reg  signed [16:0] x24_real, x24_imag, x25_real, x25_imag;
reg  signed [16:0] x26_real, x26_imag, x27_real, x27_imag;
reg  signed [16:0] x28_real, x28_imag, x29_real, x29_imag;
reg  signed [16:0] x30_real, x30_imag, x31_real, x31_imag;

wire signed [21:0] y0_real, y0_imag, y1_real, y1_imag;
wire signed [21:0] y2_real, y2_imag, y3_real, y3_imag;
wire signed [21:0] y4_real, y4_imag, y5_real, y5_imag;
wire signed [21:0] y6_real, y6_imag, y7_real, y7_imag;
wire signed [21:0] y8_real, y8_imag, y9_real, y9_imag;
wire signed [21:0] y10_real, y10_imag, y11_real, y11_imag;
wire signed [21:0] y12_real, y12_imag, y13_real, y13_imag;
wire signed [21:0] y14_real, y14_imag, y15_real, y15_imag;
wire signed [21:0] y16_real, y16_imag, y17_real, y17_imag;
wire signed [21:0] y18_real, y18_imag, y19_real, y19_imag;
wire signed [21:0] y20_real, y20_imag, y21_real, y21_imag;
wire signed [21:0] y22_real, y22_imag, y23_real, y23_imag;
wire signed [21:0] y24_real, y24_imag, y25_real, y25_imag;
wire signed [21:0] y26_real, y26_imag, y27_real, y27_imag;
wire signed [21:0] y28_real, y28_imag, y29_real, y29_imag;
wire signed [21:0] y30_real, y30_imag, y31_real, y31_imag;

// Instantiate FFT
fft_32pt uut (
    .x0_real(x0_real), .x0_imag(x0_imag), .x1_real(x1_real), .x1_imag(x1_imag),
    .x2_real(x2_real), .x2_imag(x2_imag), .x3_real(x3_real), .x3_imag(x3_imag),
    .x4_real(x4_real), .x4_imag(x4_imag), .x5_real(x5_real), .x5_imag(x5_imag),
    .x6_real(x6_real), .x6_imag(x6_imag), .x7_real(x7_real), .x7_imag(x7_imag),
    .x8_real(x8_real), .x8_imag(x8_imag), .x9_real(x9_real), .x9_imag(x9_imag),
    .x10_real(x10_real), .x10_imag(x10_imag), .x11_real(x11_real), .x11_imag(x11_imag),
    .x12_real(x12_real), .x12_imag(x12_imag), .x13_real(x13_real), .x13_imag(x13_imag),
    .x14_real(x14_real), .x14_imag(x14_imag), .x15_real(x15_real), .x15_imag(x15_imag),
    .x16_real(x16_real), .x16_imag(x16_imag), .x17_real(x17_real), .x17_imag(x17_imag),
    .x18_real(x18_real), .x18_imag(x18_imag), .x19_real(x19_real), .x19_imag(x19_imag),
    .x20_real(x20_real), .x20_imag(x20_imag), .x21_real(x21_real), .x21_imag(x21_imag),
    .x22_real(x22_real), .x22_imag(x22_imag), .x23_real(x23_real), .x23_imag(x23_imag),
    .x24_real(x24_real), .x24_imag(x24_imag), .x25_real(x25_real), .x25_imag(x25_imag),
    .x26_real(x26_real), .x26_imag(x26_imag), .x27_real(x27_real), .x27_imag(x27_imag),
    .x28_real(x28_real), .x28_imag(x28_imag), .x29_real(x29_real), .x29_imag(x29_imag),
    .x30_real(x30_real), .x30_imag(x30_imag), .x31_real(x31_real), .x31_imag(x31_imag),
    .y0_real(y0_real), .y0_imag(y0_imag), .y1_real(y1_real), .y1_imag(y1_imag),
    .y2_real(y2_real), .y2_imag(y2_imag), .y3_real(y3_real), .y3_imag(y3_imag),
    .y4_real(y4_real), .y4_imag(y4_imag), .y5_real(y5_real), .y5_imag(y5_imag),
    .y6_real(y6_real), .y6_imag(y6_imag), .y7_real(y7_real), .y7_imag(y7_imag),
    .y8_real(y8_real), .y8_imag(y8_imag), .y9_real(y9_real), .y9_imag(y9_imag),
    .y10_real(y10_real), .y10_imag(y10_imag), .y11_real(y11_real), .y11_imag(y11_imag),
    .y12_real(y12_real), .y12_imag(y12_imag), .y13_real(y13_real), .y13_imag(y13_imag),
    .y14_real(y14_real), .y14_imag(y14_imag), .y15_real(y15_real), .y15_imag(y15_imag),
    .y16_real(y16_real), .y16_imag(y16_imag), .y17_real(y17_real), .y17_imag(y17_imag),
    .y18_real(y18_real), .y18_imag(y18_imag), .y19_real(y19_real), .y19_imag(y19_imag),
    .y20_real(y20_real), .y20_imag(y20_imag), .y21_real(y21_real), .y21_imag(y21_imag),
    .y22_real(y22_real), .y22_imag(y22_imag), .y23_real(y23_real), .y23_imag(y23_imag),
    .y24_real(y24_real), .y24_imag(y24_imag), .y25_real(y25_real), .y25_imag(y25_imag),
    .y26_real(y26_real), .y26_imag(y26_imag), .y27_real(y27_real), .y27_imag(y27_imag),
    .y28_real(y28_real), .y28_imag(y28_imag), .y29_real(y29_real), .y29_imag(y29_imag),
    .y30_real(y30_real), .y30_imag(y30_imag), .y31_real(y31_real), .y31_imag(y31_imag)
);

// Fixed-point conversion
function signed [16:0] to_fixed;
    input real value;
    begin
        to_fixed = value * 4096.0;
    end
endfunction

function real to_float;
    input signed [21:0] value;
    begin
        to_float = $itor(value) / 4096.0;
    end
endfunction

// Display complex number
task display_complex;
    input integer index;
    input real re;
    input real im;
    begin
        $write("Y[%2d] = ", index);
        $write("%f", re);
        if (im >= 0)
            $write(" + ");
        else
            $write(" - ");
        if (im >= 0)
            $display("%fj", im);
        else
            $display("%fj", -im);
    end
endtask

// Display all 32 outputs
task display_all_outputs;
    begin
        display_complex(0, to_float(y0_real), to_float(y0_imag));
        display_complex(1, to_float(y1_real), to_float(y1_imag));
        display_complex(2, to_float(y2_real), to_float(y2_imag));
        display_complex(3, to_float(y3_real), to_float(y3_imag));
        display_complex(4, to_float(y4_real), to_float(y4_imag));
        display_complex(5, to_float(y5_real), to_float(y5_imag));
        display_complex(6, to_float(y6_real), to_float(y6_imag));
        display_complex(7, to_float(y7_real), to_float(y7_imag));
        display_complex(8, to_float(y8_real), to_float(y8_imag));
        display_complex(9, to_float(y9_real), to_float(y9_imag));
        display_complex(10, to_float(y10_real), to_float(y10_imag));
        display_complex(11, to_float(y11_real), to_float(y11_imag));
        display_complex(12, to_float(y12_real), to_float(y12_imag));
        display_complex(13, to_float(y13_real), to_float(y13_imag));
        display_complex(14, to_float(y14_real), to_float(y14_imag));
        display_complex(15, to_float(y15_real), to_float(y15_imag));
        display_complex(16, to_float(y16_real), to_float(y16_imag));
        display_complex(17, to_float(y17_real), to_float(y17_imag));
        display_complex(18, to_float(y18_real), to_float(y18_imag));
        display_complex(19, to_float(y19_real), to_float(y19_imag));
        display_complex(20, to_float(y20_real), to_float(y20_imag));
        display_complex(21, to_float(y21_real), to_float(y21_imag));
        display_complex(22, to_float(y22_real), to_float(y22_imag));
        display_complex(23, to_float(y23_real), to_float(y23_imag));
        display_complex(24, to_float(y24_real), to_float(y24_imag));
        display_complex(25, to_float(y25_real), to_float(y25_imag));
        display_complex(26, to_float(y26_real), to_float(y26_imag));
        display_complex(27, to_float(y27_real), to_float(y27_imag));
        display_complex(28, to_float(y28_real), to_float(y28_imag));
        display_complex(29, to_float(y29_real), to_float(y29_imag));
        display_complex(30, to_float(y30_real), to_float(y30_imag));
        display_complex(31, to_float(y31_real), to_float(y31_imag));
    end
endtask

// Set all inputs to zero
task clear_inputs;
    begin
        x0_real = 17'sd0; x0_imag = 17'sd0;
        x1_real = 17'sd0; x1_imag = 17'sd0;
        x2_real = 17'sd0; x2_imag = 17'sd0;
        x3_real = 17'sd0; x3_imag = 17'sd0;
        x4_real = 17'sd0; x4_imag = 17'sd0;
        x5_real = 17'sd0; x5_imag = 17'sd0;
        x6_real = 17'sd0; x6_imag = 17'sd0;
        x7_real = 17'sd0; x7_imag = 17'sd0;
        x8_real = 17'sd0; x8_imag = 17'sd0;
        x9_real = 17'sd0; x9_imag = 17'sd0;
        x10_real = 17'sd0; x10_imag = 17'sd0;
        x11_real = 17'sd0; x11_imag = 17'sd0;
        x12_real = 17'sd0; x12_imag = 17'sd0;
        x13_real = 17'sd0; x13_imag = 17'sd0;
        x14_real = 17'sd0; x14_imag = 17'sd0;
        x15_real = 17'sd0; x15_imag = 17'sd0;
        x16_real = 17'sd0; x16_imag = 17'sd0;
        x17_real = 17'sd0; x17_imag = 17'sd0;
        x18_real = 17'sd0; x18_imag = 17'sd0;
        x19_real = 17'sd0; x19_imag = 17'sd0;
        x20_real = 17'sd0; x20_imag = 17'sd0;
        x21_real = 17'sd0; x21_imag = 17'sd0;
        x22_real = 17'sd0; x22_imag = 17'sd0;
        x23_real = 17'sd0; x23_imag = 17'sd0;
        x24_real = 17'sd0; x24_imag = 17'sd0;
        x25_real = 17'sd0; x25_imag = 17'sd0;
        x26_real = 17'sd0; x26_imag = 17'sd0;
        x27_real = 17'sd0; x27_imag = 17'sd0;
        x28_real = 17'sd0; x28_imag = 17'sd0;
        x29_real = 17'sd0; x29_imag = 17'sd0;
        x30_real = 17'sd0; x30_imag = 17'sd0;
        x31_real = 17'sd0; x31_imag = 17'sd0;
    end
endtask

// Test procedure
initial begin
    $display("========================================");
    $display("32-Point FFT Complete Test Suite");
    $display("========================================");
    $display("");
    
    // Test 1: Impulse
    $display("Test 1: Impulse Signal");
    $display("Input: [1, 0, 0, ..., 0]");
    clear_inputs;
    x0_real = to_fixed(1.0);
    #10;
    $display("Output:");
    display_all_outputs;
    $display("Expected: All outputs = 1.0 + 0.0j");
    $display("");
    
    // Test 2: DC Signal
    $display("Test 2: DC Signal");
    $display("Input: [1, 1, 1, ..., 1]");
    clear_inputs;
    x0_real = to_fixed(1.0); x1_real = to_fixed(1.0);
    x2_real = to_fixed(1.0); x3_real = to_fixed(1.0);
    x4_real = to_fixed(1.0); x5_real = to_fixed(1.0);
    x6_real = to_fixed(1.0); x7_real = to_fixed(1.0);
    x8_real = to_fixed(1.0); x9_real = to_fixed(1.0);
    x10_real = to_fixed(1.0); x11_real = to_fixed(1.0);
    x12_real = to_fixed(1.0); x13_real = to_fixed(1.0);
    x14_real = to_fixed(1.0); x15_real = to_fixed(1.0);
    x16_real = to_fixed(1.0); x17_real = to_fixed(1.0);
    x18_real = to_fixed(1.0); x19_real = to_fixed(1.0);
    x20_real = to_fixed(1.0); x21_real = to_fixed(1.0);
    x22_real = to_fixed(1.0); x23_real = to_fixed(1.0);
    x24_real = to_fixed(1.0); x25_real = to_fixed(1.0);
    x26_real = to_fixed(1.0); x27_real = to_fixed(1.0);
    x28_real = to_fixed(1.0); x29_real = to_fixed(1.0);
    x30_real = to_fixed(1.0); x31_real = to_fixed(1.0);
    #10;
    $display("Output:");
    display_all_outputs;
    $display("Expected: Y[0] = 32.0, others = 0.0");
    $display("");
    
    // Test 3: Nyquist
    $display("Test 3: Alternating Signal (Nyquist)");
    $display("Input: [1, -1, 1, -1, ..., 1, -1]");
    clear_inputs;
    x0_real = to_fixed(1.0);  x1_real = to_fixed(-1.0);
    x2_real = to_fixed(1.0);  x3_real = to_fixed(-1.0);
    x4_real = to_fixed(1.0);  x5_real = to_fixed(-1.0);
    x6_real = to_fixed(1.0);  x7_real = to_fixed(-1.0);
    x8_real = to_fixed(1.0);  x9_real = to_fixed(-1.0);
    x10_real = to_fixed(1.0); x11_real = to_fixed(-1.0);
    x12_real = to_fixed(1.0); x13_real = to_fixed(-1.0);
    x14_real = to_fixed(1.0); x15_real = to_fixed(-1.0);
    x16_real = to_fixed(1.0); x17_real = to_fixed(-1.0);
    x18_real = to_fixed(1.0); x19_real = to_fixed(-1.0);
    x20_real = to_fixed(1.0); x21_real = to_fixed(-1.0);
    x22_real = to_fixed(1.0); x23_real = to_fixed(-1.0);
    x24_real = to_fixed(1.0); x25_real = to_fixed(-1.0);
    x26_real = to_fixed(1.0); x27_real = to_fixed(-1.0);
    x28_real = to_fixed(1.0); x29_real = to_fixed(-1.0);
    x30_real = to_fixed(1.0); x31_real = to_fixed(-1.0);
    #10;
    $display("Output:");
    display_all_outputs;
    $display("Expected: Y[16] = 32.0, others = 0.0");
    $display("");
    
    // Test 4: Cosine Wave
    $display("Test 4: Single Frequency Cosine Wave (freq=1)");
    $display("Input: cos(2*pi*n/32) for n=0 to 31");
    clear_inputs;
    // Correct cosine values for 32-point: cos(2*pi*n/32)
    x0_real = to_fixed(1.0);          x0_imag = to_fixed(0.0);
    x1_real = to_fixed(0.98078528);   x1_imag = to_fixed(0.0);
    x2_real = to_fixed(0.92387953);   x2_imag = to_fixed(0.0);
    x3_real = to_fixed(0.83146961);   x3_imag = to_fixed(0.0);
    x4_real = to_fixed(0.70710678);   x4_imag = to_fixed(0.0);
    x5_real = to_fixed(0.55557023);   x5_imag = to_fixed(0.0);
    x6_real = to_fixed(0.38268343);   x6_imag = to_fixed(0.0);
    x7_real = to_fixed(0.19509032);   x7_imag = to_fixed(0.0);
    x8_real = to_fixed(0.0);          x8_imag = to_fixed(0.0);
    x9_real = to_fixed(-0.19509032);  x9_imag = to_fixed(0.0);
    x10_real = to_fixed(-0.38268343); x10_imag = to_fixed(0.0);
    x11_real = to_fixed(-0.55557023); x11_imag = to_fixed(0.0);
    x12_real = to_fixed(-0.70710678); x12_imag = to_fixed(0.0);
    x13_real = to_fixed(-0.83146961); x13_imag = to_fixed(0.0);
    x14_real = to_fixed(-0.92387953); x14_imag = to_fixed(0.0);
    x15_real = to_fixed(-0.98078528); x15_imag = to_fixed(0.0);
    x16_real = to_fixed(-1.0);        x16_imag = to_fixed(0.0);
    x17_real = to_fixed(-0.98078528); x17_imag = to_fixed(0.0);
    x18_real = to_fixed(-0.92387953); x18_imag = to_fixed(0.0);
    x19_real = to_fixed(-0.83146961); x19_imag = to_fixed(0.0);
    x20_real = to_fixed(-0.70710678); x20_imag = to_fixed(0.0);
    x21_real = to_fixed(-0.55557023); x21_imag = to_fixed(0.0);
    x22_real = to_fixed(-0.38268343); x22_imag = to_fixed(0.0);
    x23_real = to_fixed(-0.19509032); x23_imag = to_fixed(0.0);
    x24_real = to_fixed(0.0);         x24_imag = to_fixed(0.0);
    x25_real = to_fixed(0.19509032);  x25_imag = to_fixed(0.0);
    x26_real = to_fixed(0.38268343);  x26_imag = to_fixed(0.0);
    x27_real = to_fixed(0.55557023);  x27_imag = to_fixed(0.0);
    x28_real = to_fixed(0.70710678);  x28_imag = to_fixed(0.0);
    x29_real = to_fixed(0.83146961);  x29_imag = to_fixed(0.0);
    x30_real = to_fixed(0.92387953);  x30_imag = to_fixed(0.0);
    x31_real = to_fixed(0.98078528);  x31_imag = to_fixed(0.0);
    #10;
    $display("Output:");
    display_all_outputs;
    $display("Expected: Y[1] and Y[31] should have magnitude ~16.0");
    $display("          Others should be close to 0");
    $display("");
    
    // Test 5: Complex Impulse
    $display("Test 5: Complex Input Signal");
    $display("Input: [1+1j, 0, 0, ..., 0]");
    clear_inputs;
    x0_real = to_fixed(1.0);
    x0_imag = to_fixed(1.0);
    #10;
    $display("Output:");
    display_all_outputs;
    $display("Expected: All outputs = 1.0 + 1.0j");
    $display("");
    
    // Test 6: Mixed Signal
    $display("Test 6: Mixed Signal");
    $display("Input: [2, 1, 0, -1, -2, -1, 0, 1, ...] (repeating 4 times)");
    clear_inputs;
    x0_real = to_fixed(2.0);   x0_imag = 17'sd0;
    x1_real = to_fixed(1.0);   x1_imag = 17'sd0;
    x2_real = to_fixed(0.0);   x2_imag = 17'sd0;
    x3_real = to_fixed(-1.0);  x3_imag = 17'sd0;
    x4_real = to_fixed(-2.0);  x4_imag = 17'sd0;
    x5_real = to_fixed(-1.0);  x5_imag = 17'sd0;
    x6_real = to_fixed(0.0);   x6_imag = 17'sd0;
    x7_real = to_fixed(1.0);   x7_imag = 17'sd0;
    x8_real = to_fixed(2.0);   x8_imag = 17'sd0;
    x9_real = to_fixed(1.0);   x9_imag = 17'sd0;
    x10_real = to_fixed(0.0);  x10_imag = 17'sd0;
    x11_real = to_fixed(-1.0); x11_imag = 17'sd0;
    x12_real = to_fixed(-2.0); x12_imag = 17'sd0;
    x13_real = to_fixed(-1.0); x13_imag = 17'sd0;
    x14_real = to_fixed(0.0);  x14_imag = 17'sd0;
    x15_real = to_fixed(1.0);  x15_imag = 17'sd0;
    x16_real = to_fixed(2.0);  x16_imag = 17'sd0;
    x17_real = to_fixed(1.0);  x17_imag = 17'sd0;
    x18_real = to_fixed(0.0);  x18_imag = 17'sd0;
    x19_real = to_fixed(-1.0); x19_imag = 17'sd0;
    x20_real = to_fixed(-2.0); x20_imag = 17'sd0;
    x21_real = to_fixed(-1.0); x21_imag = 17'sd0;
    x22_real = to_fixed(0.0);  x22_imag = 17'sd0;
    x23_real = to_fixed(1.0);  x23_imag = 17'sd0;
    x24_real = to_fixed(2.0);  x24_imag = 17'sd0;
    x25_real = to_fixed(1.0);  x25_imag = 17'sd0;
    x26_real = to_fixed(0.0);  x26_imag = 17'sd0;
    x27_real = to_fixed(-1.0); x27_imag = 17'sd0;
    x28_real = to_fixed(-2.0); x28_imag = 17'sd0;
    x29_real = to_fixed(-1.0); x29_imag = 17'sd0;
    x30_real = to_fixed(0.0);  x30_imag = 17'sd0;
    x31_real = to_fixed(1.0);  x31_imag = 17'sd0;
    #10;
    $display("Output:");
    display_all_outputs;
    $display("Expected: Y[4], Y[12], Y[20], Y[28] have large magnitude");
    $display("          (Pattern repeats every 8 samples)");
    $display("");
    
    $display("========================================");
    $display("Test Complete!");
    $display("========================================");
    $display("Compare results with MATLAB fft() function");
    $display("Note: Small errors may exist due to fixed-point precision");
    $display("");
    
    $finish;
end

endmodule
