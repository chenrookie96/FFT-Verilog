@echo off
REM 128点FFT综合脚本 - Windows批处理
REM 运行Vivado综合并生成资源占用报告

echo ========================================
echo 128点FFT流水线 - Vivado综合
echo ========================================
echo.

REM 检查Vivado是否在PATH中
where vivado >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo 错误: 找不到Vivado命令
    echo 请确保Vivado已安装并添加到系统PATH
    echo 或者运行Vivado安装目录下的settings64.bat
    pause
    exit /b 1
)

echo 开始运行Vivado综合...
echo.

REM 运行Vivado TCL脚本
vivado -mode batch -source scripts/synth_fft_128pt.tcl

echo.
echo ========================================
echo 综合完成！
echo ========================================
echo.
echo 报告文件位置:
echo   - reports_128pt/utilization_synth.txt
echo   - reports_128pt/utilization_impl.txt
echo   - reports_128pt/timing_impl.txt
echo   - reports_128pt/power.txt
echo.

pause
