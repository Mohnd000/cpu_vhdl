library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
--------------------------------------------------------------------------------
-- Branch logic
-- Description:
-- * Calculate branch logic 
entity branch_logic is   
    port
    (
        Z : in std_logic;
        branch_sel : in std_logic_vector(2 downto 0);
        and_out : out std_logic 
    );
end branch_logic;

architecture behavioral of branch_logic is
    begin
        process(branch_sel, Z)
        begin
            if (branch_sel = "001" and Z ='1') or (branch_sel = "010" and Z = '0') then
                and_out <= '1';
            else 
                and_out <= '0';
            end if;
        end process;
end behavioral;
