library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;



use ieee.std_logic_unsigned.all;


entity pipeCPU_tb is
end pipeCPU_tb;

architecture sim of pipeCPU_tb is
	-- vcom "+acc" ../pipeCPU.vhd ../uMem.vhd ../pMem.vhd
	-- vcom "+acc" ../pipeCPU_tb.vhd
	-- vsim pipeCPU_tb
component pipeCPU is
	port (
		clk : in std_logic;
		btnC : in std_logic;   -- reset button, active high
		A2 : in std_logic_vector(31 downto 0);
		D2 : out std_logic_vector(31 downto 0);
		A3 : in std_logic_vector(31 downto 0);
		D3 : in std_logic_vector(31 downto 0);
		dbg_reg_addr : in std_logic_vector(31 downto 0);
		dbg_reg : out std_logic_vector(31 downto 0);
		dbg_mem_addr : in std_logic_vector(31 downto 0);
		dbg_mem : out std_logic_vector(31 downto 0)

		);
end component;

	signal clk : std_logic;
	signal rst : std_logic;
	signal dbg_reg_addr, dbg_reg, dbg_mem_addr, dbg_mem, A2, D2 , A3, D3: std_logic_vector(31 downto 0);

	constant clk_period : time := 10 ns;
begin

	process(clk, rst)
	begin
		if rst = '1' or A2 = x"00000009" then
			A2 <=  (others => '0'); 
		elsif rising_edge(clk)  then
			A2 <= A2 + 1;
		end if;
	end process;

	U0 : pipeCPU port map(
		clk => clk,
		 btnC => rst,
		A2 => A2,
		D2 => D2,
		A3 => A3,
		D3 => D3,
		dbg_reg_addr => dbg_reg_addr,
		dbg_reg => dbg_reg,
		dbg_mem_addr => dbg_mem_addr,
		dbg_mem => dbg_mem
	);
	
	clk_process : process
	begin
		clk <= '0';
		wait for clk_period/2;
		clk <= '1';
		wait for clk_period/2;
	end process;

	dbg_reg_addr <= x"0000001C";
	dbg_mem_addr <= x"0000000A";

	rst <= '1', '0' after 25 ns;

	
	
end architecture;
-- process
-- 	begin

-- 		rst <= '1';
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		rst <= '0';
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		dbg_reg_addr <= x"00000001";
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		dbg_mem_addr <= x"00000001";
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
		
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		dbg_reg_addr <= x"00000004";
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;

-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		clk <= '1';
-- 		wait for 10 ns;
-- 		clk <= '0';
-- 		wait for 10 ns;
		
-- 		wait; 
-- 	end process;