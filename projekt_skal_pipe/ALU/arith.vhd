library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--------------------------------------------------------------------------------
-- Arith
-- Description:
-- * Arith unit 

entity arith is
    Port ( A, B : in  std_logic_vector(31 downto 0);
           Sub   : in  std_logic;
           S     : out std_logic_vector(31 downto 0);
           V, C  : out std_logic
           );
end arith;

architecture Behavioral of arith is
    -- Declaration of the 32 full adder instances
    component adder is
        Port ( A, B : in  std_logic_vector(31 downto 0);
                Cin   : in  std_logic;
                S     : out std_logic_vector(31 downto 0);
                V, C  : out std_logic
            );
    end component;
    
    -- Signal declarations for connecting the full adders
    signal tmpB : std_logic_vector(31 downto 0);
begin
    meow: for i in 0 to 31 generate
       tmpB(i) <= B(i) xor Sub;
    end generate meow;
    adder_instance: adder port map (A => A, B => tmpB, Cin => Sub, S => S, V => V, C => C);
end Behavioral;
