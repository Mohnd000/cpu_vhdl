library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--------------------------------------------------------------------------------
-- 1 bit register
-- Description:
-- * 1 bit register

entity resettable_register_1 is
    port(
        clk: in std_logic;
        btnC: in std_logic;
        I: in std_logic;
        Q: out std_logic
        );
end resettable_register_1;

architecture Behavioral of resettable_register_1 is
begin
    process(clk, btnC) begin
        if btnC = '1' then
            Q <= '0';
        elsif rising_edge(clk) then
            Q <= I;
        end if;
   end process;
end Behavioral;
