# Vivado 2020.1 详细操作步骤 - FFT项目

## 第一步：创建新项目

1. **启动Vivado**
   - 双击打开 Vivado 2020.1

2. **创建项目**
   - 点击 `Create Project` 按钮
   - 点击 `Next`

3. **项目名称和位置**
   - Project name: 输入 `FFT_Project`
   - Project location: 选择你想保存的位置（比如 `D:\github_\-Matlab-CMA-\-Matlab-CMA-\vivado_project`）
   - ✅ 勾选 `Create project subdirectory`
   - 点击 `Next`

4. **项目类型**
   - 选择 `RTL Project`
   - ✅ 勾选 `Do not specify sources at this time`（我们稍后手动添加）
   - 点击 `Next`

5. **选择芯片**
   - 在 `Parts` 标签页
   - Family: 选择 `Artix-7`（或者任意一个，我们只做仿真）
   - Package: 随意
   - Speed: 随意
   - 或者直接在搜索框输入：`xc7a35tcpg236-1`（这是一个常用的芯片）
   - 点击 `Next`

6. **完成创建**
   - 检查信息
   - 点击 `Finish`

---

## 第二步：添加源文件

### 2.1 添加设计文件（Design Sources）

1. **打开添加源文件窗口**
   - 在左侧 `Sources` 窗口
   - 找到 `Design Sources`
   - 右键点击 → 选择 `Add Sources...`

2. **选择添加类型**
   - 选择 `Add or create design sources`
   - 点击 `Next`

3. **添加文件**
   - 点击 `Add Files` 按钮
   - 浏览到你的项目文件夹：`D:\github_\-Matlab-CMA-\-Matlab-CMA-\rtl\`
   - 选择 `complex_mult.v` 文件
   - 点击 `OK`
   - ✅ 勾选 `Copy sources into project`（这样文件会复制到Vivado项目中）
   - 点击 `Finish`

4. **验证文件已添加**
   - 在 `Sources` 窗口的 `Design Sources` 下应该能看到 `complex_mult.v`
   - 双击文件名可以在右侧编辑器中打开查看

### 2.2 添加仿真文件（Simulation Sources）

1. **打开添加源文件窗口**
   - 在左侧 `Sources` 窗口
   - 找到 `Simulation Sources`
   - 右键点击 → 选择 `Add Sources...`

2. **选择添加类型**
   - 选择 `Add or create simulation sources`
   - 点击 `Next`

3. **创建测试文件**
   - 点击 `Create File` 按钮
   - File type: `Verilog`
   - File name: 输入 `complex_mult_tb`
   - 点击 `OK`
   - 点击 `Finish`

4. **跳过端口定义**
   - 会弹出 `Define Module` 窗口
   - 直接点击 `OK`（testbench不需要端口）
   - 再点击 `Yes`

---

## 第三步：编写测试代码

1. **打开testbench文件**
   - 在 `Sources` 窗口
   - 展开 `Simulation Sources` → `sim_1`
   - 双击 `complex_mult_tb.v`

2. **删除自动生成的代码**
   - 全选（Ctrl+A）
   - 删除

3. **复制测试代码**
   - 我会在下一步给你提供测试代码
   - 复制粘贴到编辑器中
   - 保存（Ctrl+S）

---

## 第四步：运行仿真

1. **启动仿真**
   - 在左侧 `Flow Navigator` 窗口
   - 找到 `SIMULATION` 部分
   - 点击 `Run Simulation` → `Run Behavioral Simulation`
   - 等待仿真启动（第一次会比较慢）

2. **查看波形**
   - 仿真窗口会自动打开
   - 上方是波形显示区域
   - 下方是控制台（显示 $display 的输出）

3. **调整波形显示**
   - 点击工具栏的 `Zoom Fit` 按钮（放大镜图标）查看全部波形
   - 可以点击信号名称，选择显示格式：
     - 右键信号 → `Radix` → 选择 `Signed Decimal`（有符号十进制）

4. **重新运行仿真**
   - 如果修改了代码，点击工具栏的 `Restart` 按钮（圆形箭头）
   - 然后点击 `Run All` 按钮（播放按钮）

---

## 第五步：检查语法错误

如果代码有错误：

1. **查看错误信息**
   - 在底部 `Messages` 窗口
   - 点击 `Errors` 标签查看错误
   - 双击错误信息会跳转到对应代码行

2. **常见错误**
   - 语法错误：缺少分号、括号不匹配
   - 信号未定义：检查变量名拼写
   - 位宽不匹配：检查信号位宽定义

---

## 下一步

现在你可以：
1. 按照上面的步骤在Vivado中创建项目
2. 告诉我你进行到哪一步了
3. 我会提供对应的测试代码

准备好了吗？
