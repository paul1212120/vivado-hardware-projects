transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vmap -link {C:/Users/student/Desktop/Constantinescu-Theodor/project_1/project_1.cache/compile_simlib/riviera}
vlib riviera/util_vector_logic_v2_0_2
vlib riviera/xil_defaultlib

vlog -work util_vector_logic_v2_0_2  -incr -v2k5 -l util_vector_logic_v2_0_2 -l xil_defaultlib \
"../../../../project_1.gen/sources_1/bd/BlockDesign1/ipshared/3d84/hdl/util_vector_logic_v2_0_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 -l util_vector_logic_v2_0_2 -l xil_defaultlib \
"../../../bd/BlockDesign1/ip/BlockDesign1_util_vector_logic_0_2/sim/BlockDesign1_util_vector_logic_0_2.v" \
"../../../bd/BlockDesign1/ip/BlockDesign1_util_vector_logic_2_0/sim/BlockDesign1_util_vector_logic_2_0.v" \
"../../../bd/BlockDesign1/sim/BlockDesign1.v" \

vlog -work xil_defaultlib \
"glbl.v"

