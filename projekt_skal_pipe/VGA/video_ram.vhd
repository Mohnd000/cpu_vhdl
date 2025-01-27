
-- library declaration
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;            -- basic IEEE library
use IEEE.NUMERIC_STD.ALL;               -- IEEE library for the unsigned type

-----------------------------------------------------------------------------
-- CHAR_ROM
-- Description:
-- * Taken from lab 4, but we used two ports instead of one

-- entity
entity VIDEO_RAM is
	port (
		clk      ,btnC, r_in : in std_logic;
		-- port 1
		we1       : in std_logic;
		data_in1  : in std_logic_vector(7 downto 0);
		data_out1 : out std_logic_vector(7 downto 0);
		addr1     : in unsigned(10 downto 0);
		-- port 2
		we2       : in std_logic;
		data_in2  : in std_logic_vector(7 downto 0);
		data_out2 : out std_logic_vector(7 downto 0);
		addr2     : in unsigned(10 downto 0);
    addr3     : in unsigned(10 downto 0);
    A2        : in std_logic_vector(31 downto 0)
    );

end VIDEO_RAM;


-- architecture
architecture Behavioral of VIDEO_RAM is
	-- video RAM type
	type ram_t is array (0 to 2047) of std_logic_vector(7 downto 0);

          shared variable VideoRAM : ram_t := (others => (others => '0'));

begin
  process(clk)
  begin

    if rising_edge(clk) then
      if(btnC = '1' ) or (r_in = '1') then

 
        meow: for i in 0 to 299 loop
          case i is
            when 47 => VideoRAM(i)     := "00011111";
            when others => VideoRAM(i) := "00000000";
            end case;
        end loop meow;
      
     elsif (we1 = '1') then
          
          VideoRAM(to_integer(addr1)) := data_in1;
      elsif (we2 = '1') then
          VideoRAM(to_integer(addr3)) := data_in2;
      end if;
    end if;
  end process;
	
  process(clk)
  begin
    if rising_edge(clk) then
    
      data_out2 <= VideoRAM(to_integer(addr2));
    
     
    end if;
  end process;

end Behavioral;
