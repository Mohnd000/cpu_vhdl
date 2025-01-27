# Files in the project. Make sure the first file is the top module
VHD = main.vhd VGA/char_rom.vhd VGA/vga_controller.vhd VGA/vga_motor.vhd VGA/video_ram.vhd pipeCPU.vhd cpu_fetch.vhd cpu_decode.vhd cpu_execute.vhd cpu_memory.vhd cpu_writeback.vhd hazard_unit.vhd CU/ControlUnit.vhd Memory/uMem.vhd Memory/pMem.vhd Memory/register_file.vhd Components/binary_mux.vhd Components/ternary_mux.vhd \
	  Components/quad_mux.vhd Components/branch_logic.vhd Components/penta_mux.vhd Components/resettable_register.vhd Components/shift_left.vhd Components/shift_left_25.vhd \
	  ALU/adder.vhd ALU/alu.vhd ALU/arith.vhd ALU/full_adder.vhd Components/extend.vhd Components/resettable_register_1.vhd KBD/kbd_enc.vhd

# Design constraints file
XDC = Basys3.xdc

# Testbench file
TBF = main_tb.vhd 

# Include Makefile utilities
include /courses/TSEA83/bin/util.mk

