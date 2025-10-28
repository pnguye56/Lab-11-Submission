onbreak {quit -f}
onerror {quit -f}

vsim  -lib xil_defaultlib fir64_Q_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {fir64_Q.udo}

run 1000ns

quit -force
