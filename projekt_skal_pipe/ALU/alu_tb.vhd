library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use ieee.std_logic_unsigned.all;

entity alu_tb is
end alu_tb;

architecture sim of alu_tb is
    component alu is
        Port ( A, B : in  std_logic_vector(31 downto 0);
               OP_code   : in  std_logic_vector(2 downto 0);  
               S     : out std_logic_vector(31 downto 0);
               V, C : out std_logic
               );
    end component;

	signal A, B, S : std_logic_vector(31 downto 0);
    signal OP_code   :  std_logic_vector(2 downto 0);  
	signal V, C : std_logic;
begin

    alu_instance : alu port map(A => A, B => B, OP_code => OP_code, S => S, V => V, C => C);

    process
    begin
    
    A <= x"F0000000";
    B <= x"F0000000";
    
    OP_code <= "110"; 
    wait for 40 ns;
    end process;
    
end architecture;
