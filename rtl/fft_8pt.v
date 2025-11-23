// ============================================================================
// 8点FFT模块 (基2时间抽取算法 Radix-2 DIT)
// ============================================================================
// 架构：全并行，纯组合逻辑（无时钟）
// 结构：3级流水，共12个蝶形单元
//
// FFT是什么？
// FFT (Fast Fourier Transform) 快速傅里叶变换
// 作用：将时域信号转换到频域，分析信号包含哪些频率成分
//
// 为什么是8点？
// 8点FFT可以处理8个时域采样点，输出8个频域点
// 8 = 2^3，所以需要3级蝶形运算（log2(8) = 3）
//
// 基2 DIT算法原理：
// 把8点FFT分解成：
//   第1级：4个2点FFT（每个处理2个点）
//   第2级：2个4点FFT（每个处理4个点）
//   第3级：1个8点FFT（处理全部8个点）
// ============================================================================

`timescale 1ns / 1ps

module fft_8pt(
    // === 8个复数输入（时域信号，自然顺序）===
    // 例如：x0, x1, x2, ..., x7 是按时间顺序采样的8个点
    input  signed [16:0] x0_real, input  signed [16:0] x0_imag,  // 第0个采样点
    input  signed [16:0] x1_real, input  signed [16:0] x1_imag,  // 第1个采样点
    input  signed [16:0] x2_real, input  signed [16:0] x2_imag,  // 第2个采样点
    input  signed [16:0] x3_real, input  signed [16:0] x3_imag,  // 第3个采样点
    input  signed [16:0] x4_real, input  signed [16:0] x4_imag,  // 第4个采样点
    input  signed [16:0] x5_real, input  signed [16:0] x5_imag,  // 第5个采样点
    input  signed [16:0] x6_real, input  signed [16:0] x6_imag,  // 第6个采样点
    input  signed [16:0] x7_real, input  signed [16:0] x7_imag,  // 第7个采样点
    
    // === 8个复数输出（频域信号）===
    // y0 = DC分量（直流，频率为0）
    // y1 = 第1个频率分量
    // y2 = 第2个频率分量
    // ...
    // y4 = Nyquist频率（最高频率）
    output signed [16:0] y0_real, output signed [16:0] y0_imag,  // DC分量
    output signed [16:0] y1_real, output signed [16:0] y1_imag,  // 频率1
    output signed [16:0] y2_real, output signed [16:0] y2_imag,  // 频率2
    output signed [16:0] y3_real, output signed [16:0] y3_imag,  // 频率3
    output signed [16:0] y4_real, output signed [16:0] y4_imag,  // Nyquist频率
    output signed [16:0] y5_real, output signed [16:0] y5_imag,  // 频率5（镜像）
    output signed [16:0] y6_real, output signed [16:0] y6_imag,  // 频率6（镜像）
    output signed [16:0] y7_real, output signed [16:0] y7_imag   // 频率7（镜像）
);

// ============================================================================
// 包含旋转因子定义
// ============================================================================
// 这个文件定义了W_8^0, W_8^1, ..., W_8^7
// W_8^k = e^(-j*2π*k/8) = cos(2π*k/8) - j*sin(2π*k/8)
`include "twiddle_8pt.vh"

// ============================================================================
// 位反序（Bit Reversal）
// ============================================================================
// 为什么需要位反序？
// FFT算法要求输入数据按"位反序"排列，这是基2 DIT算法的特点
//
// 什么是位反序？
// 把索引的二进制表示反转：
//   0 (000) -> 0 (000)  不变
//   1 (001) -> 4 (100)  二进制反转
//   2 (010) -> 2 (010)  不变（对称）
//   3 (011) -> 6 (110)  二进制反转
//   4 (100) -> 1 (001)  二进制反转
//   5 (101) -> 5 (101)  不变（对称）
//   6 (110) -> 3 (011)  二进制反转
//   7 (111) -> 7 (111)  不变
//
// 例子：输入顺序 [x0, x1, x2, x3, x4, x5, x6, x7]
//       重排后   [x0, x4, x2, x6, x1, x5, x3, x7]
//                 br0  br1  br2  br3  br4  br5  br6  br7

// 位反序后的信号（br = bit-reversed）
wire signed [16:0] br0_real, br0_imag;  // 对应输入x0（索引0->0）
wire signed [16:0] br1_real, br1_imag;  // 对应输入x4（索引1->4）
wire signed [16:0] br2_real, br2_imag;  // 对应输入x2（索引2->2）
wire signed [16:0] br3_real, br3_imag;  // 对应输入x6（索引3->6）
wire signed [16:0] br4_real, br4_imag;  // 对应输入x1（索引4->1）
wire signed [16:0] br5_real, br5_imag;  // 对应输入x5（索引5->5）
wire signed [16:0] br6_real, br6_imag;  // 对应输入x3（索引6->3）
wire signed [16:0] br7_real, br7_imag;  // 对应输入x7（索引7->7）

// 执行位反序重排（只是重新连线，没有计算）
assign br0_real = x0_real; assign br0_imag = x0_imag;  // 0(000)->0(000) x0保持在位置0
assign br1_real = x4_real; assign br1_imag = x4_imag;  // 1(001)->4(100) x4移到位置1
assign br2_real = x2_real; assign br2_imag = x2_imag;  // 2(010)->2(010) x2保持在位置2
assign br3_real = x6_real; assign br3_imag = x6_imag;  // 3(011)->6(110) x6移到位置3
assign br4_real = x1_real; assign br4_imag = x1_imag;  // 4(100)->1(001) x1移到位置4
assign br5_real = x5_real; assign br5_imag = x5_imag;  // 5(101)->5(101) x5保持在位置5
assign br6_real = x3_real; assign br6_imag = x3_imag;  // 6(110)->3(011) x3移到位置6
assign br7_real = x7_real; assign br7_imag = x7_imag;  // 7(111)->7(111) x7保持在位置7

// ============================================================================
// 中间级输出信号定义
// ============================================================================
// FFT有3级蝶形运算，每级之间需要中间信号传递数据
//
// 数据流：
//   输入(br) -> 第1级 -> s1信号 -> 第2级 -> s2信号 -> 第3级 -> 输出(y)

// 第1级的8个输出信号（s1 = stage 1）
wire signed [16:0] s1_0_real, s1_0_imag;  // 第1级输出的第0个数据
wire signed [16:0] s1_1_real, s1_1_imag;  // 第1级输出的第1个数据
wire signed [16:0] s1_2_real, s1_2_imag;  // 第1级输出的第2个数据
wire signed [16:0] s1_3_real, s1_3_imag;  // 第1级输出的第3个数据
wire signed [16:0] s1_4_real, s1_4_imag;  // 第1级输出的第4个数据
wire signed [16:0] s1_5_real, s1_5_imag;  // 第1级输出的第5个数据
wire signed [16:0] s1_6_real, s1_6_imag;  // 第1级输出的第6个数据
wire signed [16:0] s1_7_real, s1_7_imag;  // 第1级输出的第7个数据

// 第2级的8个输出信号（s2 = stage 2）
wire signed [16:0] s2_0_real, s2_0_imag;  // 第2级输出的第0个数据
wire signed [16:0] s2_1_real, s2_1_imag;  // 第2级输出的第1个数据
wire signed [16:0] s2_2_real, s2_2_imag;  // 第2级输出的第2个数据
wire signed [16:0] s2_3_real, s2_3_imag;  // 第2级输出的第3个数据
wire signed [16:0] s2_4_real, s2_4_imag;  // 第2级输出的第4个数据
wire signed [16:0] s2_5_real, s2_5_imag;  // 第2级输出的第5个数据
wire signed [16:0] s2_6_real, s2_6_imag;  // 第2级输出的第6个数据
wire signed [16:0] s2_7_real, s2_7_imag;  // 第2级输出的第7个数据

// ============================================================================
// 第1级：4个蝶形单元（处理相邻的点对）
// ============================================================================
// 第1级的特点：
// - 所有蝶形单元都使用 W_8^0 = 1（不旋转）
// - 每个蝶形处理间隔为1的两个点
// - 相当于4个独立的2点FFT
//
// 连接模式：
//   蝶形0: br0和br1 -> s1_0和s1_1
//   蝶形1: br2和br3 -> s1_2和s1_3
//   蝶形2: br4和br5 -> s1_4和s1_5
//   蝶形3: br6和br7 -> s1_6和s1_7
//
// 为什么W=1？
// 第1级只做简单的加减法，不需要相位旋转
// ============================================================================

// 第1级的第0个蝶形单元（bf = butterfly, s1 = stage 1）
butterfly bf_s1_0 (
    .x_real(br0_real), .x_imag(br0_imag),  // X输入：br0
    .y_real(br1_real), .y_imag(br1_imag),  // Y输入：br1
    .w_real(W8_0_REAL), .w_imag(W8_0_IMAG),  // 旋转因子：W_8^0 = 1+0j
    .p_real(s1_0_real), .p_imag(s1_0_imag),  // P输出：s1_0 = br0 + br1
    .q_real(s1_1_real), .q_imag(s1_1_imag)   // Q输出：s1_1 = br0 - br1
);

// 第1级的第1个蝶形单元
butterfly bf_s1_1 (
    .x_real(br2_real), .x_imag(br2_imag),  // X输入：br2
    .y_real(br3_real), .y_imag(br3_imag),  // Y输入：br3
    .w_real(W8_0_REAL), .w_imag(W8_0_IMAG),  // 旋转因子：W_8^0 = 1+0j
    .p_real(s1_2_real), .p_imag(s1_2_imag),  // P输出：s1_2 = br2 + br3
    .q_real(s1_3_real), .q_imag(s1_3_imag)   // Q输出：s1_3 = br2 - br3
);

// 第1级的第2个蝶形单元
butterfly bf_s1_2 (
    .x_real(br4_real), .x_imag(br4_imag),  // X输入：br4
    .y_real(br5_real), .y_imag(br5_imag),  // Y输入：br5
    .w_real(W8_0_REAL), .w_imag(W8_0_IMAG),  // 旋转因子：W_8^0 = 1+0j
    .p_real(s1_4_real), .p_imag(s1_4_imag),  // P输出：s1_4 = br4 + br5
    .q_real(s1_5_real), .q_imag(s1_5_imag)   // Q输出：s1_5 = br4 - br5
);

// 第1级的第3个蝶形单元
butterfly bf_s1_3 (
    .x_real(br6_real), .x_imag(br6_imag),  // X输入：br6
    .y_real(br7_real), .y_imag(br7_imag),  // Y输入：br7
    .w_real(W8_0_REAL), .w_imag(W8_0_IMAG),  // 旋转因子：W_8^0 = 1+0j
    .p_real(s1_6_real), .p_imag(s1_6_imag),  // P输出：s1_6 = br6 + br7
    .q_real(s1_7_real), .q_imag(s1_7_imag)   // Q输出：s1_7 = br6 - br7
);

// ============================================================================
// 第2级：4个蝶形单元（处理间隔为2的点对）
// ============================================================================
// 第2级的特点：
// - 使用两种旋转因子：W_8^0 = 1 和 W_8^2 = -j
// - 每个蝶形处理间隔为2的两个点
// - 相当于2个独立的4点FFT
//
// 连接模式：
//   蝶形0: s1_0和s1_2（用W^0） -> s2_0和s2_2
//   蝶形1: s1_1和s1_3（用W^2） -> s2_1和s2_3
//   蝶形2: s1_4和s1_6（用W^0） -> s2_4和s2_6
//   蝶形3: s1_5和s1_7（用W^2） -> s2_5和s2_7
//
// 旋转因子规律：
// 第s级使用 W_8^(k×2^(s-1))，其中k是蝶形在该级的索引
// 第2级：W_8^(k×2) = W_8^0, W_8^2, W_8^0, W_8^2
// ============================================================================

// 第2级的第0个蝶形单元
butterfly bf_s2_0 (
    .x_real(s1_0_real), .x_imag(s1_0_imag),  // X输入：s1_0
    .y_real(s1_2_real), .y_imag(s1_2_imag),  // Y输入：s1_2
    .w_real(W8_0_REAL), .w_imag(W8_0_IMAG),  // 旋转因子：W_8^0 = 1+0j
    .p_real(s2_0_real), .p_imag(s2_0_imag),  // P输出：s2_0 = s1_0 + s1_2
    .q_real(s2_2_real), .q_imag(s2_2_imag)   // Q输出：s2_2 = s1_0 - s1_2
);

// 第2级的第1个蝶形单元
butterfly bf_s2_1 (
    .x_real(s1_1_real), .x_imag(s1_1_imag),  // X输入：s1_1
    .y_real(s1_3_real), .y_imag(s1_3_imag),  // Y输入：s1_3
    .w_real(W8_2_REAL), .w_imag(W8_2_IMAG),  // 旋转因子：W_8^2 = 0-1j（旋转-90度）
    .p_real(s2_1_real), .p_imag(s2_1_imag),  // P输出：s2_1 = s1_1 + s1_3*W^2
    .q_real(s2_3_real), .q_imag(s2_3_imag)   // Q输出：s2_3 = s1_1 - s1_3*W^2
);

// 第2级的第2个蝶形单元
butterfly bf_s2_2 (
    .x_real(s1_4_real), .x_imag(s1_4_imag),  // X输入：s1_4
    .y_real(s1_6_real), .y_imag(s1_6_imag),  // Y输入：s1_6
    .w_real(W8_0_REAL), .w_imag(W8_0_IMAG),  // 旋转因子：W_8^0 = 1+0j
    .p_real(s2_4_real), .p_imag(s2_4_imag),  // P输出：s2_4 = s1_4 + s1_6
    .q_real(s2_6_real), .q_imag(s2_6_imag)   // Q输出：s2_6 = s1_4 - s1_6
);

// 第2级的第3个蝶形单元
butterfly bf_s2_3 (
    .x_real(s1_5_real), .x_imag(s1_5_imag),  // X输入：s1_5
    .y_real(s1_7_real), .y_imag(s1_7_imag),  // Y输入：s1_7
    .w_real(W8_2_REAL), .w_imag(W8_2_IMAG),  // 旋转因子：W_8^2 = 0-1j（旋转-90度）
    .p_real(s2_5_real), .p_imag(s2_5_imag),  // P输出：s2_5 = s1_5 + s1_7*W^2
    .q_real(s2_7_real), .q_imag(s2_7_imag)   // Q输出：s2_7 = s1_5 - s1_7*W^2
);

// ============================================================================
// 第3级：4个蝶形单元（最后一级，处理间隔为4的点对）
// ============================================================================
// 第3级的特点：
// - 使用4种不同的旋转因子：W_8^0, W_8^1, W_8^2, W_8^3
// - 每个蝶形处理间隔为4的两个点
// - 这是最后一级，输出直接连到y0-y7（频域结果）
//
// 连接模式：
//   蝶形0: s2_0和s2_4（用W^0） -> y0和y4
//   蝶形1: s2_1和s2_5（用W^1） -> y1和y5
//   蝶形2: s2_2和s2_6（用W^2） -> y2和y6
//   蝶形3: s2_3和s2_7（用W^3） -> y3和y7
//
// 旋转因子的含义：
// W^0 = 1（0度）
// W^1 = 0.707-0.707j（-45度）
// W^2 = -j（-90度）
// W^3 = -0.707-0.707j（-135度）
// ============================================================================

// 第3级的第0个蝶形单元
butterfly bf_s3_0 (
    .x_real(s2_0_real), .x_imag(s2_0_imag),  // X输入：s2_0
    .y_real(s2_4_real), .y_imag(s2_4_imag),  // Y输入：s2_4
    .w_real(W8_0_REAL), .w_imag(W8_0_IMAG),  // 旋转因子：W_8^0 = 1（0度）
    .p_real(y0_real), .p_imag(y0_imag),      // P输出：y0（DC分量）
    .q_real(y4_real), .q_imag(y4_imag)       // Q输出：y4（Nyquist频率）
);

// 第3级的第1个蝶形单元
butterfly bf_s3_1 (
    .x_real(s2_1_real), .x_imag(s2_1_imag),  // X输入：s2_1
    .y_real(s2_5_real), .y_imag(s2_5_imag),  // Y输入：s2_5
    .w_real(W8_1_REAL), .w_imag(W8_1_IMAG),  // 旋转因子：W_8^1 = 0.707-0.707j（-45度）
    .p_real(y1_real), .p_imag(y1_imag),      // P输出：y1（频率1）
    .q_real(y5_real), .q_imag(y5_imag)       // Q输出：y5（频率5，镜像）
);

// 第3级的第2个蝶形单元
butterfly bf_s3_2 (
    .x_real(s2_2_real), .x_imag(s2_2_imag),  // X输入：s2_2
    .y_real(s2_6_real), .y_imag(s2_6_imag),  // Y输入：s2_6
    .w_real(W8_2_REAL), .w_imag(W8_2_IMAG),  // 旋转因子：W_8^2 = -j（-90度）
    .p_real(y2_real), .p_imag(y2_imag),      // P输出：y2（频率2）
    .q_real(y6_real), .q_imag(y6_imag)       // Q输出：y6（频率6，镜像）
);

// 第3级的第3个蝶形单元
butterfly bf_s3_3 (
    .x_real(s2_3_real), .x_imag(s2_3_imag),  // X输入：s2_3
    .y_real(s2_7_real), .y_imag(s2_7_imag),  // Y输入：s2_7
    .w_real(W8_3_REAL), .w_imag(W8_3_IMAG),  // 旋转因子：W_8^3 = -0.707-0.707j（-135度）
    .p_real(y3_real), .p_imag(y3_imag),      // P输出：y3（频率3）
    .q_real(y7_real), .q_imag(y7_imag)       // Q输出：y7（频率7，镜像）
);

// ============================================================================
// FFT完成！
// ============================================================================
// 数据流总结：
//   输入x0-x7 -> 位反序 -> 第1级（4个蝶形）-> 第2级（4个蝶形）-> 第3级（4个蝶形）-> 输出y0-y7
//
// 输出y0-y7的含义：
//   y0: DC分量（直流，平均值）
//   y1-y3: 正频率分量
//   y4: Nyquist频率（最高频率）
//   y5-y7: 负频率分量（y1-y3的共轭镜像）
//
// 计算复杂度：
//   传统DFT: 8×8 = 64次复数乘法
//   FFT: 12个蝶形 × 1次复数乘法 = 12次复数乘法
//   加速比: 64/12 ≈ 5.3倍！
// ============================================================================

endmodule
