
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
--------------------------------------------------------------------------------
-- Extend unit
-- Description:
-- * Extends number based on instruction
entity extend is   
    port
    (
        ImmSrc : in std_logic_vector(1 downto 0);
        input_signal_extend : in std_logic_vector(20 downto 0);
        output_signal_extend : out std_logic_vector(31 downto 0) 
    );
end extend;

architecture behavioral of extend is
    signal I_instruction_tmp : std_logic_vector(31 downto 0);
    signal J_instruction_tmp : std_logic_vector(31 downto 0);
    begin
        I_instruction_tmp <= (31 downto 11 => input_signal_extend(10)) & input_signal_extend(10 downto 0);
        J_instruction_tmp <= (31 downto 21 => input_signal_extend(20)) & input_signal_extend;
        with ImmSrc select
            output_signal_extend <= I_instruction_tmp when "00",
                                    J_instruction_tmp when "01",
                                    x"00000000" when others;
end behavioral;
