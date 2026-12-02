# Vivado: synthesize the two adder systems alone (no board parts) and save the netlists
# for post-synthesis simulation.  run from vivado/scripts:
#   vivado -mode batch -nojournal -log synth_adders.log -source synth_adders.tcl
set part xc7s50csga324-1
file mkdir out_adders

foreach top {cla_4bit_registered simd_adder_8bit_registered} {
    read_verilog ../../verilog/rtl/cla_4bit.v ../../verilog/rtl/simd_adder_8bit.v
    synth_design -top $top -part $part
    create_clock -name clock -period 10.0 [get_ports clock]
    report_utilization    -file out_adders/${top}_utilization.txt
    report_timing_summary -file out_adders/${top}_timing.txt
    write_verilog -force -mode funcsim out_adders/${top}_after_synthesis.v
    close_design
}
puts "SYNTH_OK"
