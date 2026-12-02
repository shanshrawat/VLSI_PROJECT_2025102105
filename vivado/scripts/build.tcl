# Vivado: synthesis + implementation + bitstream for one board design
# run from vivado/scripts:
#   vivado -mode batch -nojournal -log build_<top>.log -source build.tcl -tclargs <top>
#   <top> = top_cla_4bit or top_simd_adder_8bit
set top  [lindex $argv 0]
set part xc7s50csga324-1
set out  out_$top
file mkdir $out

read_verilog ../../verilog/rtl/cla_4bit.v ../../verilog/rtl/simd_adder_8bit.v ../../verilog/fpga_board/board_helpers.v ../../verilog/fpga_board/$top.v
read_xdc ../../verilog/constraints/boolean_board.xdc

# synthesis
synth_design -top $top -part $part
report_utilization -file $out/utilization_after_synthesis.txt
report_timing_summary -file $out/timing_after_synthesis.txt
write_verilog -force -mode funcsim $out/${top}_after_synthesis.v

# implementation (place + route)
opt_design
place_design
route_design
report_utilization   -file $out/utilization.txt
report_timing_summary -file $out/timing.txt
report_power         -file $out/power.txt
report_drc           -file $out/drc.txt

write_bitstream -force $out/$top.bit
puts "BUILD_OK $top"
