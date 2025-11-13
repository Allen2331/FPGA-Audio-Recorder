transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+pdm_pcm_signal  -L xil_defaultlib -L xbip_utils_v3_0_14 -L axi_utils_v2_0_10 -L cic_compiler_v4_0_20 -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.pdm_pcm_signal xil_defaultlib.glbl

do {pdm_pcm_signal.udo}

run 1000ns

endsim

quit -force
