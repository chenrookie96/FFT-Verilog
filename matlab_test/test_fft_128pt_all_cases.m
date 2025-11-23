% 128-Point FFT Complete Verification Script
% Compare with MATLAB FFT results

clear; clc;

fprintf('========================================\n');
fprintf('128-Point FFT MATLAB Verification\n');
fprintf('========================================\n\n');

% Test 1: Impulse Signal
fprintf('Test 1: Impulse Signal\n');
fprintf('Input: [1, 0, 0, ..., 0]\n');
x1 = zeros(1, 128);
x1(1) = 1;
y1_matlab = fft(x1);
fprintf('Output:\n');
for i = 0:127
    fprintf('Y[%3d] = %f + %fj\n', i, real(y1_matlab(i+1)), imag(y1_matlab(i+1)));
end
fprintf('Expected: All outputs = 1.0 + 0.0j\n\n');

% Test 2: DC Signal
fprintf('Test 2: DC Signal\n');
fprintf('Input: [1, 1, 1, ..., 1]\n');
x2 = ones(1, 128);
y2_matlab = fft(x2);
fprintf('Output:\n');
for i = 0:127
    fprintf('Y[%3d] = %f + %fj\n', i, real(y2_matlab(i+1)), imag(y2_matlab(i+1)));
end
fprintf('Expected: Y[0] = 128.0, others = 0.0\n\n');

% Test 3: Alternating Signal (Nyquist)
fprintf('Test 3: Alternating Signal (Nyquist)\n');
fprintf('Input: [1, -1, 1, -1, ..., 1, -1]\n');
x3 = repmat([1, -1], 1, 64);
y3_matlab = fft(x3);
fprintf('Output:\n');
for i = 0:127
    fprintf('Y[%3d] = %f + %fj\n', i, real(y3_matlab(i+1)), imag(y3_matlab(i+1)));
end
fprintf('Expected: Y[64] = 128.0, others = 0.0\n\n');

% Test 4: Single Frequency Cosine Wave (freq=1)
fprintf('Test 4: Single Frequency Cosine Wave (freq=1)\n');
fprintf('Input: cos(2*pi*n/128) for n=0 to 127\n');
n = 0:127;
x4 = cos(2*pi*n/128);
y4_matlab = fft(x4);
fprintf('Output:\n');
for i = 0:127
    fprintf('Y[%3d] = %f + %fj\n', i, real(y4_matlab(i+1)), imag(y4_matlab(i+1)));
end
fprintf('Expected: Y[1] and Y[127] should have magnitude ~64.0\n');
fprintf('          Others should be close to 0\n\n');

% Test 5: Complex Input Signal
fprintf('Test 5: Complex Input Signal\n');
fprintf('Input: [1+1j, 0, 0, ..., 0]\n');
x5 = zeros(1, 128);
x5(1) = 1 + 1j;
y5_matlab = fft(x5);
fprintf('Output:\n');
for i = 0:127
    fprintf('Y[%3d] = %f + %fj\n', i, real(y5_matlab(i+1)), imag(y5_matlab(i+1)));
end
fprintf('Expected: All outputs = 1.0 + 1.0j\n\n');

% Test 6: Mixed Signal
fprintf('Test 6: Mixed Signal\n');
fprintf('Input: [2, 1, 0, -1, -2, -1, 0, 1, ...] (repeating 16 times)\n');
x6 = repmat([2, 1, 0, -1, -2, -1, 0, 1], 1, 16);
y6_matlab = fft(x6);
fprintf('Output:\n');
for i = 0:127
    fprintf('Y[%3d] = %f + %fj\n', i, real(y6_matlab(i+1)), imag(y6_matlab(i+1)));
end
fprintf('Expected: Y[16], Y[48], Y[80], Y[112] have large magnitude\n');
fprintf('          (Pattern repeats every 8 samples, 128/8=16 periods)\n\n');

fprintf('========================================\n');
fprintf('Verification Complete!\n');
fprintf('========================================\n');
