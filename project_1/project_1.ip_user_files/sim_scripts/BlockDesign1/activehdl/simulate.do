transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+BlockDesign1  -L util_vector_logic_v2_0_2 -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.BlockDesign1 xil_defaultlib.glbl

do {BlockDesign1.udo}

run 1000ns

endsim

quit -force
