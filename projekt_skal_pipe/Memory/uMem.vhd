library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;

--------------------------------------------------------------------------------
-- Data memory
-- Description:
-- * A 3 ports data memory, with synchronise writing and asynchronise reading

entity uMem is
    port (
        clk: in std_logic;
        btnC: in std_logic;
        WE : in std_logic;
        A1 : in std_logic_vector(31 downto 0);
        A2 : in std_logic_vector(31 downto 0);
        WD : in std_logic_vector(31 downto 0);
        D1 : out std_logic_vector(31 downto 0);
        D2 : out std_logic_vector(31 downto 0);
        A3 : in std_logic_vector(31 downto 0);
        D3 : in std_logic_vector(31 downto 0);
        dbg_mem_addr : in std_logic_vector(31 downto 0);
		dbg_mem : out std_logic_vector(31 downto 0)
    );
end entity uMem;

architecture Behavioral of uMem is
    
    type uMem_type is array(0 to 1023) of std_logic_vector(31 downto 0);
    signal uMem_array : uMem_type;
    begin

        process(clk)
            begin
                if rising_edge(clk) then
                    if WE = '1' and A1(31) = '0' then
                        uMem_array(conv_integer(A1(10 downto 0))) <= WD;
                    elsif WE = '0' then
                        uMem_array(conv_integer(A3(10 downto 0))) <= D3;
                    end if;

                end if;
        end process;
        
        D1 <= uMem_array(conv_integer(A1(9 downto 0)));
        D2 <= uMem_array(conv_integer(A2(9 downto 0)));
        dbg_mem <= uMem_array(conv_integer(dbg_mem_addr(10 downto 0)));
end Behavioral;