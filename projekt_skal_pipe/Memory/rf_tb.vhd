library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use ieee.std_logic_unsigned.all;

entity rf_tb is
end rf_tb;

architecture sim of rf_tb is
    component register_file is   
        port
        (
            clk : in std_logic;
            btnC : in std_logic;  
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


    component uMem is
        port (
            clk: in std_logic;
            btnC: in std_logic;
            WE : in std_logic;
            A1 : in std_logic_vector(31 downto 0);
            A2 : in std_logic_vector(31 downto 0);
            WD : in std_logic_vector(31 downto 0);
            D1 : out std_logic_vector(31 downto 0);
            D2 : out std_logic_vector(31 downto 0);
            dbg_mem_addr : in std_logic_vector(31 downto 0);
            dbg_mem : out std_logic_vector(31 downto 0)
        );
    end component;


    signal clk :  std_logic;
    signal rst :  std_logic;
    signal A1 :  std_logic_vector(4 downto 0);
    signal A2 :  std_logic_vector(4 downto 0); 
    signal A3 :  std_logic_vector(4 downto 0);
    signal WD3 :  std_logic_vector(31 downto 0); 
    signal WE3 :  std_logic;
    signal D1 :  std_logic_vector(31 downto 0);
    signal D2 :  std_logic_vector(31 downto 0);
    signal dbg_reg_addr :  std_logic_vector(31 downto 0);
    signal dbg_reg :  std_logic_vector(31 downto 0);
begin

	-- rf : register_file port map(
	-- 	clk => clk, 
	-- 	btnC => rst, 
	-- 	A1 => A1, 
	-- 	A2 => A2, 
	-- 	A3 => A3, 
	-- 	WD3 => WD3, 
	-- 	WE3 => WE3, 
	-- 	D1 => D1, 
	-- 	D2 => D2, 
	-- 	dbg_reg_addr => dbg_reg_addr,
	-- 	dbg_reg => dbg_reg
	-- );

    dm : uMem port map(
		clk => clk, 
		btnC => rst,
        WE => '1', 
		A1 => x"00000000", 
		A2 => x"00000008", 
		WD => x"00000002", 
		D1 => D1, 
		D2 => D2, 
		dbg_mem_addr => dbg_reg_addr,
		dbg_mem => dbg_reg
	);


    process
    begin
    rst <= '1';
    clk <= '0';
    wait for 10 ns;
    rst <= '0';
    
    
    --A1 <= "00010";
    --A3 <= "00010";
    --WD3 <= "00000000000000000000000000000101";
    --WE3 <= '1';
    clk <= '1';
    --dbg_reg_addr <= x"00000002";
    wait for 10 ns;
   -- WE3 <= '0';
    clk <= '0';
    wait for 10 ns;

    -- A1 <= "00010";
    -- A2 <= "00000";
    clk <= '1';
    wait for 10 ns;
    clk <= '0';
    wait for 10 ns;
    end process;
    
end architecture;
