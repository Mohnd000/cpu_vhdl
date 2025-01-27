library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use ieee.std_logic_unsigned.all;
------------------------------------------------------------------------------------------------
-- CPU_execute
-- Description:
-- * CPU execute stage where we recieve information and signals from the last stage.
-- * 2 ternary mux inputs for the ALU that are used for data forwarding. 
-- * An adder for adding the immediate value and the program counter
entity cpu_execute is
    Port(
            clk, btnC      : in std_logic;
            Flush          : in std_logic;
            Forward_ra     : in std_logic_vector(1 downto 0);
            Forward_rb     : in std_logic_vector(1 downto 0);
            IR2_cu         : in std_logic_vector(31 downto 0);
            IR2            : in std_logic_vector(31 downto 0);
            D1             : in std_logic_vector(31 downto 0);
            D2             : in std_logic_vector(31 downto 0);
			Result         : in std_logic_vector(31 downto 0);
            IR2_PCP4       : in std_logic_vector(31 downto 0);
            IR2_PC         : in std_logic_vector(31 downto 0);
			IR2_extend     : in std_logic_vector(31 downto 0);
			Forward_jump   : in std_logic;
			MUX_result     : in std_logic;
			ALU_result_mem : in std_logic_vector(31 downto 0);
			IR3_cu         : out std_logic_vector(31 downto 0);
			PC_Target      : out std_logic_vector(31 downto 0);
			Write_data     : out std_logic_vector(31 downto 0);
			PCSrc          : out std_logic;
			ALU_result     : out std_logic_vector(31 downto 0);
			IR3			   : out std_logic_vector(31 downto 0);
            IR3_PCP4       : out std_logic_vector(31 downto 0)
        );
end cpu_execute;

architecture Behavioral of cpu_execute is

	component resettable_register is
		port(
			clk: in std_logic;
			btnC: in std_logic;
			I: in std_logic_vector(31 downto 0);
			Q: out std_logic_vector(31 downto 0)
			);
	end component;

	component resettable_register_1 is
		port(
			clk: in std_logic;
			btnC: in std_logic;
			I: in std_logic;
			Q: out std_logic
			);
	end component;

	component alu is
		Port ( A, B : in  STD_LOGIC_VECTOR(31 downto 0);
			   OP_code : in  STD_LOGIC_VECTOR(2 downto 0);
			   S     : out STD_LOGIC_VECTOR(31 downto 0);
			   V, C, Z : out STD_LOGIC
			   );
	end component;

	component ternary_mux is
		port(
			sel : in std_logic_vector(1 downto 0);
			output_signal : out std_logic_vector(31 downto 0);
			A : in std_logic_vector(31 downto 0);
			B : in std_logic_vector(31 downto 0);
			C : in std_logic_vector(31 downto 0)
			);
	end component;

    component binary_mux is
		port(
			sel : in std_logic;
			output_signal : out std_logic_vector(31 downto 0);
			A : in std_logic_vector(31 downto 0);
			B : in std_logic_vector(31 downto 0)
			);
	end component;

	component branch_logic is   
		port
		(
			Z : in std_logic;
			branch_sel : in std_logic_vector(2 downto 0);
			and_out : out std_logic 
		);
	end component;

	signal IR2_execute : std_logic_vector(31 downto 0);
	alias IR2_op : std_logic_vector(5 downto 0) is IR2_execute(31 downto 26);
	alias IR2_d : std_logic_vector(4 downto 0) is IR2_execute(25 downto 21);
	alias IR2_a : std_logic_vector(4 downto 0) is IR2_execute(20 downto 16);
	alias IR2_b : std_logic_vector(4 downto 0) is IR2_execute(15 downto 11);
	alias IR2_c : std_logic_vector(10 downto 0) is IR2_execute(10 downto 0);
    alias IR2_funct6 : std_logic_vector(10 downto 5) is IR2_execute(10 downto 5);
    alias IR2_im : std_logic_vector(15 downto 0) is IR2_execute(15 downto 0);

	signal IR2_cu_tmp : std_logic_vector(31 downto 0);
	alias IR2_reg_write : std_logic is IR2_cu_tmp(31);
	alias IR2_result_source : std_logic_vector(1 downto 0) is IR2_cu_tmp(30 downto 29);
	alias IR2_mem_write : std_logic is IR2_cu_tmp(28);
	alias IR2_jump : std_logic is IR2_cu_tmp(27);
	alias IR2_branch : std_logic_vector(2 downto 0) is IR2_cu_tmp(26 downto 24);
	alias IR2_ALU_control : std_logic_vector(2 downto 0) is IR2_cu_tmp(23 downto 21);
	alias IR2_ALU_source : std_logic is IR2_cu_tmp(20);

	signal IR3_cu_tmp : std_logic_vector(31 downto 0);

    signal SrcA, SrcB, ALU_result_tmp, WD_tmp : std_logic_vector(31 downto 0);
	signal ternary_mux_b : std_logic_vector(31 downto 0);
	signal V_tmp, C_tmp, Z_tmp : std_logic;
	signal and_tmp, PCSrc_tmp : std_logic;

	signal Z, C, V : std_logic;

	signal discard_1, discard_2 : std_logic;
begin
	-- Control Signals
	IR2_execute <= IR2;
	IR2_cu_tmp <= IR2_cu;
	IR3_cu_tmp(31) <= IR2_reg_write;
	IR3_cu_tmp(30 downto 29) <= IR2_result_source;
	IR3_cu_tmp(28) <= IR2_mem_write;
	IR3_cu_tmp(27 downto 0) <= (others => '0');

	-- Send to the next stage
	CU_instance : resettable_register port map(clk => clk, btnC => btnC, I => IR3_cu_tmp, Q => IR3_cu);

	IR3_instance : resettable_register port map(clk => clk, btnC => btnC, I => IR2_execute, Q => IR3);

	-- ALU src_a input, from last stage, from alu result and from writeback
	tr_alu_a : ternary_mux port map(
		sel => Forward_ra, 
		output_signal => SrcA,
		A => D1, 
		B => Result, 
		C => ALU_result_mem
    );

	-- ALU src_b input, from last stage, from alu result and from writeback
	tr_alu_b : ternary_mux port map(
        sel => Forward_rb, 
        output_signal => ternary_mux_b,
        A => D2, 
        B => Result, 
        C => ALU_result_mem
    );

	-- Selecting the immediate extended value or just the output from the mux
	bm_alu_b : binary_mux port map(
		sel => IR2_ALU_source,
		output_signal => SrcB,
		A => ternary_mux_b, 
		B => IR2_extend
	);
	
	-- Calculating if the branch signal should be turned on
	branch_instance : branch_logic port map(Z => Z, branch_sel => IR2_branch, and_out => and_tmp);
	PCSrc <= IR2_jump or and_tmp;
	
	-- The 2 alu instances
	WD_tmp <= ternary_mux_b;
	alu_adder_instance : alu port map(A => SrcA, B => SrcB, OP_code => IR2_ALU_control, S => ALU_result_tmp, V => V, C => C, Z => Z);
	
	ALU_result_instance : resettable_register port map(clk => clk, btnC => btnC, I => ALU_result_tmp, Q => ALU_result);
		
	Write_data_instance : resettable_register port map(clk => clk, btnC => btnC, I => WD_tmp, Q => Write_data);

	-- PC adder
	pc_adder_instance : alu port map(A => IR2_PC, B => IR2_extend, OP_code => "010", S => PC_Target);

	-- Send into pipeline
	IR3_PCP4_instance : resettable_register port map(clk => clk, btnC => btnC, I => IR2_PCP4, Q => IR3_PCP4);
end Behavioral;