
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
--------------------------------------------------------------------------------
-- shift left
-- Description:
-- * shifts a 32 input to 32 
entity shift_left is   
    port
    (
        input_signal : in std_logic_vector(31 downto 0);
        output_signal : out std_logic_vector(31 downto 0)
    );
end shift_left;

architecture behavioral of shift_left is
    begin
    output_signal <= input_signal(29 downto 0) & "00";
end behavioral;
