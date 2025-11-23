# Vivado综合脚本 - 128点流水线FFT
# 用于资源占用分析

# 设置项目参数
set project_name "FFT_128pt_Synth"
set project_dir "./build_128pt"
set part_name "xc7a100tcsg324-1"

# 创建项目目录
file mkdir $project_dir
file mkdir reports_128pt

# 创建项目
create_project -force $project_name $project_dir -part $part_name

# 获取脚本所在目录的上级目录（项目根目录）
set script_dir [file dirname [file normalize [info script]]]
set project_root [file dirname $script_dir]

# 添加源文件
puts "添加源文件..."
puts "项目根目录: $project_root"
add_files [list \
    $project_root/rtl/butterfly.v \
    $project_root/rtl/fft_128pt_pipeline.v \
]

# 添加头文件
add_files $project_root/rtl/twiddle_128pt.vh
set_property is_global_include true [get_files twiddle_128pt.vh]

# 设置顶层模块
set_property top fft_128pt_pipeline [current_fileset]

# 更新编译顺序
update_compile_order -fileset sources_1

puts "========================================="
puts "开始综合..."
puts "========================================="

# 运行综合
synth_design -top fft_128pt_pipeline -part $part_name

puts "========================================="
puts "综合完成，生成报告..."
puts "========================================="

# 生成综合后报告
report_utilization -file reports_128pt/utilization_synth.txt
report_timing_summary -file reports_128pt/timing_synth.txt
report_timing -max_paths 10 -file reports_128pt/timing_paths_synth.txt

puts "========================================="
puts "开始实现..."
puts "========================================="

# 优化设计
opt_design

# 布局
place_design
report_utilization -file reports_128pt/utilization_place.txt

# 布线
route_design

puts "========================================="
puts "实现完成，生成最终报告..."
puts "========================================="

# 生成实现后报告
report_utilization -file reports_128pt/utilization_impl.txt
report_timing_summary -file reports_128pt/timing_impl.txt
report_timing -max_paths 10 -file reports_128pt/timing_paths_impl.txt
report_power -file reports_128pt/power.txt
report_drc -file reports_128pt/drc.txt

# 保存检查点
write_checkpoint -force $project_dir/fft_128pt_impl.dcp

puts "========================================="
puts "资源占用分析完成！"
puts "========================================="
puts "报告文件位置："
puts "  - reports_128pt/utilization_synth.txt  (综合后资源)"
puts "  - reports_128pt/utilization_impl.txt   (实现后资源)"
puts "  - reports_128pt/timing_impl.txt        (时序报告)"
puts "  - reports_128pt/power.txt              (功耗报告)"
puts "========================================="

# 打印资源占用摘要
puts "\n资源占用摘要："
puts "========================================="
report_utilization -hierarchical

# 打印时序摘要
puts "\n时序性能摘要："
puts "========================================="
report_timing_summary

puts "\n完成！"
