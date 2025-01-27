library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use ieee.std_logic_unsigned.all;

------------------------------------------------------------------------------------------------
-- CPU_decode
-- Description:
-- * CPU decode stage where we decode the instruction we got from fetch stage.
-- * This is also where we get the values out from the registerfile, and write to it 
-- * from the writeback stage.
-- * Here also we extend the immediate, the last 11 bit of the instruction, to 32 as the ALUs only accept 32

entity cpu_decode is
    Port(
            clk   : in std_logic;
			btnC  : in std_logic;
            RegWrite   : in std_logic;
            IR1        : in std_logic_vector(31 downto 0);
            RD         : in std_logic_vector(4 downto 0);
            Result     : in std_logic_vector(31 downto 0);
            IR1_PC     : in std_logic_vector(31 downto 0);
            IR1_PCP4   : in std_logic_vector(31 downto 0);
            D1         : out std_logic_vector(31 downto 0);
            D2         : out std_logic_vector(31 downto 0);
            IR2_cu     : out std_logic_vector(31 downto 0);
            IR2_PC     : out std_logic_vector(31 downto 0);
			IR2        : out std_logic_vector(31 downto 0);
            IR2_extend : out std_logic_vector(31 downto 0);
            IR2_PCP4   : out std_logic_vector(31 downto 0);
            dbg_reg_addr : in std_logic_vector(31 downto 0);
            dbg_reg : out std_logic_vector(31 downto 0)
        );
end cpu_decode;

architecture Behavioral of cpu_decode is

	component resettable_register is
		port(
			clk: in std_logic;
			btnC: in std_logic;
			I: in std_logic_vector(31 downto 0);
			Q: out std_logic_vector(31 downto 0)
			);
	end component;

	component ControlUnit is
		port(
			Opcode: in std_logic_vector(5 downto 0);
			funct6: in std_logic_vector(5 downto 0);
			RegWrite : out std_logic; 
			ResultSource : out std_logic_vector(1 downto 0);
			MemWrite : out std_logic;
			Jump     : out std_logic; 
			Branch   : out std_logic_vector(2 downto 0); 
			ALUControl : out std_logic_vector(2 downto 0);
			ALUSource: out std_logic;
			ImmSource: out std_logic_vector(1 downto 0)
			);
	end component;

	component register_file is
		port
		(
			clk : in std_logic;
			btnC : in std_logic;     -- reset button, active high
			A1 : in std_logic_vector(4 downto 0);
			A2 : in std_logic_vector(4 downto 0);
			A3 : in std_logic_vector(4 downto 0);
			WD3 : in std_logic_vector(31 downto 0);
			WE3 : in std_logic;
			D1 : out std_logic_vector(31 downto 0);
			D2 : out std_logic_vector(31 downto 0);
			dbg_reg_addr : in std_logic_vector(31 downto 0);
			dbg_reg : out std_logic_vector(31 downto 0)
		);
	end component;

	component extend is   
		port
			(
				ImmSrc : in std_logic_vector(1 downto 0);
				input_signal_extend : in std_logic_vector(20 downto 0);
				output_signal_extend : out std_logic_vector(31 downto 0) 
			);
	end component;

	signal IR1_decode : std_logic_vector(31 downto 0);
	alias IR1_op : std_logic_vector(5 downto 0) is IR1_decode(31 downto 26);
	alias IR1_d : std_logic_vector(4 downto 0) is IR1_decode(25 downto 21);
	alias IR1_a : std_logic_vector(4 downto 0) is IR1_decode(20 downto 16);
	alias IR1_b : std_logic_vector(4 downto 0) is IR1_decode(15 downto 11);
	alias IR1_c : std_logic_vector(10 downto 0) is IR1_decode(10 downto 0);
    alias IR1_funct6 : std_logic_vector(10 downto 5) is IR1_decode(10 downto 5);
    alias IR1_im : std_logic_vector(20 downto 0) is IR1_decode(20 downto 0);

	signal RegWrite_tmp, MemWrite_tmp, Jump_tmp, ALUSource_tmp : std_logic;
	signal ResultSource_tmp, ImmSource_tmp : std_logic_vector(1 downto 0);
    signal ALU_control_tmp, Branch_tmp: std_logic_vector(2 downto 0);
    signal cu_tmp : std_logic_vector(31 downto 0);
    signal D1_tmp : std_logic_vector(31 downto 0);
	signal D2_tmp : std_logic_vector(31 downto 0);
    signal ImmExt_tmp : std_logic_vector(31 downto 0);

begin
	-- Instance of control unit to decode the instruction and send out the appropiate signals
	IR1_decode <= IR1;
    cu_instance : ControlUnit port map(
        Opcode => IR1_op,
        funct6 => IR1_funct6,
        RegWrite => RegWrite_tmp,
        ResultSource => ResultSource_tmp, 
        MemWrite => MemWrite_tmp, 
        Jump => Jump_tmp, 
        Branch => Branch_tmp, 
        ALUControl => ALU_control_tmp,
        ALUSource => ALUSource_tmp,
        ImmSource => ImmSource_tmp 
    );

    cu_tmp(31) <= RegWrite_tmp;
    cu_tmp(30 downto 29) <= ResultSource_tmp;
    cu_tmp(28) <= MemWrite_tmp;
    cu_tmp(27) <= Jump_tmp;
    cu_tmp(26 downto 24) <= Branch_tmp;
    cu_tmp(23 downto 21) <= ALU_control_tmp;
    cu_tmp(20) <= ALUSource_tmp;
	cu_tmp(19 downto 0) <= (others => '0');

    IR2_cu_instance : resettable_register port map(clk => clk, btnC => btnC, I => cu_tmp, Q => IR2_cu); 

	-- Send address to the register file and get out data from it
	rf : register_file port map(
		clk => clk, 
		btnC => btnC, 
		A1 => IR1_a, 
		A2 => IR1_b,
		A3 => RD,
		WD3 => Result,
		WE3 => RegWrite, 
		D1 => D1_tmp, 
		D2 => D2_tmp,
		dbg_reg_addr => dbg_reg_addr,
		dbg_reg => dbg_reg
	);

    D1_instance : resettable_register port map(clk => clk, btnC => btnC, I => D1_tmp, Q => D1);
    D2_instance : resettable_register port map(clk => clk, btnC => btnC, I => D2_tmp, Q => D2);

	-- Extend depending on the signal from control unit
	extend_instance : extend port map(
		ImmSrc => ImmSource_tmp,
        input_signal_extend => IR1_im,
        output_signal_extend => ImmExt_tmp
    );

	-- Send into the next stage
    ImmExt_instance : resettable_register port map(clk => clk, btnC => btnC, I => ImmExt_tmp, Q => IR2_extend);
    
    IR2_PC_instance : resettable_register port map(clk => clk, btnC => btnC, I => IR1_PC, Q => IR2_PC);
    IR2_PCP4_instance : resettable_register port map(clk => clk, btnC => btnC, I => IR1_PCP4, Q => IR2_PCP4);

	IR2_instance : resettable_register port map(clk => clk, btnC => btnC, I => IR1, Q => IR2);
end Behavioral;
