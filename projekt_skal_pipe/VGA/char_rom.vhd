----------------------------------------------------------------------------------------------------------------------------------------------------------------
-- CHAR_ROM
-- Description:
-- * This is just a single-port ROM, that contains the images of all characters
-- * Taken from lab 4

-- library declaration
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;            -- basic IEEE library
use IEEE.NUMERIC_STD.ALL;               -- IEEE library for the unsigned type


-- entity
entity char_rom is
	port (
		clk      : in std_logic;
		addr     : in unsigned(10 downto 0);
		data     : out std_logic_vector(11 downto 0));
end char_rom;


-- architecture
architecture Behavioral of char_rom is
						-- this was 2047
	type rom_t is array (0 to 2047) of std_logic_vector(11 downto 0);
	signal rom_data : rom_t;

begin

	-- Read from the ROM:
	process(clk)
	begin
		if rising_edge(clk) then
			data <= rom_data(to_integer(addr));
		end if;
	end process;
	
	rom_data <= (
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",  -- Sky -0
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",  
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD", 
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",  
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD", 
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",
		
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",  -- PIPES HEAD
		x"000",x"000",x"000",x"000",x"000",x"000",x"000",x"000",
		x"000",x"0F5",x"FE8",x"0F5",x"0F5",x"0F5",x"0F0",x"000",
		x"000",x"0F5",x"FE8",x"0F5",x"0F5",x"0F0",x"0F0",x"000",
		x"000",x"000",x"000",x"000",x"000",x"000",x"000",x"000",
		x"5CD",x"000",x"0F5",x"0F5",x"0F5",x"0F5",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",  -- PIPES TAIL
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",  -- PIPES HEAD UPSIDEDOWN
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"0F5",x"0F5",x"0F5",x"000",x"5CD",
		x"000",x"000",x"000",x"000",x"000",x"000",x"000",x"000",
		x"000",x"0F5",x"FE8",x"0F5",x"0F5",x"0F0",x"0F0",x"000",
		x"000",x"0F5",x"FE8",x"0F5",x"0F5",x"0F5",x"0F0",x"000",
		x"000",x"000",x"000",x"000",x"000",x"000",x"000",x"000",
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",
		
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",  -- PIPES TAIL AGAIN
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		x"5CD",x"000",x"0F5",x"FE8",x"0F5",x"0F0",x"000",x"5CD",
		
		x"069",x"069",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",  -- E
		x"069",x"069",x"069",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",
		x"069",x"069",x"069",x"069",x"5CD",x"5CD",x"5CD",x"5CD",
		x"069",x"069",x"069",x"069",x"069",x"5CD",x"5CD",x"5CD",
		x"069",x"069",x"069",x"069",x"5CD",x"5CD",x"5CD",x"5CD",
		x"069",x"069",x"069",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",
		x"069",x"069",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",
		x"069",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",
		
		x"000",x"000",x"000",x"000",x"000",x"000",x"000",x"FFF",  -- F
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"000",x"000",x"000",x"000",x"000",x"FFF",x"FFF",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- G
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- H
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- I
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- J
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- K
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- L
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- M
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- N
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- O
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- P
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- Q
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- R
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- S
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- T
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- U
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- V
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",  -- W
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",  -- Sky again
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",  
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD", 
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",  
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD", 
		x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",x"5CD",
		
		x"FFF",x"0F0",x"0F0",x"FFF",x"FFF",x"0F0",x"0F0",x"FFF",  -- Y
		x"FFF",x"0F0",x"0F0",x"FFF",x"FFF",x"0F0",x"0F0",x"FFF",
		x"FFF",x"0F0",x"0F0",x"FFF",x"FFF",x"0F0",x"0F0",x"FFF",
		x"FFF",x"FFF",x"0F0",x"0F0",x"0F0",x"0F0",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"0F0",x"0F0",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"0F0",x"0F0",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"0F0",x"0F0",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"00F",x"00F",x"00F",x"00F",x"00F",x"00F",x"00F",x"FFF",  -- Z
		x"FFF",x"FFF",x"FFF",x"FFF",x"00F",x"00F",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"00F",x"00F",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"00F",x"00F",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"00F",x"00F",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"00F",x"00F",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"00F",x"00F",x"00F",x"00F",x"00F",x"00F",x"00F",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"000",x"FFF",x"FFF",x"FFF",x"FFF",  -- Å
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"000",x"000",x"000",x"000",x"000",x"FFF",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"000",x"000",x"FFF",
		x"000",x"000",x"000",x"000",x"000",x"000",x"000",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"000",x"000",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"000",x"000",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"000",x"FFF",x"000",x"FFF",x"FFF",x"FFF",  -- Ä
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"000",x"000",x"000",x"000",x"000",x"FFF",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"000",x"000",x"FFF",
		x"000",x"000",x"000",x"000",x"000",x"000",x"000",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"000",x"000",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"000",x"000",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"000",x"FFF",x"000",x"FFF",x"FFF",x"FFF",  -- Ö
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"000",x"000",x"000",x"000",x"000",x"FFF",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"000",x"000",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"000",x"000",x"FFF",
		x"000",x"000",x"FFF",x"FFF",x"FFF",x"000",x"000",x"FFF",
		x"FFF",x"000",x"000",x"000",x"000",x"000",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",x"FFF",
		
		x"5CD",x"5CD",x"000",x"000",x"000",x"000",x"5CD",x"5CD", -- PACMAN CURSOR
		x"5CD",x"000",x"FF0",x"FF0",x"FFF",x"FFF",x"000",x"5CD",
		x"000",x"FF0",x"FF0",x"FF0",x"FFF",x"099",x"000",x"5CD",
		x"FF0",x"F0F",x"F0F",x"FF0",x"FF0",x"000",x"000",x"5CD",
		x"000",x"F0F",x"000",x"FF0",x"FF0",x"F00",x"F00",x"000",
		x"5CD",x"000",x"FF0",x"FF0",x"FF0",x"F00",x"000",x"5CD",
		x"5CD",x"000",x"FF0",x"FD4",x"FD4",x"000",x"5CD",x"5CD",
		x"5CD",x"5CD",x"000",x"000",x"000",x"5CD",x"5CD",x"5CD"
	);
	
end Behavioral;

