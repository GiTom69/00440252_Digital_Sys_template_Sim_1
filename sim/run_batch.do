onbreak {quit -f}
onerror {quit -code 1}
vcd file sim/wave.vcd
vcd add -r /*
run -all
quit -f
