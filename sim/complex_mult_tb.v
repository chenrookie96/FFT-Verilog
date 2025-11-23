// Complex Multiplier Testbench
// Purpose: Verify the complex multiplier works correctly

`timescale 1ns / 1ps

module complex_mult_tb;

// Test signals (Q4.12 format: 17 bits)
reg  signed [16:0] a_real;
reg  signed [16:0] a_imag;
reg  signed [16:0] b_real;
reg  signed [16:0] b_imag;
wire signed [16:0] p_real;
wire signed [16:0] p_imag;

// Instantiate the complex multiplier under test
complex_mult uut (
    .a_real(a_real),
    .a_imag(a_imag),
    .b_real(b_real),
    .b_imag(b_imag),
    .p_real(p_real),
    .p_imag(p_imag)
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
    $display("Complex Multiplier Test Start");
    $display("========================================");
    $display("Format: (a_real + j*a_imag) x (b_real + j*b_imag) = (p_real + j*p_imag)");
    $display("");
    
    // Test case 1: (1 + 0j) x (1 + 0j) = (1 + 0j)
    // Purpose: Test simplest case, two real numbers
    $display("Test 1: (1 + 0j) x (1 + 0j)");
    a_real = to_fixed(1.0);
    a_imag = to_fixed(0.0);
    b_real = to_fixed(1.0);
    b_imag = to_fixed(0.0);
    #10;
    $display("  Input A: %f + j*%f", to_float(a_real), to_float(a_imag));
    $display("  Input B: %f + j*%f", to_float(b_real), to_float(b_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Expected: 1.0 + j*0.0");
    $display("");
    
    // Test case 2: (2 + 0j) x (3 + 0j) = (6 + 0j)
    // Purpose: Test real multiplication, verify fixed-point precision
    $display("Test 2: (2 + 0j) x (3 + 0j)");
    a_real = to_fixed(2.0);
    a_imag = to_fixed(0.0);
    b_real = to_fixed(3.0);
    b_imag = to_fixed(0.0);
    #10;
    $display("  Input A: %f + j*%f", to_float(a_real), to_float(a_imag));
    $display("  Input B: %f + j*%f", to_float(b_real), to_float(b_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Expected: 6.0 + j*0.0");
    $display("");
    
    // Test case 3: (0 + 1j) x (0 + 1j) = (-1 + 0j)
    // Purpose: Test pure imaginary multiplication, verify j^2 = -1
    $display("Test 3: (0 + 1j) x (0 + 1j)");
    a_real = to_fixed(0.0);
    a_imag = to_fixed(1.0);
    b_real = to_fixed(0.0);
    b_imag = to_fixed(1.0);
    #10;
    $display("  Input A: %f + j*%f", to_float(a_real), to_float(a_imag));
    $display("  Input B: %f + j*%f", to_float(b_real), to_float(b_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Expected: -1.0 + j*0.0 (because j^2=-1)");
    $display("");
    
    // Test case 4: (1 + 1j) x (1 + 0j) = (1 + 1j)
    // Purpose: Test complex times real number
    $display("Test 4: (1 + 1j) x (1 + 0j)");
    a_real = to_fixed(1.0);
    a_imag = to_fixed(1.0);
    b_real = to_fixed(1.0);
    b_imag = to_fixed(0.0);
    #10;
    $display("  Input A: %f + j*%f", to_float(a_real), to_float(a_imag));
    $display("  Input B: %f + j*%f", to_float(b_real), to_float(b_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Expected: 1.0 + j*1.0");
    $display("");
    
    // Test case 5: (1 + 1j) x (1 + 1j) = (0 + 2j)
    // Purpose: Test general complex multiplication
    // Calculation: (1+1j)x(1+1j) = 1x1 - 1x1 + j(1x1 + 1x1) = 0 + 2j
    $display("Test 5: (1 + 1j) x (1 + 1j)");
    a_real = to_fixed(1.0);
    a_imag = to_fixed(1.0);
    b_real = to_fixed(1.0);
    b_imag = to_fixed(1.0);
    #10;
    $display("  Input A: %f + j*%f", to_float(a_real), to_float(a_imag));
    $display("  Input B: %f + j*%f", to_float(b_real), to_float(b_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Expected: 0.0 + j*2.0");
    $display("");
    
    // Test case 6: (3 + 4j) x (1 + 2j) = (-5 + 10j)
    // Purpose: Test more complex multiplication
    // Calculation: (3+4j)x(1+2j) = 3x1 - 4x2 + j(3x2 + 4x1) = 3-8 + j(6+4) = -5 + 10j
    $display("Test 6: (3 + 4j) x (1 + 2j)");
    a_real = to_fixed(3.0);
    a_imag = to_fixed(4.0);
    b_real = to_fixed(1.0);
    b_imag = to_fixed(2.0);
    #10;
    $display("  Input A: %f + j*%f", to_float(a_real), to_float(a_imag));
    $display("  Input B: %f + j*%f", to_float(b_real), to_float(b_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Expected: -5.0 + j*10.0");
    $display("");
    
    // Test case 7: Test fractional numbers
    // (0.5 + 0.5j) x (0.5 + 0.5j) = (0 + 0.5j)
    $display("Test 7: (0.5 + 0.5j) x (0.5 + 0.5j)");
    a_real = to_fixed(0.5);
    a_imag = to_fixed(0.5);
    b_real = to_fixed(0.5);
    b_imag = to_fixed(0.5);
    #10;
    $display("  Input A: %f + j*%f", to_float(a_real), to_float(a_imag));
    $display("  Input B: %f + j*%f", to_float(b_real), to_float(b_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Expected: 0.0 + j*0.5");
    $display("");
    
    // Test case 8: Test negative numbers
    // (-1 + 0j) x (2 + 0j) = (-2 + 0j)
    $display("Test 8: (-1 + 0j) x (2 + 0j)");
    a_real = to_fixed(-1.0);
    a_imag = to_fixed(0.0);
    b_real = to_fixed(2.0);
    b_imag = to_fixed(0.0);
    #10;
    $display("  Input A: %f + j*%f", to_float(a_real), to_float(a_imag));
    $display("  Input B: %f + j*%f", to_float(b_real), to_float(b_imag));
    $display("  Output P: %f + j*%f", to_float(p_real), to_float(p_imag));
    $display("  Expected: -2.0 + j*0.0");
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
