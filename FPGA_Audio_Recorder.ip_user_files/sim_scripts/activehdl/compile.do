transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib activehdl/xbip_utils_v3_0_14
vlib activehdl/axi_utils_v2_0_10
vlib activehdl/cic_compiler_v4_0_20
vlib activehdl/xil_defaultlib

vmap xbip_utils_v3_0_14 activehdl/xbip_utils_v3_0_14
vmap axi_utils_v2_0_10 activehdl/axi_utils_v2_0_10
vmap cic_compiler_v4_0_20 activehdl/cic_compiler_v4_0_20
vmap xil_defaultlib activehdl/xil_defaultlib

vcom -work xbip_utils_v3_0_14 -93  \
"../../ipstatic/hdl/xbip_utils_v3_0_vh_rfs.vhd" \

vcom -work axi_utils_v2_0_10 -93  \
"../../ipstatic/hdl/axi_utils_v2_0_vh_rfs.vhd" \

vcom -work cic_compiler_v4_0_20 -93  \
"../../ipstatic/hdl/cic_compiler_v4_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../FPGA_Audio_Recorder.gen/sources_1/ip/cic_compiler_0/sim/cic_compiler_0.vhd" \

vlog -work xil_defaultlib  -v2k5 -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l cic_compiler_v4_0_20 -l xil_defaultlib \
"../../../FPGA_Audio_Recorder.srcs/sources_1/new/pdm_pcm_signal.v" \


vlog -work xil_defaultlib \
"glbl.v"

