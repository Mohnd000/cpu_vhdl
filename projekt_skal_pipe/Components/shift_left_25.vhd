library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--------------------------------------------------------------------------------
-- shift left 25 
-- Description:
-- * shifts a 26 input to 28
entity shift_left_25 is
    port (
        input_signal: in std_logic_vector(25 downto 0);
        output_signal: out std_logic_vector(27 downto 0)
    );
end shift_left_25;

architecture Behavioral of shift_left_25 is
    begin
        output_signal <= input_signal & "00";
end Behavioral;
