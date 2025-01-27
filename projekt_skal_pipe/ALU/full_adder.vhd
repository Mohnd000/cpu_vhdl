library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--------------------------------------------------------------------------------
-- Full adder
-- Description:
-- * One bit adder 
entity full_adder is
    Port ( A, B, Cin : in  std_logic;
           S, Cout    : out std_logic
           );
end full_adder;

architecture Behavioral of full_adder is
begin
    S <= A xor B xor Cin;    -- Sum output
    Cout <= (A and B) or (B and Cin) or (Cin and A);    -- Carry out
end Behavioral;
