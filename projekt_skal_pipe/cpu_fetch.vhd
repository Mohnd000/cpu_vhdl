library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use ieee.std_logic_unsigned.all;
----------------------------------------------------------------------------------------------------------------------------------------------------------------
-- CPU_fetch
-- Description:
-- * CPU fetch stage where we get the instruction from the program memory and send it out 

entity cpu_fetch is
    Port(
            clk, btnC : in std_logic;
            PCSrc     : in std_logic;
            PC_Target : in std_logic_vector(31 downto 0);
            IR1       : out std_logic_vector(31 downto 0);
            IR1_PC    : out std_logic_vector(31 downto 0);
            IR1_PCP4  : out std_logic_vector(31 downto 0)
        );
end cpu_fetch;

architecture Behavioral of cpu_fetch is

    component binary_mux is
		port(
			sel : in std_logic;
			output_signal : out std_logic_vector(31 downto 0);
			A : in std_logic_vector(31 downto 0);
			B : in std_logic_vector(31 downto 0)
			);
	end component;

	component resettable_register is
		port(
			clk: in std_logic;
			btnC: in std_logic;
			I: in std_logic_vector(31 downto 0);
			Q: out std_logic_vector(31 downto 0)
			);
	end component;

    component pMem is
		port(
       		Addr : in std_logic_vector(31 downto 0);
      	    RD   : out std_logic_vector(31 downto 0)
			);
	end component;

    signal PC, RD_tmp, PC_tmp, PCP4_tmp : std_logic_vector(31 downto 0);

begin
	-- Program counter sent to program memory
	process(clk, btnC)
	begin
		if btnC = '1' then
			PC <= x"00000000"; 
			
		elsif rising_edge(clk)  then
			if  PCSRC = '0' then
				PC <= PC + 4;

			elsif PCSRC = '1' then
				PC <= PC_tmp;

			end if;
		end if;
	end process;

	im : pMem port map(
        Addr => PC,
        RD => RD_tmp
	);
    
	-- Selecting if jump or not
    bm_cp : binary_mux port map(
		sel => PCSrc,
		output_signal => PC_tmp,
		A => PC, 
		B => PC_target
	);

	-- Sent to the pipeline with the instruction
	PCP4_tmp <= (PC_tmp + 4);
    IR1_instance : resettable_register port map(clk => clk, btnC => btnC, I => RD_tmp, Q => IR1);
    IR1_PC_instance : resettable_register port map(clk => clk, btnC => btnC, I => PC_tmp, Q => IR1_PC);
    PCP4_instance : resettable_register port map(clk => clk, btnC => btnC, I => PCP4_tmp, Q => IR1_PCP4); 
end Behavioral;
