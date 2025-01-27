library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--------------------------------------------------------------------------------
-- 32 bit register
-- Description:
-- * 32 bit register
entity resettable_register is
    port(
        clk: in std_logic;
        btnC: in std_logic;
        I: in std_logic_vector(31 downto 0);
        Q: out std_logic_vector(31 downto 0)
        );
end resettable_register;

architecture Behavioral of resettable_register is
begin
    process(clk, btnC) begin
        if btnC = '1' then
            Q <= x"00000000";
        elsif rising_edge(clk) then
            Q <= I;
        end if;
   end process;
end Behavioral;
