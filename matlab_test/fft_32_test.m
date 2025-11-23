% 32-Point FFT Complete Verification Script
% Compare Verilog simulation results with MATLAB FFT
% Run this after Vivado simulation to verify results

clear; clc;

fprintf('========================================\n');
fprintf('32-Point FFT MATLAB Verification\n');
fprintf('========================================\n\n');

% Test 1: Impulse Signal
fprintf('Test 1: Impulse Signal\n');
fprintf('Input: [1, 0, 0, ..., 0]\n');
x1 = zeros(1, 32);
x1(1) = 1;
y1_matlab = fft(x1);
fprintf('Output:\n');
for i = 0:31
    fprintf('Y[%2d] = %f + %fj\n', i, real(y1_matlab(i+1)), imag(y1_matlab(i+1)));
end
fprintf('Expected: All outputs = 1.0 + 0.0j\n\n');

% Test 2: DC Signal
fprintf('Test 2: DC Signal\n');
fprintf('Input: [1, 1, 1, ..., 1]\n');
x2 = ones(1, 32);
y2_matlab = fft(x2);
fprintf('Output:\n');
for i = 0:31
    fprintf('Y[%2d] = %f + %fj\n', i, real(y2_matlab(i+1)), imag(y2_matlab(i+1)));
end
fprintf('Expected: Y[0] = 32.0, others = 0.0\n\n');

% Test 3: Nyquist Frequency
fprintf('Test 3: Alternating Signal (Nyquist)\n');
fprintf('Input: [1, -1, 1, -1, ..., 1, -1]\n');
x3 = repmat([1, -1], 1, 16);
y3_matlab = fft(x3);
fprintf('Output:\n');
for i = 0:31
    fprintf('Y[%2d] = %f + %fj\n', i, real(y3_matlab(i+1)), imag(y3_matlab(i+1)));
end
fprintf('Expected: Y[16] = 32.0, others = 0.0\n\n');

% Test 4: Cosine Wave
fprintf('Test 4: Single Frequency Cosine Wave (freq=1)\n');
fprintf('Input: cos(2*pi*n/32) for n=0 to 31\n');
n = 0:31;
x4 = cos(2*pi*n/32);
y4_matlab = fft(x4);
fprintf('Output:\n');
for i = 0:31
    fprintf('Y[%2d] = %f + %fj\n', i, real(y4_matlab(i+1)), imag(y4_matlab(i+1)));
end
fprintf('Expected: Y[1] and Y[31] should have magnitude ~16.0\n');
fprintf('          Others should be close to 0\n\n');

% Test 5: Complex Impulse
fprintf('Test 5: Complex Input Signal\n');
fprintf('Input: [1+1j, 0, 0, ..., 0]\n');
x5 = zeros(1, 32);
x5(1) = 1 + 1j;
y5_matlab = fft(x5);
fprintf('Output:\n');
for i = 0:31
    fprintf('Y[%2d] = %f + %fj\n', i, real(y5_matlab(i+1)), imag(y5_matlab(i+1)));
end
fprintf('Expected: All outputs = 1.0 + 1.0j\n\n');

% Test 6: Mixed Signal
fprintf('Test 6: Mixed Signal\n');
fprintf('Input: [2, 1, 0, -1, -2, -1, 0, 1, ...] (repeating 4 times)\n');
x6 = repmat([2, 1, 0, -1, -2, -1, 0, 1], 1, 4);
y6_matlab = fft(x6);
fprintf('Output:\n');
for i = 0:31
    fprintf('Y[%2d] = %f + %fj\n', i, real(y6_matlab(i+1)), imag(y6_matlab(i+1)));
end
fprintf('Expected: Y[4], Y[12], Y[20], Y[28] have large magnitude\n');
fprintf('          (Pattern repeats every 8 samples)\n\n');

fprintf('========================================\n');
fprintf('Verification Complete!\n');
fprintf('========================================\n');
fprintf('\nCompare these results with Vivado simulation output.\n');
fprintf('Note: Small differences may exist due to fixed-point quantization.\n');
fprintf('\nTo verify in MATLAB command window:\n');
fprintf('  fft([1,zeros(1,31)])\n');
fprintf('  fft(ones(1,32))\n');
fprintf('  fft(repmat([1,-1],1,16))\n');
fprintf('  fft(cos(2*pi*(0:31)/32))\n');
fprintf('  fft([1+1j,zeros(1,31)])\n');
fprintf('  fft(repmat([2,1,0,-1,-2,-1,0,1],1,4))\n');
