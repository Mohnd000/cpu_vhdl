library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--------------------------------------------------------------------------------
-- Adder
-- Description:
-- * Creates 32 bit adders to add bits and calculate carry, overflow

entity adder is
    Port ( A, B : in  std_logic_vector(31 downto 0);
           Cin   : in  std_logic;
           S     : out std_logic_vector(31 downto 0);
           V, C  : out std_logic
           );
end adder;

architecture Behavioral of adder is
    -- Declaration of the 32 full adder instances
    component full_adder is
        Port ( A, B, Cin : in  std_logic;
               S, Cout    : out std_logic
               );
    end component;
    
    -- Signal declarations for connecting the full adders
    signal carry_outs : std_logic_vector(32 downto 0);
begin
    carry_outs(0) <= Cin;
    meow: for i in 0 to 31 generate
        full_adder_instance: full_adder port map(A(i), B(i), carry_outs(i), S(i), carry_outs(i+1));
    end generate meow;
    V <= carry_outs(31) xor carry_outs(30);
    C <= carry_outs(32);
end Behavioral;
