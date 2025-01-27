library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
--------------------------------------------------------------------------------
-- Penta mux
-- Description:
-- * 5 input mux 

entity penta_mux is   
    port
    (
        sel : in std_logic_vector(2 downto 0);
        output_signal : out std_logic_vector(31 downto 0);
        A : in std_logic_vector(31 downto 0);
        B : in std_logic_vector(31 downto 0);
        C : in std_logic_vector(31 downto 0);
        D : in std_logic_vector(31 downto 0);
        E : in std_logic_vector(31 downto 0)
    );
end penta_mux;

architecture behavioral of penta_mux is
    begin
        with sel select
            output_signal <= A when "010", --Add 
                             B when "000", -- And 
                             C when "001", --OR
                             D when "110", --SUB -- it was xor
                             E when "101", --nor
                             
                             (others => '0') when others;
end behavioral;
