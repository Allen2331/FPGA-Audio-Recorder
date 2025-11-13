onbreak {quit -f}
onerror {quit -f}

vsim  -lib xil_defaultlib pdm_pcm_signal_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {pdm_pcm_signal.udo}

run 1000ns

quit -force
