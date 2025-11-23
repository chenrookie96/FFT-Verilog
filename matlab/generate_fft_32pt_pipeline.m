% Generate 32-point FFT with Pipeline Registers
% This script generates Verilog code for a pipelined FFT

clear; clc;

N = 32;
stages = log2(N);

fid = fopen('../rtl/fft_32pt_pipeline.v', 'a');

% ============================================================
% Bit Reversal (Input Reordering) - Stage 0
% ============================================================
fprintf(fid, '\n// ============================================================\n');
fprintf(fid, '// Bit Reversal (Input Reordering)\n');
fprintf(fid, '// ============================================================\n');

% Generate bit-reversed indices
br_indices = zeros(1, N);
for i = 0:N-1
    br_indices(i+1) = bin2dec(fliplr(dec2bin(i, stages)));
end

% Wire declarations for stage 0
for i = 0:N-1
    fprintf(fid, 'wire signed [16:0] s0_%d_real  = x%d_real;   ', i, br_indices(i+1));
    fprintf(fid, 'wire signed [16:0] s0_%d_imag  = x%d_imag;  ', i, br_indices(i+1));
    fprintf(fid, '// x%d -> br%d\n', br_indices(i+1), i);
end

% ============================================================
% Generate 5 Pipeline Stages
% ============================================================
for stage = 1:stages
    iwidth = 16 + stage;  % Input width for this stage
    owidth = iwidth + 1;   % Output width
    
    fprintf(fid, '\n// ============================================================\n');
    fprintf(fid, '// Stage %d: 16 butterflies, %d-bit input -> %d-bit output\n', stage, iwidth, owidth);
    fprintf(fid, '// ============================================================\n');
    
    % Wire declarations for butterfly outputs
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
    
    % Generate butterfly instances
    group_size = 2^stage;
    num_groups = N / group_size;
    bf_idx = 0;
    
    % Determine input source (register or wire)
    if stage == 1
        input_suffix = '';  % First stage reads from s0 wires
    else
        input_suffix = '_r';  % Other stages read from previous stage registers
    end
    
    for g = 0:num_groups-1
        for k = 0:group_size/2-1
            idx1 = g * group_size + k;
            idx2 = idx1 + group_size/2;
            w_idx = k * num_groups;
            
            fprintf(fid, 'butterfly #(.IWIDTH(%d)) bf_s%d_%d (', iwidth, stage, bf_idx);
            fprintf(fid, '.x_real(s%d_%d_real%s), .x_imag(s%d_%d_imag%s), ', stage-1, idx1, input_suffix, stage-1, idx1, input_suffix);
            fprintf(fid, '.y_real(s%d_%d_real%s), .y_imag(s%d_%d_imag%s), ', stage-1, idx2, input_suffix, stage-1, idx2, input_suffix);
            fprintf(fid, '.w_real(W32_%d_REAL), .w_imag(W32_%d_IMAG), ', w_idx, w_idx);
            fprintf(fid, '.p_real(s%d_%d_real), .p_imag(s%d_%d_imag), ', stage, idx1, stage, idx1);
            fprintf(fid, '.q_real(s%d_%d_real), .q_imag(s%d_%d_imag));\n', stage, idx2, stage, idx2);
            
            bf_idx = bf_idx + 1;
        end
    end
    
    % Pipeline registers after each stage
    fprintf(fid, '\n// Pipeline registers after Stage %d\n', stage);
    for i = 0:N-1
        fprintf(fid, 'reg signed [%d:0] s%d_%d_real_r, s%d_%d_imag_r;\n', owidth-1, stage, i, stage, i);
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

fprintf(fid, '\n// ============================================================\n');
fprintf(fid, '// Output Assignment\n');
fprintf(fid, '// ============================================================\n');
fprintf(fid, 'always @(posedge clk or negedge rst_n) begin\n');
fprintf(fid, '    if (!rst_n) begin\n');
for i = 0:N-1
    fprintf(fid, '        y%d_real <= 22''d0;  y%d_imag <= 22''d0;\n', i, i);
end
fprintf(fid, '    end else begin\n');
for i = 0:N-1
    fprintf(fid, '        y%d_real <= s5_%d_real_r;  y%d_imag <= s5_%d_imag_r;\n', i, i, i, i);
end
fprintf(fid, '    end\n');
fprintf(fid, 'end\n');

fprintf(fid, '\nendmodule\n');

fclose(fid);

fprintf('Pipeline FFT Verilog code generated successfully!\n');
fprintf('File: ../rtl/fft_32pt_pipeline.v\n');
