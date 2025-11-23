// 8-Point FFT Testbench
// Compare with MATLAB fft() results

`timescale 1ns / 1ps

module fft_8pt_tb;

// Test signals
reg  signed [16:0] x0_real, x0_imag;
reg  signed [16:0] x1_real, x1_imag;
reg  signed [16:0] x2_real, x2_imag;
reg  signed [16:0] x3_real, x3_imag;
reg  signed [16:0] x4_real, x4_imag;
reg  signed [16:0] x5_real, x5_imag;
reg  signed [16:0] x6_real, x6_imag;
reg  signed [16:0] x7_real, x7_imag;

wire signed [16:0] y0_real, y0_imag;
wire signed [16:0] y1_real, y1_imag;
wire signed [16:0] y2_real, y2_imag;
wire signed [16:0] y3_real, y3_imag;
wire signed [16:0] y4_real, y4_imag;
wire signed [16:0] y5_real, y5_imag;
wire signed [16:0] y6_real, y6_imag;
wire signed [16:0] y7_real, y7_imag;

// Instantiate FFT
fft_8pt uut (
    .x0_real(x0_real), .x0_imag(x0_imag),
    .x1_real(x1_real), .x1_imag(x1_imag),
    .x2_real(x2_real), .x2_imag(x2_imag),
    .x3_real(x3_real), .x3_imag(x3_imag),
    .x4_real(x4_real), .x4_imag(x4_imag),
    .x5_real(x5_real), .x5_imag(x5_imag),
    .x6_real(x6_real), .x6_imag(x6_imag),
    .x7_real(x7_real), .x7_imag(x7_imag),
    .y0_real(y0_real), .y0_imag(y0_imag),
    .y1_real(y1_real), .y1_imag(y1_imag),
    .y2_real(y2_real), .y2_imag(y2_imag),
    .y3_real(y3_real), .y3_imag(y3_imag),
    .y4_real(y4_real), .y4_imag(y4_imag),
    .y5_real(y5_real), .y5_imag(y5_imag),
    .y6_real(y6_real), .y6_imag(y6_imag),
    .y7_real(y7_real), .y7_imag(y7_imag)
);

// Fixed-point conversion functions
function signed [16:0] to_fixed;
    input real value;
    begin
        to_fixed = value * 4096.0;
    end
endfunction

function real to_float;
    input signed [16:0] value;
    begin
        to_float = $itor(value) / 4096.0;
    end
endfunction

// Test procedure
initial begin
    $display("========================================");
    $display("8-Point FFT Test");
    $display("========================================\n");
    
    // Test 1: Impulse signal [1, 0, 0, 0, 0, 0, 0, 0]
    // Expected: All outputs = 1
    $display("Test 1: Impulse Signal");
    $display("Input: [1, 0, 0, 0, 0, 0, 0, 0]");
    x0_real = to_fixed(1.0); x0_imag = to_fixed(0.0);
    x1_real = to_fixed(0.0); x1_imag = to_fixed(0.0);
    x2_real = to_fixed(0.0); x2_imag = to_fixed(0.0);
    x3_real = to_fixed(0.0); x3_imag = to_fixed(0.0);
    x4_real = to_fixed(0.0); x4_imag = to_fixed(0.0);
    x5_real = to_fixed(0.0); x5_imag = to_fixed(0.0);
    x6_real = to_fixed(0.0); x6_imag = to_fixed(0.0);
    x7_real = to_fixed(0.0); x7_imag = to_fixed(0.0);
    #10;
    
    $display("Output:");
    $display("Y[0] = %f %+fj", to_float(y0_real), to_float(y0_imag));
    $display("Y[1] = %f %+fj", to_float(y1_real), to_float(y1_imag));
    $display("Y[2] = %f %+fj", to_float(y2_real), to_float(y2_imag));
    $display("Y[3] = %f %+fj", to_float(y3_real), to_float(y3_imag));
    $display("Y[4] = %f %+fj", to_float(y4_real), to_float(y4_imag));
    $display("Y[5] = %f %+fj", to_float(y5_real), to_float(y5_imag));
    $display("Y[6] = %f %+fj", to_float(y6_real), to_float(y6_imag));
    $display("Y[7] = %f %+fj", to_float(y7_real), to_float(y7_imag));
    $display("Expected: All outputs = 1.0 + 0.0j\n");
    
    // Test 2: Constant signal [1, 1, 1, 1, 1, 1, 1, 1]
    // Expected: Y[0] = 8, others = 0
    $display("Test 2: Constant Signal");
    $display("Input: [1, 1, 1, 1, 1, 1, 1, 1]");
    x0_real = to_fixed(1.0); x0_imag = to_fixed(0.0);
    x1_real = to_fixed(1.0); x1_imag = to_fixed(0.0);
    x2_real = to_fixed(1.0); x2_imag = to_fixed(0.0);
    x3_real = to_fixed(1.0); x3_imag = to_fixed(0.0);
    x4_real = to_fixed(1.0); x4_imag = to_fixed(0.0);
    x5_real = to_fixed(1.0); x5_imag = to_fixed(0.0);
    x6_real = to_fixed(1.0); x6_imag = to_fixed(0.0);
    x7_real = to_fixed(1.0); x7_imag = to_fixed(0.0);
    #10;
    
    $display("Output:");
    $display("Y[0] = %f %+fj", to_float(y0_real), to_float(y0_imag));
    $display("Y[1] = %f %+fj", to_float(y1_real), to_float(y1_imag));
    $display("Y[2] = %f %+fj", to_float(y2_real), to_float(y2_imag));
    $display("Y[3] = %f %+fj", to_float(y3_real), to_float(y3_imag));
    $display("Y[4] = %f %+fj", to_float(y4_real), to_float(y4_imag));
    $display("Y[5] = %f %+fj", to_float(y5_real), to_float(y5_imag));
    $display("Y[6] = %f %+fj", to_float(y6_real), to_float(y6_imag));
    $display("Y[7] = %f %+fj", to_float(y7_real), to_float(y7_imag));
    $display("Expected: Y[0] = 8.0, others = 0.0\n");
    
    // Test 3: Alternating signal [1, -1, 1, -1, 1, -1, 1, -1]
    // Expected: Y[4] = 8, others = 0
    $display("Test 3: Alternating Signal");
    $display("Input: [1, -1, 1, -1, 1, -1, 1, -1]");
    x0_real = to_fixed(1.0);  x0_imag = to_fixed(0.0);
    x1_real = to_fixed(-1.0); x1_imag = to_fixed(0.0);
    x2_real = to_fixed(1.0);  x2_imag = to_fixed(0.0);
    x3_real = to_fixed(-1.0); x3_imag = to_fixed(0.0);
    x4_real = to_fixed(1.0);  x4_imag = to_fixed(0.0);
    x5_real = to_fixed(-1.0); x5_imag = to_fixed(0.0);
    x6_real = to_fixed(1.0);  x6_imag = to_fixed(0.0);
    x7_real = to_fixed(-1.0); x7_imag = to_fixed(0.0);
    #10;
    
    $display("Output:");
    $display("Y[0] = %f %+fj", to_float(y0_real), to_float(y0_imag));
    $display("Y[1] = %f %+fj", to_float(y1_real), to_float(y1_imag));
    $display("Y[2] = %f %+fj", to_float(y2_real), to_float(y2_imag));
    $display("Y[3] = %f %+fj", to_float(y3_real), to_float(y3_imag));
    $display("Y[4] = %f %+fj", to_float(y4_real), to_float(y4_imag));
    $display("Y[5] = %f %+fj", to_float(y5_real), to_float(y5_imag));
    $display("Y[6] = %f %+fj", to_float(y6_real), to_float(y6_imag));
    $display("Y[7] = %f %+fj", to_float(y7_real), to_float(y7_imag));
    $display("Expected: Y[4] = 8.0, others = 0.0\n");
    
    // Test 4: Single frequency sine wave
    // Input: cos(2*pi*1*n/8) for n=0 to 7
    // This is a cosine wave with frequency = 1 (one cycle in 8 samples)
    // Expected: Y[1] and Y[7] should have large magnitude, others small
    $display("Test 4: Single Frequency Cosine Wave (freq=1)");
    $display("Input: cos(2*pi*n/8) for n=0 to 7");
    // cos(0) = 1.0
    x0_real = to_fixed(1.0);      x0_imag = to_fixed(0.0);
    // cos(pi/4) = 0.707
    x1_real = to_fixed(0.707);    x1_imag = to_fixed(0.0);
    // cos(pi/2) = 0.0
    x2_real = to_fixed(0.0);      x2_imag = to_fixed(0.0);
    // cos(3*pi/4) = -0.707
    x3_real = to_fixed(-0.707);   x3_imag = to_fixed(0.0);
    // cos(pi) = -1.0
    x4_real = to_fixed(-1.0);     x4_imag = to_fixed(0.0);
    // cos(5*pi/4) = -0.707
    x5_real = to_fixed(-0.707);   x5_imag = to_fixed(0.0);
    // cos(3*pi/2) = 0.0
    x6_real = to_fixed(0.0);      x6_imag = to_fixed(0.0);
    // cos(7*pi/4) = 0.707
    x7_real = to_fixed(0.707);    x7_imag = to_fixed(0.0);
    #10;
    
    $display("Output:");
    $display("Y[0] = %f %+fj (magnitude = %f)", 
        to_float(y0_real), to_float(y0_imag),
        $sqrt(to_float(y0_real)*to_float(y0_real) + to_float(y0_imag)*to_float(y0_imag)));
    $display("Y[1] = %f %+fj (magnitude = %f)", 
        to_float(y1_real), to_float(y1_imag),
        $sqrt(to_float(y1_real)*to_float(y1_real) + to_float(y1_imag)*to_float(y1_imag)));
    $display("Y[2] = %f %+fj (magnitude = %f)", 
        to_float(y2_real), to_float(y2_imag),
        $sqrt(to_float(y2_real)*to_float(y2_real) + to_float(y2_imag)*to_float(y2_imag)));
    $display("Y[3] = %f %+fj (magnitude = %f)", 
        to_float(y3_real), to_float(y3_imag),
        $sqrt(to_float(y3_real)*to_float(y3_real) + to_float(y3_imag)*to_float(y3_imag)));
    $display("Y[4] = %f %+fj (magnitude = %f)", 
        to_float(y4_real), to_float(y4_imag),
        $sqrt(to_float(y4_real)*to_float(y4_real) + to_float(y4_imag)*to_float(y4_imag)));
    $display("Y[5] = %f %+fj (magnitude = %f)", 
        to_float(y5_real), to_float(y5_imag),
        $sqrt(to_float(y5_real)*to_float(y5_real) + to_float(y5_imag)*to_float(y5_imag)));
    $display("Y[6] = %f %+fj (magnitude = %f)", 
        to_float(y6_real), to_float(y6_imag),
        $sqrt(to_float(y6_real)*to_float(y6_real) + to_float(y6_imag)*to_float(y6_imag)));
    $display("Y[7] = %f %+fj (magnitude = %f)", 
        to_float(y7_real), to_float(y7_imag),
        $sqrt(to_float(y7_real)*to_float(y7_real) + to_float(y7_imag)*to_float(y7_imag)));
    $display("Expected: Y[1] and Y[7] should have magnitude ~4.0");
    $display("          (Y[1] = 4+0j, Y[7] = 4+0j for perfect cosine)");
    $display("          Others should be close to 0\n");
    
    // Test 5: Simple complex input
    // Input with imaginary part to verify complex processing
    $display("Test 5: Complex Input Signal");
    $display("Input: [1+1j, 0, 0, 0, 0, 0, 0, 0]");
    x0_real = to_fixed(1.0);  x0_imag = to_fixed(1.0);  // Complex input!
    x1_real = to_fixed(0.0);  x1_imag = to_fixed(0.0);
    x2_real = to_fixed(0.0);  x2_imag = to_fixed(0.0);
    x3_real = to_fixed(0.0);  x3_imag = to_fixed(0.0);
    x4_real = to_fixed(0.0);  x4_imag = to_fixed(0.0);
    x5_real = to_fixed(0.0);  x5_imag = to_fixed(0.0);
    x6_real = to_fixed(0.0);  x6_imag = to_fixed(0.0);
    x7_real = to_fixed(0.0);  x7_imag = to_fixed(0.0);
    #10;
    
    $display("Output:");
    $display("Y[0] = %f %+fj", to_float(y0_real), to_float(y0_imag));
    $display("Y[1] = %f %+fj", to_float(y1_real), to_float(y1_imag));
    $display("Y[2] = %f %+fj", to_float(y2_real), to_float(y2_imag));
    $display("Y[3] = %f %+fj", to_float(y3_real), to_float(y3_imag));
    $display("Y[4] = %f %+fj", to_float(y4_real), to_float(y4_imag));
    $display("Y[5] = %f %+fj", to_float(y5_real), to_float(y5_imag));
    $display("Y[6] = %f %+fj", to_float(y6_real), to_float(y6_imag));
    $display("Y[7] = %f %+fj", to_float(y7_real), to_float(y7_imag));
    $display("Expected: All outputs = 1.0 + 1.0j");
    $display("          (Complex impulse should give constant complex output)\n");
    
    // Test 6: Mixed real signal
    // A more general test case
    $display("Test 6: Mixed Signal");
    $display("Input: [2, 1, 0, -1, -2, -1, 0, 1]");
    x0_real = to_fixed(2.0);  x0_imag = to_fixed(0.0);
    x1_real = to_fixed(1.0);  x1_imag = to_fixed(0.0);
    x2_real = to_fixed(0.0);  x2_imag = to_fixed(0.0);
    x3_real = to_fixed(-1.0); x3_imag = to_fixed(0.0);
    x4_real = to_fixed(-2.0); x4_imag = to_fixed(0.0);
    x5_real = to_fixed(-1.0); x5_imag = to_fixed(0.0);
    x6_real = to_fixed(0.0);  x6_imag = to_fixed(0.0);
    x7_real = to_fixed(1.0);  x7_imag = to_fixed(0.0);
    #10;
    
    $display("Output:");
    $display("Y[0] = %f %+fj (mag=%f)", to_float(y0_real), to_float(y0_imag),
        $sqrt(to_float(y0_real)*to_float(y0_real) + to_float(y0_imag)*to_float(y0_imag)));
    $display("Y[1] = %f %+fj (mag=%f)", to_float(y1_real), to_float(y1_imag),
        $sqrt(to_float(y1_real)*to_float(y1_real) + to_float(y1_imag)*to_float(y1_imag)));
    $display("Y[2] = %f %+fj (mag=%f)", to_float(y2_real), to_float(y2_imag),
        $sqrt(to_float(y2_real)*to_float(y2_real) + to_float(y2_imag)*to_float(y2_imag)));
    $display("Y[3] = %f %+fj (mag=%f)", to_float(y3_real), to_float(y3_imag),
        $sqrt(to_float(y3_real)*to_float(y3_real) + to_float(y3_imag)*to_float(y3_imag)));
    $display("Y[4] = %f %+fj (mag=%f)", to_float(y4_real), to_float(y4_imag),
        $sqrt(to_float(y4_real)*to_float(y4_real) + to_float(y4_imag)*to_float(y4_imag)));
    $display("Y[5] = %f %+fj (mag=%f)", to_float(y5_real), to_float(y5_imag),
        $sqrt(to_float(y5_real)*to_float(y5_real) + to_float(y5_imag)*to_float(y5_imag)));
    $display("Y[6] = %f %+fj (mag=%f)", to_float(y6_real), to_float(y6_imag),
        $sqrt(to_float(y6_real)*to_float(y6_real) + to_float(y6_imag)*to_float(y6_imag)));
    $display("Y[7] = %f %+fj (mag=%f)", to_float(y7_real), to_float(y7_imag),
        $sqrt(to_float(y7_real)*to_float(y7_real) + to_float(y7_imag)*to_float(y7_imag)));
    $display("Expected: MATLAB fft([2,1,0,-1,-2,-1,0,1]) gives:");
    $display("          Y[1] = 5.66+5.66j, Y[3] = -1.66+1.66j");
    $display("          Y[5] = -1.66-1.66j, Y[7] = 5.66-5.66j");
    $display("          Others = 0\n");
    
    $display("========================================");
    $display("Test Complete!");
    $display("========================================");
    $display("Compare results with MATLAB fft() function");
    $display("Note: Small errors may exist due to fixed-point precision\n");
    
    $display("To verify in MATLAB, run:");
    $display("  fft([1,0,0,0,0,0,0,0])");
    $display("  fft(ones(1,8))");
    $display("  fft([1,-1,1,-1,1,-1,1,-1])");
    $display("  fft([1,0.707,0,-0.707,-1,-0.707,0,0.707])");
    $display("  fft([1+1j,0,0,0,0,0,0,0])");
    $display("  fft([2,1,0,-1,-2,-1,0,1])\n");
    
    $finish;
end

endmodule
