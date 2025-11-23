@echo off
REM 运行Vivado综合脚本
REM 用于分析32点流水线FFT的资源占用

echo ========================================
echo 32点流水线FFT资源占用分析
echo ========================================
echo.

REM 检查Vivado是否安装
where vivado >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo 错误: 未找到Vivado命令
    echo 请确保Vivado已安装并添加到PATH环境变量
    pause
    exit /b 1
)

echo 开始运行Vivado综合...
echo.

REM 运行综合脚本
vivado -mode batch -source scripts/synth_fft_pipeline.tcl

echo.
echo ========================================
echo 综合完成！
echo ========================================
echo.
echo 报告文件已生成在 reports/ 目录下：
echo   - utilization_synth.txt  (综合后资源)
echo   - utilization_impl.txt   (实现后资源)
echo   - timing_impl.txt        (时序报告)
echo   - power.txt              (功耗报告)
echo.
echo 请查看这些报告文件了解详细的资源占用情况。
echo.

pause
