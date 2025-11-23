`timescale 1ns / 1ps

module test6_debug;

// Test signals (Q4.12 format: 17 bits)
reg  signed [16:0] a_real;
reg  signed [16:0] a_imag;
reg  signed [16:0] b_real;
reg  signed [16:0] b_imag;
wire signed [16:0] p_real;
wire signed [16:0] p_imag;

// Instantiate the complex multiplier
complex_mult uut (
    .a_real(a_real),
    .a_imag(a_imag),
    .b_real(b_real),
    .b_imag(b_imag),
    .p_real(p_real),
    .p_imag(p_imag)
);

// Access internal signals for debugging
wire signed [33:0] ar_br = uut.ar_br;
wire signed [33:0] ai_bi = uut.ai_bi;
wire signed [33:0] ar_bi = uut.ar_bi;
wire signed [33:0] ai_br = uut.ai_br;

initial begin
    $display("========================================");
    $display("Debug Test 6: (3 + 4j) x (1 + 2j)");
    $display("========================================");
    
    // Test 6 inputs
    a_real = 16'd12288;  // 3.0 in Q3.12 (3 * 4096)
    a_imag = 16'd16384;  // 4.0 in Q3.12 (4 * 4096)
    b_real = 16'd4096;   // 1.0 in Q3.12 (1 * 4096)
    b_imag = 16'd8192;   // 2.0 in Q3.12 (2 * 4096)
    
    #10;
    
    $display("Inputs (decimal):");
    $display("  a_real = %d (should be 12288)", a_real);
    $display("  a_imag = %d (should be 16384)", a_imag);
    $display("  b_real = %d (should be 4096)", b_real);
    $display("  b_imag = %d (should be 8192)", b_imag);
    $display("");
    
    $display("Intermediate products (32-bit):");
    $display("  ar_br = %d (3*1*4096*4096 = 50331648)", ar_br);
    $display("  ai_bi = %d (4*2*4096*4096 = 134217728)", ai_bi);
    $display("  ar_bi = %d (3*2*4096*4096 = 100663296)", ar_bi);
    $display("  ai_br = %d (4*1*4096*4096 = 67108864)", ai_br);
    $display("");
    
    $display("Sums before shift:");
    $display("  ar_br - ai_bi = %d (should be -83886080)", ar_br - ai_bi);
    $display("  ar_bi + ai_br = %d (should be 167772160)", ar_bi + ai_br);
    $display("");
    
    $display("After shift (>>> 12):");
    $display("  (ar_br - ai_bi) >>> 12 = %d (should be -20480)", (ar_br - ai_bi) >>> 12);
    $display("  (ar_bi + ai_br) >>> 12 = %d (should be 40960)", (ar_bi + ai_br) >>> 12);
    $display("");
    
    $display("Outputs:");
    $display("  p_real = %d (%.6f, should be -20480 = -5.0)", p_real, $itor(p_real)/4096.0);
    $display("  p_imag = %d (%.6f, should be 40960 = 10.0)", p_imag, $itor(p_imag)/4096.0);
    $display("");
    
    if (p_real == -20480 && p_imag == 40960) begin
        $display("TEST PASSED!");
    end else begin
        $display("TEST FAILED!");
        $display("  Expected: p_real=-20480, p_imag=40960");
        $display("  Got:      p_real=%d, p_imag=%d", p_real, p_imag);
    end
    
    #10;
    $finish;
end

endmodule
