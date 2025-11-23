% Generate 128-point FFT with Pipeline Registers
% This script generates Verilog code for a pipelined 128-point FFT

clear; clc;

N = 128;  % 128-point FFT
stages = log2(N);  % 7 stages

fprintf('生成128点流水线FFT...\n');
fprintf('点数: %d\n', N);
fprintf('级数: %d\n', stages);
fprintf('蝶形单元总数: %d\n', N/2 * stages);

% 创建输出文件
fid = fopen('../rtl/fft_128pt_pipeline.v', 'w');

% ============================================================
% 模块头部
% ============================================================
fprintf(fid, '// 128-Point FFT Module with Pipeline (Radix-2 DIT)\n');
fprintf(fid, '// 7-stage pipeline design for improved timing\n');
fprintf(fid, '// Input: 17-bit, Output: 24-bit\n');
fprintf(fid, '// Latency: 7 clock cycles, Throughput: 1 FFT per cycle (after pipeline fills)\n\n');
fprintf(fid, '`timescale 1ns / 1ps\n\n');

fprintf(fid, 'module fft_128pt_pipeline(\n');
fprintf(fid, '    input clk,\n');
fprintf(fid, '    input rst_n,\n');
fprintf(fid, '    input valid_in,\n');
fprintf(fid, '    \n');

% 输入端口
fprintf(fid, '    // 128 complex inputs (17-bit)\n');
for i = 0:N-1
    fprintf(fid, '    input  signed [16:0] x%d_real,   input  signed [16:0] x%d_imag', i, i);
    if i < N-1
        fprintf(fid, ',\n');
    else
        fprintf(fid, ',\n    \n');
    end
end

% 输出端口
fprintf(fid, '    // 128 complex outputs (24-bit)\n');
for i = 0:N-1
    fprintf(fid, '    output reg signed [23:0] y%d_real,   output reg signed [23:0] y%d_imag', i, i);
    if i < N-1
        fprintf(fid, ',\n');
    else
        fprintf(fid, ',\n    \n');
    end
end

fprintf(fid, '    output reg valid_out\n');
fprintf(fid, ');\n\n');

% 包含旋转因子
fprintf(fid, '`include "twiddle_128pt.vh"\n\n');

% Valid信号流水线
fprintf(fid, '// Valid signal pipeline\n');
fprintf(fid, 'reg ');
for i = 1:stages
    fprintf(fid, 'valid_s%d', i);
    if i < stages
        fprintf(fid, ', ');
    end
end
fprintf(fid, ';\n\n');

fprintf(fid, 'always @(posedge clk or negedge rst_n) begin\n');
fprintf(fid, '    if (!rst_n) begin\n');
for i = 1:stages
    fprintf(fid, '        valid_s%d <= 1''b0;\n', i);
end
fprintf(fid, '        valid_out <= 1''b0;\n');
fprintf(fid, '    end else begin\n');
fprintf(fid, '        valid_s1 <= valid_in;\n');
for i = 2:stages
    fprintf(fid, '        valid_s%d <= valid_s%d;\n', i, i-1);
end
fprintf(fid, '        valid_out <= valid_s%d;\n', stages);
fprintf(fid, '    end\n');
fprintf(fid, 'end\n\n');

% 获取脚本所在目录的上级目录（项目根目录）
fprintf(fid, '// Get project root directory\n');
fprintf(fid, '// (This is handled by the include path)\n\n');

% ============================================================
% 位反序（Bit Reversal）
% ============================================================
fprintf(fid, '// ============================================================\n');
fprintf(fid, '// Bit Reversal (Input Reordering)\n');
fprintf(fid, '// ============================================================\n');

% 生成位反序索引
br_indices = zeros(1, N);
for i = 0:N-1
    br_indices(i+1) = bin2dec(fliplr(dec2bin(i, stages)));
end

% Wire声明
for i = 0:N-1
    fprintf(fid, 'wire signed [16:0] s0_%d_real  = x%d_real;   ', i, br_indices(i+1));
    fprintf(fid, 'wire signed [16:0] s0_%d_imag  = x%d_imag;  ', i, br_indices(i+1));
    fprintf(fid, '// x%d -> br%d\n', br_indices(i+1), i);
end

% ============================================================
% 生成7级流水线
% ============================================================
for stage = 1:stages
    iwidth = 16 + stage;  % 输入位宽
    owidth = iwidth + 1;   % 输出位宽
    
    fprintf(fid, '\n// ============================================================\n');
    fprintf(fid, '// Stage %d: %d butterflies, %d-bit input -> %d-bit output\n', ...
        stage, N/2, iwidth, owidth);
    fprintf(fid, '// ============================================================\n');
    
    % Wire声明
    fprintf(fid, 'wire signed [%d:0] ', owidth-1);
    for i = 0:N-1
        fprintf(fid, 's%d_%d_real,  s%d_%d_imag', stage, i, stage, i);
        if i < N-1
            fprintf(fid, ',  ');
            if mod(i+1, 4) == 0
                fprintf(fid, '\n                   ');
            end
        else
            fprintf(fid, ';\n');
        end
    end
    fprintf(fid, '\n');
    
    % 生成蝶形单元实例
    group_size = 2^stage;
    num_groups = N / group_size;
    bf_idx = 0;
    
    % 确定输入源（寄存器或wire）
    if stage == 1
        input_suffix = '';
    else
        input_suffix = '_r';
    end
    
    for g = 0:num_groups-1
        for k = 0:group_size/2-1
            idx1 = g * group_size + k;
            idx2 = idx1 + group_size/2;
            w_idx = k * num_groups;
            
            fprintf(fid, 'butterfly #(.IWIDTH(%d)) bf_s%d_%d (', iwidth, stage, bf_idx);
            fprintf(fid, '.x_real(s%d_%d_real%s), .x_imag(s%d_%d_imag%s), ', ...
                stage-1, idx1, input_suffix, stage-1, idx1, input_suffix);
            fprintf(fid, '.y_real(s%d_%d_real%s), .y_imag(s%d_%d_imag%s), ', ...
                stage-1, idx2, input_suffix, stage-1, idx2, input_suffix);
            fprintf(fid, '.w_real(W128_%d_REAL), .w_imag(W128_%d_IMAG), ', w_idx, w_idx);
            fprintf(fid, '.p_real(s%d_%d_real), .p_imag(s%d_%d_imag), ', stage, idx1, stage, idx1);
            fprintf(fid, '.q_real(s%d_%d_real), .q_imag(s%d_%d_imag));\n', stage, idx2, stage, idx2);
            
            bf_idx = bf_idx + 1;
        end
    end
    
    % 流水线寄存器
    fprintf(fid, '\n// Pipeline registers after Stage %d\n', stage);
    for i = 0:N-1
        fprintf(fid, 'reg signed [%d:0] s%d_%d_real_r, s%d_%d_imag_r;\n', ...
            owidth-1, stage, i, stage, i);
    end
    
    fprintf(fid, '\nalways @(posedge clk or negedge rst_n) begin\n');
    fprintf(fid, '    if (!rst_n) begin\n');
    for i = 0:N-1
        fprintf(fid, '        s%d_%d_real_r <= %d''d0;  s%d_%d_imag_r <= %d''d0;\n', ...
            stage, i, owidth, stage, i, owidth);
    end
    fprintf(fid, '    end else begin\n');
    for i = 0:N-1
        fprintf(fid, '        s%d_%d_real_r <= s%d_%d_real;  s%d_%d_imag_r <= s%d_%d_imag;\n', ...
            stage, i, stage, i, stage, i, stage, i);
    end
    fprintf(fid, '    end\n');
    fprintf(fid, 'end\n');
end

% ============================================================
% 输出赋值
% ============================================================
fprintf(fid, '\n// ============================================================\n');
fprintf(fid, '// Output Assignment\n');
fprintf(fid, '// ============================================================\n');
fprintf(fid, 'always @(posedge clk or negedge rst_n) begin\n');
fprintf(fid, '    if (!rst_n) begin\n');
for i = 0:N-1
    fprintf(fid, '        y%d_real <= 24''d0;  y%d_imag <= 24''d0;\n', i, i);
end
fprintf(fid, '    end else begin\n');
for i = 0:N-1
    fprintf(fid, '        y%d_real <= s%d_%d_real_r;  y%d_imag <= s%d_%d_imag_r;\n', ...
        i, stages, i, i, stages, i);
end
fprintf(fid, '    end\n');
fprintf(fid, 'end\n\n');

fprintf(fid, 'endmodule\n');

fclose(fid);

fprintf('\n========================================\n');
fprintf('128点流水线FFT Verilog代码生成成功！\n');
fprintf('========================================\n');
fprintf('文件: ../rtl/fft_128pt_pipeline.v\n');
fprintf('点数: %d\n', N);
fprintf('级数: %d\n', stages);
fprintf('输入位宽: 17-bit\n');
fprintf('输出位宽: 24-bit\n');
fprintf('蝶形单元总数: %d\n', N/2 * stages);
fprintf('========================================\n');
