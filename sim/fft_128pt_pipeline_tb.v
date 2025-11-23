// 128-Point FFT Pipeline Testbench - Complete 6 Test Suite
// Outputs all 128 points for MATLAB verification
// Test cases identical to 32-point FFT

`timescale 1ns / 1ps

module fft_128pt_pipeline_tb;

// Clock and reset
reg clk;
reg rst_n;
reg valid_in;

// 128 complex inputs (17-bit)
reg signed [16:0] x_real [0:127];
reg signed [16:0] x_imag [0:127];

// 128 complex outputs (24-bit)
wire signed [23:0] y_real [0:127];
wire signed [23:0] y_imag [0:127];

wire valid_out;

// Instantiate FFT Pipeline
fft_128pt_pipeline uut (
    .clk(clk), .rst_n(rst_n), .valid_in(valid_in),
    // Inputs
    .x0_real(x_real[0]), .x0_imag(x_imag[0]), .x1_real(x_real[1]), .x1_imag(x_imag[1]),
    .x2_real(x_real[2]), .x2_imag(x_imag[2]), .x3_real(x_real[3]), .x3_imag(x_imag[3]),
    .x4_real(x_real[4]), .x4_imag(x_imag[4]), .x5_real(x_real[5]), .x5_imag(x_imag[5]),
    .x6_real(x_real[6]), .x6_imag(x_imag[6]), .x7_real(x_real[7]), .x7_imag(x_imag[7]),
    .x8_real(x_real[8]), .x8_imag(x_imag[8]), .x9_real(x_real[9]), .x9_imag(x_imag[9]),
    .x10_real(x_real[10]), .x10_imag(x_imag[10]), .x11_real(x_real[11]), .x11_imag(x_imag[11]),
    .x12_real(x_real[12]), .x12_imag(x_imag[12]), .x13_real(x_real[13]), .x13_imag(x_imag[13]),
    .x14_real(x_real[14]), .x14_imag(x_imag[14]), .x15_real(x_real[15]), .x15_imag(x_imag[15]),
    .x16_real(x_real[16]), .x16_imag(x_imag[16]), .x17_real(x_real[17]), .x17_imag(x_imag[17]),
    .x18_real(x_real[18]), .x18_imag(x_imag[18]), .x19_real(x_real[19]), .x19_imag(x_imag[19]),
    .x20_real(x_real[20]), .x20_imag(x_imag[20]), .x21_real(x_real[21]), .x21_imag(x_imag[21]),
    .x22_real(x_real[22]), .x22_imag(x_imag[22]), .x23_real(x_real[23]), .x23_imag(x_imag[23]),
    .x24_real(x_real[24]), .x24_imag(x_imag[24]), .x25_real(x_real[25]), .x25_imag(x_imag[25]),
    .x26_real(x_real[26]), .x26_imag(x_imag[26]), .x27_real(x_real[27]), .x27_imag(x_imag[27]),
    .x28_real(x_real[28]), .x28_imag(x_imag[28]), .x29_real(x_real[29]), .x29_imag(x_imag[29]),
    .x30_real(x_real[30]), .x30_imag(x_imag[30]), .x31_real(x_real[31]), .x31_imag(x_imag[31]),
    .x32_real(x_real[32]), .x32_imag(x_imag[32]), .x33_real(x_real[33]), .x33_imag(x_imag[33]),
    .x34_real(x_real[34]), .x34_imag(x_imag[34]), .x35_real(x_real[35]), .x35_imag(x_imag[35]),
    .x36_real(x_real[36]), .x36_imag(x_imag[36]), .x37_real(x_real[37]), .x37_imag(x_imag[37]),
    .x38_real(x_real[38]), .x38_imag(x_imag[38]), .x39_real(x_real[39]), .x39_imag(x_imag[39]),
    .x40_real(x_real[40]), .x40_imag(x_imag[40]), .x41_real(x_real[41]), .x41_imag(x_imag[41]),
    .x42_real(x_real[42]), .x42_imag(x_imag[42]), .x43_real(x_real[43]), .x43_imag(x_imag[43]),
    .x44_real(x_real[44]), .x44_imag(x_imag[44]), .x45_real(x_real[45]), .x45_imag(x_imag[45]),
    .x46_real(x_real[46]), .x46_imag(x_imag[46]), .x47_real(x_real[47]), .x47_imag(x_imag[47]),
    .x48_real(x_real[48]), .x48_imag(x_imag[48]), .x49_real(x_real[49]), .x49_imag(x_imag[49]),
    .x50_real(x_real[50]), .x50_imag(x_imag[50]), .x51_real(x_real[51]), .x51_imag(x_imag[51]),
    .x52_real(x_real[52]), .x52_imag(x_imag[52]), .x53_real(x_real[53]), .x53_imag(x_imag[53]),
    .x54_real(x_real[54]), .x54_imag(x_imag[54]), .x55_real(x_real[55]), .x55_imag(x_imag[55]),
    .x56_real(x_real[56]), .x56_imag(x_imag[56]), .x57_real(x_real[57]), .x57_imag(x_imag[57]),
    .x58_real(x_real[58]), .x58_imag(x_imag[58]), .x59_real(x_real[59]), .x59_imag(x_imag[59]),
    .x60_real(x_real[60]), .x60_imag(x_imag[60]), .x61_real(x_real[61]), .x61_imag(x_imag[61]),
    .x62_real(x_real[62]), .x62_imag(x_imag[62]), .x63_real(x_real[63]), .x63_imag(x_imag[63]),
    .x64_real(x_real[64]), .x64_imag(x_imag[64]), .x65_real(x_real[65]), .x65_imag(x_imag[65]),
    .x66_real(x_real[66]), .x66_imag(x_imag[66]), .x67_real(x_real[67]), .x67_imag(x_imag[67]),
    .x68_real(x_real[68]), .x68_imag(x_imag[68]), .x69_real(x_real[69]), .x69_imag(x_imag[69]),
    .x70_real(x_real[70]), .x70_imag(x_imag[70]), .x71_real(x_real[71]), .x71_imag(x_imag[71]),
    .x72_real(x_real[72]), .x72_imag(x_imag[72]), .x73_real(x_real[73]), .x73_imag(x_imag[73]),
    .x74_real(x_real[74]), .x74_imag(x_imag[74]), .x75_real(x_real[75]), .x75_imag(x_imag[75]),
    .x76_real(x_real[76]), .x76_imag(x_imag[76]), .x77_real(x_real[77]), .x77_imag(x_imag[77]),
    .x78_real(x_real[78]), .x78_imag(x_imag[78]), .x79_real(x_real[79]), .x79_imag(x_imag[79]),
    .x80_real(x_real[80]), .x80_imag(x_imag[80]), .x81_real(x_real[81]), .x81_imag(x_imag[81]),
    .x82_real(x_real[82]), .x82_imag(x_imag[82]), .x83_real(x_real[83]), .x83_imag(x_imag[83]),
    .x84_real(x_real[84]), .x84_imag(x_imag[84]), .x85_real(x_real[85]), .x85_imag(x_imag[85]),
    .x86_real(x_real[86]), .x86_imag(x_imag[86]), .x87_real(x_real[87]), .x87_imag(x_imag[87]),
    .x88_real(x_real[88]), .x88_imag(x_imag[88]), .x89_real(x_real[89]), .x89_imag(x_imag[89]),
    .x90_real(x_real[90]), .x90_imag(x_imag[90]), .x91_real(x_real[91]), .x91_imag(x_imag[91]),
    .x92_real(x_real[92]), .x92_imag(x_imag[92]), .x93_real(x_real[93]), .x93_imag(x_imag[93]),
    .x94_real(x_real[94]), .x94_imag(x_imag[94]), .x95_real(x_real[95]), .x95_imag(x_imag[95]),
    .x96_real(x_real[96]), .x96_imag(x_imag[96]), .x97_real(x_real[97]), .x97_imag(x_imag[97]),
    .x98_real(x_real[98]), .x98_imag(x_imag[98]), .x99_real(x_real[99]), .x99_imag(x_imag[99]),
    .x100_real(x_real[100]), .x100_imag(x_imag[100]), .x101_real(x_real[101]), .x101_imag(x_imag[101]),
    .x102_real(x_real[102]), .x102_imag(x_imag[102]), .x103_real(x_real[103]), .x103_imag(x_imag[103]),
    .x104_real(x_real[104]), .x104_imag(x_imag[104]), .x105_real(x_real[105]), .x105_imag(x_imag[105]),
    .x106_real(x_real[106]), .x106_imag(x_imag[106]), .x107_real(x_real[107]), .x107_imag(x_imag[107]),
    .x108_real(x_real[108]), .x108_imag(x_imag[108]), .x109_real(x_real[109]), .x109_imag(x_imag[109]),
    .x110_real(x_real[110]), .x110_imag(x_imag[110]), .x111_real(x_real[111]), .x111_imag(x_imag[111]),
    .x112_real(x_real[112]), .x112_imag(x_imag[112]), .x113_real(x_real[113]), .x113_imag(x_imag[113]),
    .x114_real(x_real[114]), .x114_imag(x_imag[114]), .x115_real(x_real[115]), .x115_imag(x_imag[115]),
    .x116_real(x_real[116]), .x116_imag(x_imag[116]), .x117_real(x_real[117]), .x117_imag(x_imag[117]),
    .x118_real(x_real[118]), .x118_imag(x_imag[118]), .x119_real(x_real[119]), .x119_imag(x_imag[119]),
    .x120_real(x_real[120]), .x120_imag(x_imag[120]), .x121_real(x_real[121]), .x121_imag(x_imag[121]),
    .x122_real(x_real[122]), .x122_imag(x_imag[122]), .x123_real(x_real[123]), .x123_imag(x_imag[123]),
    .x124_real(x_real[124]), .x124_imag(x_imag[124]), .x125_real(x_real[125]), .x125_imag(x_imag[125]),
    .x126_real(x_real[126]), .x126_imag(x_imag[126]), .x127_real(x_real[127]), .x127_imag(x_imag[127]),
    // Outputs
    .y0_real(y_real[0]), .y0_imag(y_imag[0]), .y1_real(y_real[1]), .y1_imag(y_imag[1]),
    .y2_real(y_real[2]), .y2_imag(y_imag[2]), .y3_real(y_real[3]), .y3_imag(y_imag[3]),
    .y4_real(y_real[4]), .y4_imag(y_imag[4]), .y5_real(y_real[5]), .y5_imag(y_imag[5]),
    .y6_real(y_real[6]), .y6_imag(y_imag[6]), .y7_real(y_real[7]), .y7_imag(y_imag[7]),
    .y8_real(y_real[8]), .y8_imag(y_imag[8]), .y9_real(y_real[9]), .y9_imag(y_imag[9]),
    .y10_real(y_real[10]), .y10_imag(y_imag[10]), .y11_real(y_real[11]), .y11_imag(y_imag[11]),
    .y12_real(y_real[12]), .y12_imag(y_imag[12]), .y13_real(y_real[13]), .y13_imag(y_imag[13]),
    .y14_real(y_real[14]), .y14_imag(y_imag[14]), .y15_real(y_real[15]), .y15_imag(y_imag[15]),
    .y16_real(y_real[16]), .y16_imag(y_imag[16]), .y17_real(y_real[17]), .y17_imag(y_imag[17]),
    .y18_real(y_real[18]), .y18_imag(y_imag[18]), .y19_real(y_real[19]), .y19_imag(y_imag[19]),
    .y20_real(y_real[20]), .y20_imag(y_imag[20]), .y21_real(y_real[21]), .y21_imag(y_imag[21]),
    .y22_real(y_real[22]), .y22_imag(y_imag[22]), .y23_real(y_real[23]), .y23_imag(y_imag[23]),
    .y24_real(y_real[24]), .y24_imag(y_imag[24]), .y25_real(y_real[25]), .y25_imag(y_imag[25]),
    .y26_real(y_real[26]), .y26_imag(y_imag[26]), .y27_real(y_real[27]), .y27_imag(y_imag[27]),
    .y28_real(y_real[28]), .y28_imag(y_imag[28]), .y29_real(y_real[29]), .y29_imag(y_imag[29]),
    .y30_real(y_real[30]), .y30_imag(y_imag[30]), .y31_real(y_real[31]), .y31_imag(y_imag[31]),
    .y32_real(y_real[32]), .y32_imag(y_imag[32]), .y33_real(y_real[33]), .y33_imag(y_imag[33]),
    .y34_real(y_real[34]), .y34_imag(y_imag[34]), .y35_real(y_real[35]), .y35_imag(y_imag[35]),
    .y36_real(y_real[36]), .y36_imag(y_imag[36]), .y37_real(y_real[37]), .y37_imag(y_imag[37]),
    .y38_real(y_real[38]), .y38_imag(y_imag[38]), .y39_real(y_real[39]), .y39_imag(y_imag[39]),
    .y40_real(y_real[40]), .y40_imag(y_imag[40]), .y41_real(y_real[41]), .y41_imag(y_imag[41]),
    .y42_real(y_real[42]), .y42_imag(y_imag[42]), .y43_real(y_real[43]), .y43_imag(y_imag[43]),
    .y44_real(y_real[44]), .y44_imag(y_imag[44]), .y45_real(y_real[45]), .y45_imag(y_imag[45]),
    .y46_real(y_real[46]), .y46_imag(y_imag[46]), .y47_real(y_real[47]), .y47_imag(y_imag[47]),
    .y48_real(y_real[48]), .y48_imag(y_imag[48]), .y49_real(y_real[49]), .y49_imag(y_imag[49]),
    .y50_real(y_real[50]), .y50_imag(y_imag[50]), .y51_real(y_real[51]), .y51_imag(y_imag[51]),
    .y52_real(y_real[52]), .y52_imag(y_imag[52]), .y53_real(y_real[53]), .y53_imag(y_imag[53]),
    .y54_real(y_real[54]), .y54_imag(y_imag[54]), .y55_real(y_real[55]), .y55_imag(y_imag[55]),
    .y56_real(y_real[56]), .y56_imag(y_imag[56]), .y57_real(y_real[57]), .y57_imag(y_imag[57]),
    .y58_real(y_real[58]), .y58_imag(y_imag[58]), .y59_real(y_real[59]), .y59_imag(y_imag[59]),
    .y60_real(y_real[60]), .y60_imag(y_imag[60]), .y61_real(y_real[61]), .y61_imag(y_imag[61]),
    .y62_real(y_real[62]), .y62_imag(y_imag[62]), .y63_real(y_real[63]), .y63_imag(y_imag[63]),
    .y64_real(y_real[64]), .y64_imag(y_imag[64]), .y65_real(y_real[65]), .y65_imag(y_imag[65]),
    .y66_real(y_real[66]), .y66_imag(y_imag[66]), .y67_real(y_real[67]), .y67_imag(y_imag[67]),
    .y68_real(y_real[68]), .y68_imag(y_imag[68]), .y69_real(y_real[69]), .y69_imag(y_imag[69]),
    .y70_real(y_real[70]), .y70_imag(y_imag[70]), .y71_real(y_real[71]), .y71_imag(y_imag[71]),
    .y72_real(y_real[72]), .y72_imag(y_imag[72]), .y73_real(y_real[73]), .y73_imag(y_imag[73]),
    .y74_real(y_real[74]), .y74_imag(y_imag[74]), .y75_real(y_real[75]), .y75_imag(y_imag[75]),
    .y76_real(y_real[76]), .y76_imag(y_imag[76]), .y77_real(y_real[77]), .y77_imag(y_imag[77]),
    .y78_real(y_real[78]), .y78_imag(y_imag[78]), .y79_real(y_real[79]), .y79_imag(y_imag[79]),
    .y80_real(y_real[80]), .y80_imag(y_imag[80]), .y81_real(y_real[81]), .y81_imag(y_imag[81]),
    .y82_real(y_real[82]), .y82_imag(y_imag[82]), .y83_real(y_real[83]), .y83_imag(y_imag[83]),
    .y84_real(y_real[84]), .y84_imag(y_imag[84]), .y85_real(y_real[85]), .y85_imag(y_imag[85]),
    .y86_real(y_real[86]), .y86_imag(y_imag[86]), .y87_real(y_real[87]), .y87_imag(y_imag[87]),
    .y88_real(y_real[88]), .y88_imag(y_imag[88]), .y89_real(y_real[89]), .y89_imag(y_imag[89]),
    .y90_real(y_real[90]), .y90_imag(y_imag[90]), .y91_real(y_real[91]), .y91_imag(y_imag[91]),
    .y92_real(y_real[92]), .y92_imag(y_imag[92]), .y93_real(y_real[93]), .y93_imag(y_imag[93]),
    .y94_real(y_real[94]), .y94_imag(y_imag[94]), .y95_real(y_real[95]), .y95_imag(y_imag[95]),
    .y96_real(y_real[96]), .y96_imag(y_imag[96]), .y97_real(y_real[97]), .y97_imag(y_imag[97]),
    .y98_real(y_real[98]), .y98_imag(y_imag[98]), .y99_real(y_real[99]), .y99_imag(y_imag[99]),
    .y100_real(y_real[100]), .y100_imag(y_imag[100]), .y101_real(y_real[101]), .y101_imag(y_imag[101]),
    .y102_real(y_real[102]), .y102_imag(y_imag[102]), .y103_real(y_real[103]), .y103_imag(y_imag[103]),
    .y104_real(y_real[104]), .y104_imag(y_imag[104]), .y105_real(y_real[105]), .y105_imag(y_imag[105]),
    .y106_real(y_real[106]), .y106_imag(y_imag[106]), .y107_real(y_real[107]), .y107_imag(y_imag[107]),
    .y108_real(y_real[108]), .y108_imag(y_imag[108]), .y109_real(y_real[109]), .y109_imag(y_imag[109]),
    .y110_real(y_real[110]), .y110_imag(y_imag[110]), .y111_real(y_real[111]), .y111_imag(y_imag[111]),
    .y112_real(y_real[112]), .y112_imag(y_imag[112]), .y113_real(y_real[113]), .y113_imag(y_imag[113]),
    .y114_real(y_real[114]), .y114_imag(y_imag[114]), .y115_real(y_real[115]), .y115_imag(y_imag[115]),
    .y116_real(y_real[116]), .y116_imag(y_imag[116]), .y117_real(y_real[117]), .y117_imag(y_imag[117]),
    .y118_real(y_real[118]), .y118_imag(y_imag[118]), .y119_real(y_real[119]), .y119_imag(y_imag[119]),
    .y120_real(y_real[120]), .y120_imag(y_imag[120]), .y121_real(y_real[121]), .y121_imag(y_imag[121]),
    .y122_real(y_real[122]), .y122_imag(y_imag[122]), .y123_real(y_real[123]), .y123_imag(y_imag[123]),
    .y124_real(y_real[124]), .y124_imag(y_imag[124]), .y125_real(y_real[125]), .y125_imag(y_imag[125]),
    .y126_real(y_real[126]), .y126_imag(y_imag[126]), .y127_real(y_real[127]), .y127_imag(y_imag[127]),
    .valid_out(valid_out)
);

// Clock generation (100MHz)
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Helper functions
function signed [16:0] to_fixed;
    input real value;
    begin
        to_fixed = value * 4096.0;
    end
endfunction

function real to_float;
    input signed [23:0] value;
    begin
        to_float = $itor(value) / 4096.0;
    end
endfunction

// Task to clear all inputs
task clear_inputs;
    integer i;
    begin
        for (i = 0; i < 128; i = i + 1) begin
            x_real[i] = 0;
            x_imag[i] = 0;
        end
    end
endtask

// Task to display all 128 outputs
task display_all_outputs;
    integer i;
    begin
        $display("Output:");
        for (i = 0; i < 128; i = i + 1) begin
            $display("Y[%3d] = %f + %fj", i, to_float(y_real[i]), to_float(y_imag[i]));
        end
    end
endtask


// Main test sequence
integer i;

initial begin
    // Initialize
    rst_n = 0;
    valid_in = 0;
    clear_inputs;
    
    // Reset
    #20;
    rst_n = 1;
    #10;
    
    // ========================================
    // Test 1: Impulse Signal (与32点FFT一致)
    // ========================================
    $display("\n========================================");
    $display("Test 1: Impulse Signal (Pipeline 128-point)");
    $display("Input: [1, 0, 0, ..., 0]");
    clear_inputs;
    x_real[0] = to_fixed(1.0);
    valid_in = 1;
    #10;
    valid_in = 0;
    
    // Wait for pipeline (7 cycles + margin)
    @(posedge valid_out);
    #1;
    display_all_outputs;
    $display("Expected: All outputs = 1.0 + 0.0j");
    
    #20;
    
    // ========================================
    // Test 2: DC Signal (与32点FFT一致)
    // ========================================
    $display("\n========================================");
    $display("Test 2: DC Signal (Pipeline 128-point)");
    $display("Input: [1, 1, 1, ..., 1]");
    clear_inputs;
    for (i = 0; i < 128; i = i + 1) begin
        x_real[i] = to_fixed(1.0);
    end
    valid_in = 1;
    #10;
    valid_in = 0;
    
    @(posedge valid_out);
    #1;
    display_all_outputs;
    $display("Expected: Y[0] = 128.0, others = 0.0");
    
    #20;
    
    // ========================================
    // Test 3: Alternating Signal (Nyquist) (与32点FFT一致)
    // ========================================
    $display("\n========================================");
    $display("Test 3: Alternating Signal (Nyquist) (Pipeline 128-point)");
    $display("Input: [1, -1, 1, -1, ..., 1, -1]");
    clear_inputs;
    for (i = 0; i < 128; i = i + 1) begin
        if (i % 2 == 0)
            x_real[i] = to_fixed(1.0);
        else
            x_real[i] = to_fixed(-1.0);
    end
    valid_in = 1;
    #10;
    valid_in = 0;
    
    @(posedge valid_out);
    #1;
    display_all_outputs;
    $display("Expected: Y[64] = 128.0, others = 0.0");
    
    #20;
    
    // ========================================
    // Test 4: Single Frequency Cosine Wave (freq=1) (与32点FFT一致)
    // ========================================
    $display("\n========================================");
    $display("Test 4: Single Frequency Cosine Wave (freq=1) (Pipeline 128-point)");
    $display("Input: cos(2*pi*n/128) for n=0 to 127");
    clear_inputs;
    for (i = 0; i < 128; i = i + 1) begin
        x_real[i] = to_fixed($cos(2.0 * 3.14159265359 * i / 128.0));
    end
    valid_in = 1;
    #10;
    valid_in = 0;
    
    @(posedge valid_out);
    #1;
    display_all_outputs;
    $display("Expected: Y[1] and Y[127] should have magnitude ~64.0");
    $display("Others should be close to 0");
    
    #20;
    
    // ========================================
    // Test 5: Complex Input Signal (与32点FFT一致)
    // ========================================
    $display("\n========================================");
    $display("Test 5: Complex Input Signal (Pipeline 128-point)");
    $display("Input: [1+1j, 0, 0, ..., 0]");
    clear_inputs;
    x_real[0] = to_fixed(1.0);
    x_imag[0] = to_fixed(1.0);
    valid_in = 1;
    #10;
    valid_in = 0;
    
    @(posedge valid_out);
    #1;
    display_all_outputs;
    $display("Expected: All outputs = 1.0 + 1.0j");
    
    #20;
    
    // ========================================
    // Test 6: Mixed Signal (与32点FFT一致，但重复16次)
    // ========================================
    $display("\n========================================");
    $display("Test 6: Mixed Signal (Pipeline 128-point)");
    $display("Input: [2, 1, 0, -1, -2, -1, 0, 1, ...] (repeating 16 times)");
    clear_inputs;
    for (i = 0; i < 128; i = i + 1) begin
        case (i % 8)
            0: x_real[i] = to_fixed(2.0);
            1: x_real[i] = to_fixed(1.0);
            2: x_real[i] = to_fixed(0.0);
            3: x_real[i] = to_fixed(-1.0);
            4: x_real[i] = to_fixed(-2.0);
            5: x_real[i] = to_fixed(-1.0);
            6: x_real[i] = to_fixed(0.0);
            7: x_real[i] = to_fixed(1.0);
        endcase
    end
    valid_in = 1;
    #10;
    valid_in = 0;
    
    @(posedge valid_out);
    #1;
    display_all_outputs;
    $display("Expected: Y[16], Y[48], Y[80], Y[112] have large magnitude");
    $display("(Pattern repeats every 8 samples, 128/8=16 periods)");
    
    #20;
    
    $display("\n========================================");
    $display("Pipeline 128-point FFT Test Complete!");
    $display("========================================");
    $finish;
end

endmodule
