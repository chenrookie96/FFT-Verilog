// Butterfly Unit Testbench
// Purpose: Verify the butterfly unit works correctly

`timescale 1ns / 1ps

module butterfly_tb;

// Test signals (Q4.12 format: 17 bits)
reg  signed [16:0] x_real;
reg  signed [16:0] x_imag;
reg  signed [16:0] y_real;
reg  signed [16:0] y_imag;
reg  signed [16:0] w_real;
reg  signed [16:0] w_imag;
wire signed [16:0] p_real;
wire signed [16:0] p_imag;
wire signed [16:0] q_real;
wire signed [16:0] q_imag;

// Instantiate the butterfly unit under test
butterfly uut (
    .x_real(x_real),
    .x_imag(x_imag),
    .y_real(y_real),
    .y_imag(y_imag),
    .w_real(w_real),
    .w_imag(w_imag),
    .p_real(p_real),
    .p_imag(p_imag),
    .q_real(q_real),
    .q_imag(q_imag)
);

// Fixed-point conversion: float to Q4.12 format
function signed [16:0] to_fixed;
    input real value;
    begin
        to_fixed = value * 4096.0;  // Multiply by 2^12
    end
endfunction

// Fixed-point conversion: Q4.12 format to float
function real to_float;
    input signed [16:0] value;
    begin
        to_float = $itor(value) / 4096.0;  // Divide by 2^12
    end
endfunction

// Test procedure
initial begin
    $display("========================================");
    $display("Butterfly Unit Test Start");
    $display("========================================");
    $display("Formula: P = X + Y*W, Q = X - Y*W");
    $display("");
    
    // Test case 1: W = 1 (no rotation)
    // X = 2+0j, Y = 1+0j, W = 1+0j
    // Y*W = 1+0j
    // P = 2+1 = 3+0j, Q = 2-1 = 1+0j
    $display("Test 1: W = 1 (no rotation)");
    x_real = to_fixed(2.0);
    x_imag = to_fixed(0.0);
    y_real = to_fixed(1.0);
    y_imag = to_fixed(0.0);
    w_real = to_fixed(1.0);
    w_imag = to_fixed(0.0);
    #10;
    $display("  Input X: %f + j*%f", to_float(x_real), to_float(x_imag));
    $display("  Input Y: %f + j*%f", to_float(y_real), to_float(y_imag));
    $display("  Twiddle W: %f + j*%f", to_float(w_real), to_float(w_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Output Q: %f + j*%f", to_float(q_real), to_float(q_imag));
    $display("  Expected P: 3.0 + j*0.0");
    $display("  Expected Q: 1.0 + j*0.0");
    $display("");
    
    // Test case 2: W = j (90 degree rotation)
    // X = 1+0j, Y = 1+0j, W = 0+1j
    // Y*W = 0+1j
    // P = 1+0j + 0+1j = 1+1j
    // Q = 1+0j - 0-1j = 1-1j
    $display("Test 2: W = j (90 degree rotation)");
    x_real = to_fixed(1.0);
    x_imag = to_fixed(0.0);
    y_real = to_fixed(1.0);
    y_imag = to_fixed(0.0);
    w_real = to_fixed(0.0);
    w_imag = to_fixed(1.0);
    #10;
    $display("  Input X: %f + j*%f", to_float(x_real), to_float(x_imag));
    $display("  Input Y: %f + j*%f", to_float(y_real), to_float(y_imag));
    $display("  Twiddle W: %f + j*%f", to_float(w_real), to_float(w_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Output Q: %f + j*%f", to_float(q_real), to_float(q_imag));
    $display("  Expected P: 1.0 + j*1.0");
    $display("  Expected Q: 1.0 + j*-1.0");
    $display("");
    
    // Test case 3: W = -1 (180 degree rotation)
    // X = 2+0j, Y = 1+0j, W = -1+0j
    // Y*W = -1+0j
    // P = 2-1 = 1+0j, Q = 2+1 = 3+0j
    $display("Test 3: W = -1 (180 degree rotation)");
    x_real = to_fixed(2.0);
    x_imag = to_fixed(0.0);
    y_real = to_fixed(1.0);
    y_imag = to_fixed(0.0);
    w_real = to_fixed(-1.0);
    w_imag = to_fixed(0.0);
    #10;
    $display("  Input X: %f + j*%f", to_float(x_real), to_float(x_imag));
    $display("  Input Y: %f + j*%f", to_float(y_real), to_float(y_imag));
    $display("  Twiddle W: %f + j*%f", to_float(w_real), to_float(w_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Output Q: %f + j*%f", to_float(q_real), to_float(q_imag));
    $display("  Expected P: 1.0 + j*0.0");
    $display("  Expected Q: 3.0 + j*0.0");
    $display("");
    
    // Test case 4: Complex inputs
    // X = 3+4j, Y = 1+2j, W = 1+0j
    // Y*W = 1+2j
    // P = 3+4j + 1+2j = 4+6j
    // Q = 3+4j - 1-2j = 2+2j
    $display("Test 4: Complex inputs with W=1");
    x_real = to_fixed(3.0);
    x_imag = to_fixed(4.0);
    y_real = to_fixed(1.0);
    y_imag = to_fixed(2.0);
    w_real = to_fixed(1.0);
    w_imag = to_fixed(0.0);
    #10;
    $display("  Input X: %f + j*%f", to_float(x_real), to_float(x_imag));
    $display("  Input Y: %f + j*%f", to_float(y_real), to_float(y_imag));
    $display("  Twiddle W: %f + j*%f", to_float(w_real), to_float(w_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Output Q: %f + j*%f", to_float(q_real), to_float(q_imag));
    $display("  Expected P: 4.0 + j*6.0");
    $display("  Expected Q: 2.0 + j*2.0");
    $display("");
    
    // Test case 5: W = -j (270 degree rotation)
    // X = 2+0j, Y = 1+0j, W = 0-1j
    // Y*W = 0-1j
    // P = 2+0j + 0-1j = 2-1j
    // Q = 2+0j - 0+1j = 2+1j
    $display("Test 5: W = -j (270 degree rotation)");
    x_real = to_fixed(2.0);
    x_imag = to_fixed(0.0);
    y_real = to_fixed(1.0);
    y_imag = to_fixed(0.0);
    w_real = to_fixed(0.0);
    w_imag = to_fixed(-1.0);
    #10;
    $display("  Input X: %f + j*%f", to_float(x_real), to_float(x_imag));
    $display("  Input Y: %f + j*%f", to_float(y_real), to_float(y_imag));
    $display("  Twiddle W: %f + j*%f", to_float(w_real), to_float(w_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Output Q: %f + j*%f", to_float(q_real), to_float(q_imag));
    $display("  Expected P: 2.0 + j*-1.0");
    $display("  Expected Q: 2.0 + j*1.0");
    $display("");
    
    // Test case 6: Fractional values
    // X = 0.5+0.5j, Y = 0.5+0.5j, W = 1+0j
    // Y*W = 0.5+0.5j
    // P = 0.5+0.5j + 0.5+0.5j = 1+1j
    // Q = 0.5+0.5j - 0.5-0.5j = 0+0j
    $display("Test 6: Fractional values");
    x_real = to_fixed(0.5);
    x_imag = to_fixed(0.5);
    y_real = to_fixed(0.5);
    y_imag = to_fixed(0.5);
    w_real = to_fixed(1.0);
    w_imag = to_fixed(0.0);
    #10;
    $display("  Input X: %f + j*%f", to_float(x_real), to_float(x_imag));
    $display("  Input Y: %f + j*%f", to_float(y_real), to_float(y_imag));
    $display("  Twiddle W: %f + j*%f", to_float(w_real), to_float(w_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Output Q: %f + j*%f", to_float(q_real), to_float(q_imag));
    $display("  Expected P: 1.0 + j*1.0");
    $display("  Expected Q: 0.0 + j*0.0");
    $display("");
    
    $display("========================================");
    $display("Test Complete!");
    $display("========================================");
    $display("Please check if output values match expected values");
    $display("Note: Small errors may exist due to fixed-point precision");
    $display("");
    
    $finish;
end

endmodule
