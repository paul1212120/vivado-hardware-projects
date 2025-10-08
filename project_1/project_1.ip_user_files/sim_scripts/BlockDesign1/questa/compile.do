vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/util_vector_logic_v2_0_2
vlib questa_lib/msim/xil_defaultlib

vmap util_vector_logic_v2_0_2 questa_lib/msim/util_vector_logic_v2_0_2
vmap xil_defaultlib questa_lib/msim/xil_defaultlib

vlog -work util_vector_logic_v2_0_2  -incr -mfcu  \
"../../../../project_1.gen/sources_1/bd/BlockDesign1/ipshared/3d84/hdl/util_vector_logic_v2_0_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  \
"../../../bd/BlockDesign1/ip/BlockDesign1_util_vector_logic_0_2/sim/BlockDesign1_util_vector_logic_0_2.v" \
"../../../bd/BlockDesign1/ip/BlockDesign1_util_vector_logic_2_0/sim/BlockDesign1_util_vector_logic_2_0.v" \
"../../../bd/BlockDesign1/sim/BlockDesign1.v" \

vlog -work xil_defaultlib \
"glbl.v"

