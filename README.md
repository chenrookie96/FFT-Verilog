# FFT-Verilog

基于Verilog的FFT硬件实现 - 32点和128点全并行流水线架构

## 项目简介

本项目实现了基于Verilog的快速傅里叶变换（FFT）硬件加速器，包括32点和128点两种规模。采用全并行流水线架构，实现高吞吐率的FFT运算。项目包含完整的RTL设计、功能仿真、MATLAB验证和综合分析。

### 主要特性

- ✅ **32点FFT**: 5级流水线，80个蝶形单元
- ✅ **128点FFT**: 7级流水线，448个蝶形单元
- ✅ **全并行架构**: 最高吞吐率，每周期可启动一次FFT
- ✅ **定点数设计**: 输入17位(Q1.15)，输出24位(Q12.12)
- ✅ **模块化设计**: 蝶形单元可复用，易于扩展
- ✅ **完整验证**: 6个测试用例，与MATLAB对比误差<1%
- ✅ **自动化工具**: MATLAB脚本自动生成Verilog代码

## 项目结构

```
FFT-Verilog/
├── rtl/                          # RTL设计文件
│   ├── butterfly.v               # ✅ 蝶形单元模块（核心）
│   ├── fft_32pt_pipeline.v       # ✅ 32点FFT顶层模块（核心）
│   ├── fft_128pt_pipeline.v      # ✅ 128点FFT顶层模块（核心）
│   ├── twiddle_32pt.vh           # ✅ 32点旋转因子头文件（核心）
│   ├── twiddle_128pt.vh          # ✅ 128点旋转因子头文件（核心）
│   ├── bit_reversal.v            # ⚠️ 位反转模块（早期版本，未使用）
│   ├── complex_mult.v            # ⚠️ 复数乘法模块（早期版本，已集成到butterfly）
│   ├── fft_8pt.v                 # ⚠️ 8点FFT（测试用，可删除）
│   ├── fft_32pt.v                # ⚠️ 32点FFT非流水线版本（早期版本，可删除）
│   └── twiddle_8pt.vh            # ⚠️ 8点旋转因子（测试用，可删除）
│
├── sim/                          # 仿真测试文件
│   ├── fft_32pt_pipeline_tb.v    # ✅ 32点流水线测试平台（核心）
│   ├── fft_128pt_pipeline_tb.v   # ✅ 128点流水线测试平台（核心）
│   ├── butterfly_tb.v            # ⚠️ 蝶形单元测试（开发调试用）
│   ├── complex_mult_tb.v         # ⚠️ 复数乘法测试（开发调试用）
│   ├── fft_8pt_tb.v              # ⚠️ 8点FFT测试（早期测试）
│   └── fft_32pt_tb.v             # ⚠️ 32点非流水线测试（早期版本）
│
├── matlab/                       # MATLAB代码生成工具
│   ├── generate_fft_32pt_pipeline.m    # ✅ 生成32点FFT流水线代码
│   ├── generate_fft_128pt_pipeline.m   # ✅ 生成128点FFT流水线代码
│   ├── generate_twiddle_32pt.m         # ✅ 生成32点旋转因子
│   └── generate_twiddle_128pt.m        # ✅ 生成128点旋转因子
│
├── matlab_test/                  # MATLAB验证脚本
│   ├── fft_32_test.m             # ✅ 32点FFT完整验证（6个测试用例）
│   └── test_fft_128pt_all_cases.m      # ✅ 128点FFT完整验证（6个测试用例）
│
├── scripts/                      # Vivado综合脚本
│   ├── synth_fft_pipeline.tcl    # ✅ 32点FFT综合TCL脚本
│   ├── synth_fft_128pt.tcl       # ✅ 128点FFT综合TCL脚本
│   ├── run_synthesis.bat         # ✅ 32点综合Windows批处理
│   └── run_synthesis_128pt.bat   # ✅ 128点综合Windows批处理
│
├── docs/                         # 项目文档
│   ├── 资源占用分析.md                    # 32点FFT综合分析
│   ├── 128点FFT实现说明.md                # 128点架构和实现
│   ├── 128点FFT资源占用分析.md            # 128点综合结果
│   ├── 128点FFT旋转因子分析.md            # 旋转因子详细分析
│   ├── 128点FFT旋转因子速查表.md          # 旋转因子快速查询
│   ├── 128点FFT测试说明.md                # 测试用例说明
│   ├── Vivado综合运行教程.md              # 综合步骤教程
│   ├── 验证完成情况.md                    # 验证结果总结
│   ├── 项目完成总结.md                    # 项目整体总结
│   └── 课程汇报演讲稿.md                  # 论文式演讲稿
│
├── README.md                     # ✅ 项目说明文档
├── LICENSE                       # ✅ MIT开源许可证
└── .gitignore                    # ✅ Git忽略配置
```

**图例说明**：
- ✅ 核心文件，必须保留
- ⚠️ 开发过程文件，可选删除

## 快速开始

### 环境要求

- **Vivado** 2020.1或更高版本（用于仿真和综合）
- **MATLAB** R2016a 或更高版本（用于验证和代码生成）
- **目标FPGA**: Xilinx Artix-7 或更高系列

### 仿真运行

#### 方法1: Vivado GUI

1. 打开Vivado，创建新项目
2. 添加RTL文件：`rtl/butterfly.v`, `rtl/fft_32pt_pipeline.v`, `rtl/twiddle_32pt.vh`
3. 添加仿真文件：`sim/fft_32pt_pipeline_tb.v`
4. 运行仿真：Flow Navigator → Run Simulation → Run Behavioral Simulation

#### 方法2: 命令行

```bash
cd 项目目录
vivado -mode batch -source scripts/synth_fft_pipeline.tcl
```

### MATLAB验证

```matlab
% 在MATLAB中运行
cd matlab_test
fft_32_test              % 32点FFT验证
test_fft_128pt_all_cases % 128点FFT验证
```

### 综合分析

```bash
# Windows
scripts\run_synthesis.bat          # 32点FFT综合
scripts\run_synthesis_128pt.bat    # 128点FFT综合

# 查看报告
reports/utilization_impl.txt       # 32点资源占用
reports_128pt/utilization_impl.txt # 128点资源占用
```

## 设计说明

### 架构设计

采用**Radix-2 DIT（时域抽取）算法**，全并行流水线架构：

**32点FFT**:
- 5级流水线
- 每级16个蝶形单元
- 总计80个蝶形单元
- 延迟：5个时钟周期
- 吞吐率：每周期1个FFT

**128点FFT**:
- 7级流水线
- 每级64个蝶形单元
- 总计448个蝶形单元
- 延迟：7个时钟周期
- 吞吐率：每周期1个FFT

### 定点数格式

| 参数 | 位宽 | 格式 | 说明 |
|------|------|------|------|
| 输入数据 | 17位 | Q1.15 | 1位符号位，1位整数位，15位小数位 |
| 旋转因子 | 17位 | Q4.12 | 1位符号位，4位整数位，12位小数位 |
| 输出数据 | 24位 | Q12.12 | 1位符号位，12位整数位，12位小数位 |

### 蝶形单元

每个蝶形单元实现基本的FFT运算：
```
输入: A, B, W (旋转因子)
输出: A' = A + W·B
      B' = A - W·B
```

复数乘法需要4个实数乘法器和2个加减法器。

## 测试用例

项目包含6个完整的测试用例：

1. **冲激信号**: [1, 0, 0, ..., 0] - 验证基本数据通路
2. **直流信号**: [1, 1, 1, ..., 1] - 验证零频响应
3. **奈奎斯特频率**: [1, -1, 1, -1, ...] - 验证最高频率
4. **单频余弦**: cos(2πn/N) - 验证频率分辨率
5. **复数输入**: [1+j, 0, 0, ..., 0] - 验证复数处理
6. **混合信号**: 多频率组合 - 综合验证

所有测试用例与MATLAB参考结果对比，相对误差 < 1%。

## 综合结果

### 32点FFT (Artix-7 100T)

| 资源类型 | 使用量 | 器件容量 | 占用率 |
|---------|--------|---------|--------|
| Slice LUTs | 14,100 | 63,400 | 22.2% |
| Slice Registers | 7,814 | 126,800 | 6.2% |
| DSP48E1 | 67 | 240 | 27.9% |

- ✅ 资源占用合理，可在小型FPGA上实现
- ✅ 估计最大频率：100-150 MHz

### 128点FFT (需要更大器件)

| 资源类型 | 使用量 | Artix-7 100T | Artix-7 200T |
|---------|--------|-------------|-------------|
| Slice LUTs | 154,327 | 243% ❌ | 115% ✅ |
| Slice Registers | 43,784 | 35% ✅ | 16% ✅ |
| DSP48E1 | 86 | 36% ✅ | 12% ✅ |

- ⚠️ 需要Artix-7 200T或Kintex-7系列
- ✅ 全并行架构，性能优先
- 💡 可通过时分复用减少资源占用

## 性能指标

| 指标 | 32点FFT | 128点FFT |
|------|---------|----------|
| 流水线级数 | 5 | 7 |
| 蝶形单元数 | 80 | 448 |
| 延迟 | 5周期 | 7周期 |
| 吞吐率 | 1 FFT/周期 | 1 FFT/周期 |
| 工作频率 | ~100 MHz | ~100 MHz |
| FFT速率 | 100M FFT/s | 100M FFT/s |
| 精度误差 | <1% | <1% |

## 代码生成工具

项目提供MATLAB自动代码生成工具，可自动生成完整的Verilog代码：

### 生成FFT模块

```matlab
% 生成32点FFT流水线Verilog代码
generate_fft_32pt_pipeline
% 输出: rtl/fft_32pt_pipeline.v

% 生成128点FFT流水线Verilog代码
generate_fft_128pt_pipeline
% 输出: rtl/fft_128pt_pipeline.v
```

### 生成旋转因子

```matlab
% 生成32点旋转因子头文件
generate_twiddle_32pt
% 输出: rtl/twiddle_32pt.vh

% 生成128点旋转因子头文件
generate_twiddle_128pt
% 输出: rtl/twiddle_128pt.vh
```

### 自动生成内容

- ✅ 完整的Verilog模块代码（module声明、端口、信号）
- ✅ 所有蝶形单元的实例化和连接
- ✅ 流水线寄存器的声明和赋值
- ✅ 旋转因子的定点数转换和存储
- ✅ 位反转排序的自动处理

### 为什么需要代码生成？

对于128点FFT：
- 需要512个端口声明（256输入+256输出）
- 需要448个蝶形单元实例化
- 需要数千行的信号连接代码
- 手工编写容易出错且效率低

使用MATLAB脚本可以：
- 自动生成所有重复性代码
- 保证连接关系正确
- 便于修改和扩展（如扩展到256点）
- 提高开发效率10倍以上

## 文档

详细文档请查看 `docs/` 目录：

- [资源占用分析](docs/资源占用分析.md) - 32点FFT综合分析
- [128点FFT实现说明](docs/128点FFT实现说明.md) - 架构和实现细节
- [128点FFT资源占用分析](docs/128点FFT资源占用分析.md) - 综合结果分析
- [Vivado综合运行教程](docs/Vivado综合运行教程.md) - 综合步骤说明
- [课程汇报演讲稿](docs/课程汇报演讲稿.md) - 完整的项目介绍

## 设计特点

### 优点

- ✅ **高性能**: 全并行流水线，最高吞吐率
- ✅ **模块化**: 蝶形单元可复用，易于维护
- ✅ **可扩展**: 可轻松扩展到256点、512点
- ✅ **验证完整**: 多层次测试，结果可靠
- ✅ **文档详细**: 原理、实现、验证全覆盖

### 局限性

- ⚠️ **资源占用大**: 全并行架构需要大量硬件资源
- ⚠️ **端口数量多**: 128点需要512个端口
- 💡 **改进方向**: 可采用时分复用或混合架构减少资源

## 应用场景

本设计适用于：
- 高速实时信号处理
- 通信系统基带处理
- 雷达信号处理
- 音频频谱分析
- OFDM调制解调

## 文件清理建议

项目中包含一些开发过程中的测试文件，可根据需要删除：

### 可删除的RTL文件（早期版本）
```bash
rtl/bit_reversal.v      # 位反转模块（未使用）
rtl/complex_mult.v      # 复数乘法（已集成到butterfly）
rtl/fft_8pt.v           # 8点FFT测试
rtl/fft_32pt.v          # 32点非流水线版本
rtl/twiddle_8pt.vh      # 8点旋转因子
```

### 可删除的仿真文件（调试用）
```bash
sim/butterfly_tb.v      # 蝶形单元单独测试
sim/complex_mult_tb.v   # 复数乘法测试
sim/fft_8pt_tb.v        # 8点FFT测试
sim/fft_32pt_tb.v       # 非流水线版本测试
```

### 删除命令（Windows）
```cmd
cd rtl
del bit_reversal.v complex_mult.v fft_8pt.v fft_32pt.v twiddle_8pt.vh

cd ..\sim
del butterfly_tb.v complex_mult_tb.v fft_8pt_tb.v fft_32pt_tb.v
```

### 删除命令（Linux/Mac）
```bash
cd rtl
rm bit_reversal.v complex_mult.v fft_8pt.v fft_32pt.v twiddle_8pt.vh

cd ../sim
rm butterfly_tb.v complex_mult_tb.v fft_8pt_tb.v fft_32pt_tb.v
```

**注意**：删除这些文件不影响核心功能，32点和128点FFT流水线版本完全独立。

## 扩展方向

- [ ] 实现256点、512点、1024点FFT
- [ ] 采用混合架构（流水线+时分复用）
- [ ] 添加AXI-Stream接口
- [ ] 优化定点数位宽，减少资源占用
- [ ] 实现IFFT（逆FFT）
- [ ] 添加窗函数功能

## 参考资料

- [FFT算法原理](https://en.wikipedia.org/wiki/Fast_Fourier_transform)
- [Xilinx FFT IP Core文档](https://www.xilinx.com/products/intellectual-property/fft.html)
- [定点数FFT设计](https://www.dsprelated.com/showarticle/1337.php)

## 许可证

本项目采用 MIT 许可证。详见 [LICENSE](LICENSE) 文件。

## 作者

课程大作业项目 - 基于Verilog的FFT实现

## 致谢

感谢课程老师的指导和同学们的帮助。

---

**注意**: 本项目为教学目的设计，重点在于理解FFT的硬件实现原理和Verilog设计方法。实际部署时需要根据具体应用场景进行优化。
