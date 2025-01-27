library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
--------------------------------------------------------------------------------
-- Quadra mux
-- Description:
-- * 4 input mux 
entity quad_mux is   
    port
    (
        sel : in std_logic_vector(1 downto 0);
        output_signal : out std_logic_vector(31 downto 0);
        A : in std_logic_vector(31 downto 0);
        B : in std_logic_vector(31 downto 0);
        C : in std_logic_vector(31 downto 0);
        D : in std_logic_vector(31 downto 0)
    );
end quad_mux;

architecture behavioral of quad_mux is
    begin
        with sel select
            output_signal <= A when "00",
                             B when "01",
                             C when "10",
                             D when "11",
                             (others => '0') when others;
end behavioral;
