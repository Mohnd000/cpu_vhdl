vcom "+acc"../pipeCPU.vhd ../Memory/uMem.vhd ../Memory/pMem.vhd ../Memory/registerFile.vhd ../Components/binary_mux.vhd ../Components/ternary_mux.vhd ../Components/quad_mux.vhd ../Components/penta_mux.vhd ../Components/resettable_register.vhd ../Components/shift_left.vhd ../Components/shift_left_25.vhd ../ALU/adder.vhd ../ALU/alu.vhd ../ALU/arith.vhd ../ALU/full_adder.vhd 
vcom "+acc" ../pipeCPU_tb.vhd
vsim pipeCPU_tb

add wave {sim:/pipeCPU_tb/clk }
add wave {sim:/pipeCPU_tb/rst }
add wave {sim:/pipeCPU_tb/A2}
add wave {sim:/pipeCPU_tb/D2}
add wave {sim:/pipeCPU_tb/dbg_reg_addr}
add wave {sim:/pipeCPU_tb/dbg_reg}
add wave {sim:/pipeCPU_tb/dbg_mem_addr}
add wave {sim:/pipeCPU_tb/dbg_mem}
add wave {sim:/pipeCPU_tb/PC_tb}


restart -f
run 5000 ns
