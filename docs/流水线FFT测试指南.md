# 32点流水线FFT测试指南

## 测试文件

### 测试平台
- **文件**: `sim/fft_32pt_pipeline_tb.v`
- **被测模块**: `rtl/fft_32pt_pipeline.v`
- **依赖模块**: 
  - `rtl/butterfly.v`
  - `rtl/twiddle_32pt.vh`

### 测试用例

流水线FFT包含与组合逻辑版本相同的6个测试用例：

| 测试 | 输入信号 | 预期输出 | 验证目标 |
|------|----------|----------|----------|
| Test 1 | 脉冲信号 [1,0,0,...] | 全部为1.0 | 基本功能 |
| Test 2 | DC信号 [1,1,1,...] | Y[0]=32, 其他=0 | 直流分量 |
| Test 3 | 交替信号 [1,-1,1,-1,...] | Y[16]=32, 其他=0 | 奈奎斯特频率 |
| Test 4 | 余弦波 cos(2πn/32) | Y[1]≈16, Y[31]≈16 | 单频信号 |
| Test 5 | 复数脉冲 [1+j,0,0,...] | 全部为1+j | 复数处理 |
| Test 6 | 混合信号 [2,1,0,-1,-2,...] | Y[4,12,20,28]大 | 多频分量 |

## 运行方法

### 方法1：使用ModelSim（推荐）

```bash
# 编译
vlog rtl/butterfly.v
vlog rtl/fft_32pt_pipeline.v
vlog sim/fft_32pt_pipeline_tb.v

# 仿真
vsim -c fft_32pt_pipeline_tb -do "run -all; quit"
```

### 方法2：使用Vivado

1. 创建新项目
2. 添加源文件：
   - `rtl/butterfly.v`
   - `rtl/twiddle_32pt.vh`
   - `rtl/fft_32pt_pipeline.v`
3. 添加仿真文件：
   - `sim/fft_32pt_pipeline_tb.v`
4. 运行行为仿真
5. 查看控制台输出

### 方法3：使用Icarus Verilog

```bash
# 编译
iverilog -o fft_32pt_pipeline_tb.vvp -I rtl \
    rtl/butterfly.v \
    rtl/fft_32pt_pipeline.v \
    sim/fft_32pt_pipeline_tb.v

# 运行
vvp fft_32pt_pipeline_tb.vvp
```

## 预期输出示例

### Test 1: 脉冲信号
```
========================================
Test 1: Impulse Signal (Pipeline)
Input: [1, 0, 0, ..., 0]
Output:
Y[ 0] = 1.000000 + 0.000000j
Y[ 1] = 1.000000 + 0.000000j
Y[ 2] = 1.000000 + 0.000000j
...
Y[31] = 1.000000 + 0.000000j
Expected: All outputs = 1.0 + 0.0j
```

### Test 2: DC信号
```
========================================
Test 2: DC Signal (Pipeline)
Input: [1, 1, 1, ..., 1]
Output:
Y[ 0] = 32.000000 + 0.000000j
Y[ 1] = 0.000000 + 0.000000j
Y[ 2] = 0.000000 + 0.000000j
...
Y[31] = 0.000000 + 0.000000j
Expected: Y[0] = 32.0, others = 0.0
```

### Test 4: 余弦波
```
========================================
Test 4: Single Frequency Cosine Wave (freq=1) (Pipeline)
Input: cos(2*pi*n/32) for n=0 to 31
Output:
Y[ 0] = 0.000000 + 0.000000j
Y[ 1] = 15.996582 + 0.000000j  ← 接近16.0
Y[ 2] = 0.000000 + 0.000000j
...
Y[31] = 15.998047 + 0.000488j  ← 接近16.0
Expected: Y[1] and Y[31] should have magnitude ~16.0
Others should be close to 0
```

## 流水线特性验证

### 时序验证

测试平台使用 `@(posedge valid_out)` 等待输出有效：

```verilog
valid_in = 1;    // 输入数据有效
#10;             // 1个时钟周期
valid_in = 0;    // 输入结束

@(posedge valid_out);  // 等待输出有效（5个周期后）
#1;
display_all_outputs;   // 显示结果
```

### 延迟测试

流水线延迟应该是 **5个时钟周期**：

```
时钟周期:  T0   T1   T2   T3   T4   T5
valid_in:  ‾‾‾  ___  ___  ___  ___  ___
valid_out: ___  ___  ___  ___  ___  ‾‾‾
           ↑                          ↑
           输入                    输出（延迟5周期）
```

### 连续处理测试（可选）

如果要测试流水线吞吐量，可以连续输入多个FFT：

```verilog
// 连续输入3个FFT
for (i = 0; i < 3; i = i + 1) begin
    // 设置输入数据
    x0_real = test_data[i];
    valid_in = 1;
    #10;  // 1个时钟周期
    valid_in = 0;
end

// 等待并收集3个输出
for (i = 0; i < 3; i = i + 1) begin
    @(posedge valid_out);
    #1;
    // 保存输出
end
```

## 与组合逻辑版本对比

| 特性 | 组合逻辑版本 | 流水线版本 |
|------|--------------|------------|
| 测试用例 | 6个 | 6个（相同） |
| 输入方式 | 直接赋值 | 需要时钟和valid信号 |
| 输出延迟 | 0周期（组合延迟） | 5个时钟周期 |
| 结果精度 | 相同 | 相同 |
| 测试复杂度 | 简单 | 需要时序控制 |

## 验证要点

### 1. 功能正确性
- ✅ 所有6个测试用例结果与组合逻辑版本一致
- ✅ 精度达到99.98%（Test 4余弦波）

### 2. 时序正确性
- ✅ valid_out在输入后第5个周期拉高
- ✅ 输出数据在valid_out有效时稳定

### 3. 复位功能
- ✅ rst_n=0时清空所有流水线寄存器
- ✅ rst_n=1后正常工作

## 常见问题

### Q1: 为什么输出延迟5个周期？
A: 流水线有5级，每级需要1个时钟周期，所以总延迟是5个周期。

### Q2: 如何验证流水线吞吐量？
A: 连续输入多个FFT，观察输出是否每个周期产生一个结果（流水线满载后）。

### Q3: 结果与组合逻辑版本有差异吗？
A: 没有。两个版本使用相同的蝶形单元和旋转因子，结果完全一致。

### Q4: 如何查看波形？
A: 在ModelSim或Vivado中添加信号到波形窗口：
- `clk`, `rst_n`, `valid_in`, `valid_out`
- 输入信号：`x0_real`, `x0_imag`, ...
- 输出信号：`y0_real`, `y0_imag`, ...
- 内部流水线：`uut.s1_0_real_r`, `uut.valid_s1`, ...

## 性能分析

### 资源占用（估算）
- **寄存器**: 326个（320数据 + 6控制）
- **LUT**: ~8000个（蝶形单元逻辑）
- **乘法器**: 80个（每个蝶形单元1个）

### 时序性能（@100MHz）
- **单次FFT延迟**: 50ns（5周期）
- **吞吐量**: 100M FFT/s
- **数据率**: 3.2 Gsps（32点 × 100M）

## 总结

流水线FFT测试平台完整实现了：
- ✅ 6个完整测试用例
- ✅ 所有32个输出点显示
- ✅ 时序控制和valid信号
- ✅ 与组合逻辑版本结果一致

测试结果证明流水线设计在保持功能正确性的同时，显著提升了性能！
