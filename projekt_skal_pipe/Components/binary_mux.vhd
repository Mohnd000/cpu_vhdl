library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
--------------------------------------------------------------------------------
-- Binary mux
-- Description:
-- * binary mux 

entity binary_mux is   
    port
    (
        sel : in std_logic;
        output_signal : out std_logic_vector(31 downto 0);
        A : in std_logic_vector(31 downto 0); 
        B : in std_logic_vector(31 downto 0)
        
    );
end binary_mux;

architecture behavioral of binary_mux is
    begin
        with sel select
            output_signal <= A when '0',
                             B when '1',
                            (others => '0') when others;
end behavioral;
