# Vivado综合运行详细教程

## 方法一：使用TCL脚本自动运行（推荐）⭐

这是最简单的方法，一键完成所有综合和报告生成。

### 步骤1：确认文件位置

确保你的项目结构如下：
```
你的项目文件夹/
├── rtl/
│   ├── butterfly.v
│   ├── fft_32pt_pipeline.v
│   └── twiddle_32pt.vh
├── scripts/
│   ├── synth_fft_pipeline.tcl  ← 综合脚本
│   └── run_synthesis.bat       ← Windows运行脚本
└── reports/                     ← 报告输出目录（会自动创建）
```

### 步骤2：打开命令行

1. 按 `Win + R`，输入 `cmd`，回车
2. 使用 `cd` 命令进入你的项目文件夹

```bash
# 例如：
cd D:\github_\-Matlab-CMA-\-Matlab-CMA-
```

### 步骤3：运行综合脚本

**方法A：使用批处理脚本（最简单）**

```bash
cd scripts
run_synthesis.bat
```

**方法B：直接运行Vivado命令**

```bash
vivado -mode batch -source scripts/synth_fft_pipeline.tcl
```

### 步骤4：等待完成

综合过程大约需要 **5-10分钟**，你会看到：

```
========================================
开始综合...
========================================
Synthesizing...
...
========================================
综合完成，生成报告...
========================================
...
========================================
资源占用分析完成！
========================================
报告文件位置：
  - reports/utilization_synth.txt  (综合后资源)
  - reports/utilization_impl.txt   (实现后资源)
  - reports/timing_impl.txt        (时序报告)
  - reports/power.txt              (功耗报告)
========================================
```

### 步骤5：查看报告

打开 `reports/` 文件夹，你会看到生成的报告文件：

- **utilization_impl.txt** - 最重要！包含LUT、FF、DSP、BRAM占用
- **timing_impl.txt** - 时序性能报告
- **power.txt** - 功耗报告

---

## 方法二：在Vivado GUI中运行TCL脚本

如果你想在Vivado图形界面中运行，按以下步骤：

### 步骤1：打开Vivado

双击桌面上的 Vivado 图标，或从开始菜单启动。

### 步骤2：运行TCL脚本

在Vivado主界面：

1. 点击菜单栏：**Tools** → **Run Tcl Script...**

   ![Run Tcl Script](https://i.imgur.com/placeholder1.png)

2. 在弹出的文件选择对话框中：
   - 浏览到你的项目文件夹
   - 进入 `scripts/` 文件夹
   - 选择 `synth_fft_pipeline.tcl`
   - 点击 **OK**

   ![Select Script](https://i.imgur.com/placeholder2.png)

3. 脚本开始运行，你会在 **Tcl Console** 窗口看到输出信息

   ![Tcl Console](https://i.imgur.com/placeholder3.png)

### 步骤3：等待完成

- 综合过程会在Tcl Console中显示进度
- 大约需要5-10分钟
- 完成后会显示资源占用摘要

### 步骤4：查看报告

报告文件会自动保存在 `reports/` 文件夹中。

---

## 方法三：在Vivado GUI中手动创建项目（详细步骤）

如果你想完全手动操作，了解每一步：

### 步骤1：创建新项目

1. 打开Vivado
2. 点击 **Create Project**

   ![Create Project](https://i.imgur.com/placeholder4.png)

3. 点击 **Next**

4. 设置项目名称和位置：
   - Project name: `FFT_Pipeline`
   - Project location: 选择一个文件夹
   - 勾选 **Create project subdirectory**
   - 点击 **Next**

   ![Project Name](https://i.imgur.com/placeholder5.png)

### 步骤2：选择项目类型

1. 选择 **RTL Project**
2. 勾选 **Do not specify sources at this time**
3. 点击 **Next**

   ![Project Type](https://i.imgur.com/placeholder6.png)

### 步骤3：选择器件

1. 在 **Parts** 标签页
2. 搜索框输入：`xc7a100t`
3. 选择：**xc7a100tcsg324-1**
4. 点击 **Next**，然后 **Finish**

   ![Select Part](https://i.imgur.com/placeholder7.png)

### 步骤4：添加源文件

1. 在左侧 **Sources** 窗口
2. 右键点击 **Design Sources**
3. 选择 **Add Sources...**

   ![Add Sources](https://i.imgur.com/placeholder8.png)

4. 选择 **Add or create design sources**
5. 点击 **Next**

6. 点击 **Add Files**
7. 浏览到你的 `rtl/` 文件夹
8. 选择以下文件（按住Ctrl多选）：
   - `butterfly.v`
   - `fft_32pt_pipeline.v`
   - `twiddle_32pt.vh`
9. 点击 **OK**

   ![Select Files](https://i.imgur.com/placeholder9.png)

10. 确保勾选 **Copy sources into project**
11. 点击 **Finish**

### 步骤5：设置顶层模块

1. 在 **Sources** 窗口中
2. 找到 `fft_32pt_pipeline`
3. 右键点击，选择 **Set as Top**

   ![Set Top](https://i.imgur.com/placeholder10.png)

### 步骤6：运行综合

1. 在左侧 **Flow Navigator** 窗口
2. 找到 **SYNTHESIS** 部分
3. 点击 **Run Synthesis**

   ![Run Synthesis](https://i.imgur.com/placeholder11.png)

4. 在弹出的对话框中：
   - Launch runs on: 选择 **Local host**
   - Number of jobs: 选择 **4**（根据你的CPU核心数）
   - 点击 **OK**

   ![Launch Synthesis](https://i.imgur.com/placeholder12.png)

5. 等待综合完成（5-10分钟）

### 步骤7：查看综合报告

综合完成后会弹出对话框：

1. 选择 **Open Synthesized Design**
2. 点击 **OK**

   ![Synthesis Complete](https://i.imgur.com/placeholder13.png)

3. 在菜单栏点击：**Reports** → **Report Utilization**

   ![Report Utilization](https://i.imgur.com/placeholder14.png)

4. 在弹出的对话框中：
   - 勾选 **Open report**
   - 点击 **OK**

5. 资源占用报告会在新窗口打开

   ![Utilization Report](https://i.imgur.com/placeholder15.png)

### 步骤8：运行实现（可选，获取更准确的结果）

1. 在 **Flow Navigator** 中
2. 点击 **Run Implementation**

   ![Run Implementation](https://i.imgur.com/placeholder16.png)

3. 等待完成（5-10分钟）

4. 完成后选择 **Open Implemented Design**

5. 再次生成报告：
   - **Reports** → **Report Utilization**
   - **Reports** → **Report Timing Summary**
   - **Reports** → **Report Power**

---

## 报告文件位置

### 使用TCL脚本（方法一、二）

报告保存在：
```
你的项目文件夹/reports/
├── utilization_synth.txt   ← 综合后资源
├── utilization_impl.txt    ← 实现后资源（最准确）
├── timing_impl.txt         ← 时序报告
└── power.txt               ← 功耗报告
```

### 手动创建项目（方法三）

报告保存在Vivado项目文件夹中：
```
FFT_Pipeline/FFT_Pipeline.runs/
├── synth_1/
│   └── runme.log           ← 综合日志
└── impl_1/
    └── runme.log           ← 实现日志
```

在Vivado GUI中查看报告更直观。

---

## 如何读取资源占用报告

打开 `reports/utilization_impl.txt`，找到这部分：

```
+----------------------------+-------+-------+------------+-----------+
|          Site Type         |  Used | Fixed | Available  | Util%     |
+----------------------------+-------+-------+------------+-----------+
| Slice LUTs                 |  8234 |     0 |      63400 |    12.99% |  ← LUT使用
| Slice Registers            |  6416 |     0 |     126800 |     5.06% |  ← FF使用
| DSP48E1                    |   240 |     0 |        240 |   100.00% | ← DSP使用
| Block RAM Tile             |     0 |     0 |        135 |     0.00% |  ← BRAM使用
+----------------------------+-------+-------+------------+-----------+
```

**关键数据**：
- **Slice LUTs Used**: 实际使用的LUT数量
- **Slice Registers Used**: 实际使用的FF数量
- **DSP48E1 Used**: 实际使用的DSP数量
- **Block RAM Tile Used**: 实际使用的BRAM数量
- **Util%**: 资源占用百分比

---

## 常见问题

### Q1: 找不到 vivado 命令

**问题**：运行 `vivado` 命令时提示 "不是内部或外部命令"

**解决**：
1. 找到Vivado安装目录，例如：
   ```
   C:\Xilinx\Vivado\2023.1\bin
   ```

2. 将此路径添加到系统环境变量PATH中：
   - 右键 **此电脑** → **属性**
   - **高级系统设置** → **环境变量**
   - 在 **系统变量** 中找到 **Path**
   - 点击 **编辑** → **新建**
   - 粘贴Vivado的bin路径
   - 点击 **确定**

3. 重新打开命令行窗口

### Q2: 综合失败，提示找不到文件

**问题**：`ERROR: [Common 17-55] 'get_files' expects at least one object.`

**解决**：
1. 检查文件路径是否正确
2. 确保在项目根目录运行脚本
3. 检查 `rtl/` 文件夹中是否有所有必需文件

### Q3: DSP资源不足

**问题**：`ERROR: [Place 30-58] DSP48E1 over-utilized`

**解决**：
1. 更换更大的器件（如XC7A200T）
2. 或修改脚本中的器件型号：
   ```tcl
   set part_name "xc7a200tsbg484-1"
   ```

### Q4: 想要更详细的报告

**解决**：
在Vivado GUI中：
1. **Reports** → **Report Utilization**
2. 勾选 **Hierarchical**（查看层次化资源）
3. 勾选 **Report Unconstrained Paths**（查看未约束路径）

---

## 推荐流程（最简单）

**对于初学者，推荐使用方法一（TCL脚本）**：

1. 打开命令行
2. 进入项目文件夹
3. 运行：`scripts\run_synthesis.bat`
4. 等待完成
5. 查看 `reports/` 文件夹中的报告

**优点**：
- ✅ 一键完成
- ✅ 自动生成所有报告
- ✅ 不需要手动操作
- ✅ 可重复运行

---

## 总结

三种方法对比：

| 方法 | 难度 | 时间 | 推荐度 |
|------|------|------|--------|
| 方法一：TCL脚本命令行 | ⭐ 简单 | 5分钟 | ⭐⭐⭐⭐⭐ |
| 方法二：TCL脚本GUI | ⭐⭐ 简单 | 5分钟 | ⭐⭐⭐⭐ |
| 方法三：手动创建项目 | ⭐⭐⭐ 中等 | 15分钟 | ⭐⭐⭐ |

**建议**：先用方法一快速获取结果，如果需要详细分析再用方法三。

---

## 下一步

综合完成后：
1. 查看 `reports/utilization_impl.txt` 获取资源数据
2. 将数据填入 `docs/资源占用分析.md`
3. 完成课程验证要求！

祝你综合顺利！🎉
