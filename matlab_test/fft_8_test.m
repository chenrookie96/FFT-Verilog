%matlab
%% 8点FFT测试验证脚本
% 用于验证Verilog FFT实现的正确性

clear; clc;

fprintf('========================================\n');
fprintf('8-Point FFT MATLAB Verification\n');
fprintf('========================================\n\n');

%% Test 1: Impulse Signal
fprintf('Test 1: Impulse Signal\n');
x1 = [1, 0, 0, 0, 0, 0, 0, 0];
y1 = fft(x1);
fprintf('Input:  [1, 0, 0, 0, 0, 0, 0, 0]\n');
fprintf('Output:\n');
for k = 0:7
    fprintf('  Y[%d] = %.6f %+.6fj\n', k, real(y1(k+1)), imag(y1(k+1)));
end
fprintf('Expected: All outputs = 1.0 + 0.0j\n\n');

%% Test 2: Constant Signal
fprintf('Test 2: Constant Signal\n');
x2 = ones(1, 8);
y2 = fft(x2);
fprintf('Input:  [1, 1, 1, 1, 1, 1, 1, 1]\n');
fprintf('Output:\n');
for k = 0:7
    fprintf('  Y[%d] = %.6f %+.6fj\n', k, real(y2(k+1)), imag(y2(k+1)));
end
fprintf('Expected: Y[0] = 8.0, others = 0.0\n\n');

%% Test 3: Alternating Signal
fprintf('Test 3: Alternating Signal\n');
x3 = [1, -1, 1, -1, 1, -1, 1, -1];
y3 = fft(x3);
fprintf('Input:  [1, -1, 1, -1, 1, -1, 1, -1]\n');
fprintf('Output:\n');
for k = 0:7
    fprintf('  Y[%d] = %.6f %+.6fj\n', k, real(y3(k+1)), imag(y3(k+1)));
end
fprintf('Expected: Y[4] = 8.0, others = 0.0\n\n');

%% Test 4: Cosine Wave (frequency = 1)
fprintf('Test 4: Single Frequency Cosine Wave\n');
x4 = [1, 0.707, 0, -0.707, -1, -0.707, 0, 0.707];
y4 = fft(x4);
fprintf('Input:  cos(2*pi*n/8) for n=0 to 7\n');
fprintf('Output:\n');
for k = 0:7
    fprintf('  Y[%d] = %.6f %+.6fj (mag=%.6f)\n', k, real(y4(k+1)), imag(y4(k+1)), abs(y4(k+1)));
end
fprintf('Expected: Y[1] and Y[7] magnitude ~4.0, others ~0\n\n');

%% Test 5: Complex Input
fprintf('Test 5: Complex Input Signal\n');
x5 = [1+1j, 0, 0, 0, 0, 0, 0, 0];
y5 = fft(x5);
fprintf('Input:  [1+1j, 0, 0, 0, 0, 0, 0, 0]\n');
fprintf('Output:\n');
for k = 0:7
    fprintf('  Y[%d] = %.6f %+.6fj\n', k, real(y5(k+1)), imag(y5(k+1)));
end
fprintf('Expected: All outputs = 1.0 + 1.0j\n\n');

%% Test 6: Mixed Signal
fprintf('Test 6: Mixed Signal\n');
x6 = [2, 1, 0, -1, -2, -1, 0, 1];
y6 = fft(x6);
fprintf('Input:  [2, 1, 0, -1, -2, -1, 0, 1]\n');
fprintf('Output:\n');
for k = 0:7
    fprintf('  Y[%d] = %.6f %+.6fj (mag=%.6f)\n', k, real(y6(k+1)), imag(y6(k+1)), abs(y6(k+1)));
end
fprintf('Expected: Y[1]=5.66+5.66j, Y[3]=-1.66+1.66j\n');
fprintf('          Y[5]=-1.66-1.66j, Y[7]=5.66-5.66j\n\n');

%% Summary
fprintf('========================================\n');
fprintf('Verification Complete!\n');
fprintf('========================================\n');
fprintf('Compare these results with your Verilog simulation output.\n');
fprintf('Small differences (<0.01) are acceptable due to fixed-point precision.\n\n');

%% Plot Test 6 for visualization
figure('Name', '8-Point FFT Test 6 Results');
subplot(2,1,1);
stem(0:7, abs(y6), 'LineWidth', 2);
title('Test 6: Magnitude Spectrum');
xlabel('Frequency Bin');
ylabel('Magnitude');
grid on;

subplot(2,1,2);
stem(0:7, angle(y6), 'LineWidth', 2);
title('Test 6: Phase Spectrum');
xlabel('Frequency Bin');
ylabel('Phase (radians)');
grid on;