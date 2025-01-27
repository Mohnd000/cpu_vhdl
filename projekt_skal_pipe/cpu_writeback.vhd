library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use ieee.std_logic_unsigned.all;

------------------------------------------------------------------------------------------------
-- CPU_writeback
-- Description:
-- * Choose the result to write back to the cpu depending on the pipelined signal 

entity cpu_writeback is
    Port(
            clk, btnC      : in std_logic;
            ALU_result_exe : in std_logic_vector(31 downto 0);
            IR4_PCP4       : in std_logic_vector(31 downto 0);
            IR4_cu         : in std_logic_vector(31 downto 0);
            Forward_rd     : in std_logic_vector(4 downto 0);
            D1             : in std_logic_vector(31 downto 0);
            Forward_wb     : in std_logic;
            IR4_rd         : in std_logic_vector(4 downto 0);
            Reg_write      : out std_logic;
            Result         : out std_logic_vector(31 downto 0);
            RD             : out std_logic_vector(4 downto 0)
        );
end cpu_writeback;

architecture Behavioral of cpu_writeback is

	component ternary_mux is
		port(
			sel : in std_logic_vector(1 downto 0);
			output_signal : out std_logic_vector(31 downto 0);
			A : in std_logic_vector(31 downto 0);
			B : in std_logic_vector(31 downto 0);
			C : in std_logic_vector(31 downto 0)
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

    signal IR4_cu_tmp : std_logic_vector(31 downto 0);
	alias IR4_reg_write : std_logic is IR4_cu_tmp(31);
	alias IR4_result_source : std_logic_vector(1 downto 0) is IR4_cu_tmp(30 downto 29);
    signal IR4_reg_write_tmp : std_logic;

    signal D1_tmp : std_logic_vector(31 downto 0);

begin
    IR4_cu_tmp <= IR4_cu;
    IR4_reg_write_tmp <= IR4_reg_write or Forward_wb;

	Reg_write <= IR4_reg_write_tmp;


    RD <= IR4_rd;

	tr_result : ternary_mux port map(
		sel => IR4_result_source, 
		output_signal => Result,
		A => ALU_result_exe, 
		B => D1, 
		C => IR4_PCP4
    );
end Behavioral;
