library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use ieee.std_logic_unsigned.all;

entity cu_tb is
end cu_tb;

architecture sim of cu_tb is
    component ControlUnit is
        port(
            Opcode: in std_logic_vector(5 downto 0);
            funct6: in std_logic_vector(5 downto 0);
            RegWrite, MemWrite, Jump, Branch, ALUSource: out std_logic;
            ResultSource , ImmSource: out std_logic_vector(1 downto 0);
            ALUControl : out std_logic_vector(2 downto 0)
            );
    end component;

    signal Opcode:  std_logic_vector(5 downto 0);
    signal funct6:  std_logic_vector(5 downto 0);
    signal RegWrite, MemWrite, Jump, Branch, ALUSource: std_logic;
    signal ResultSource , ImmSource:  std_logic_vector(1 downto 0);
    signal ALUControl : std_logic_vector(2 downto 0);
begin

	cu_instance : ControlUnit port map(
        Opcode => Opcode,
        funct6 => funct6,
        RegWrite => RegWrite,
        MemWrite => MemWrite, 
        Jump => Jump, 
        Branch => Branch, 
        ALUSource => ALUSource,
        ResultSource => ResultSource, 
        ImmSource => ImmSource, 
        ALUControl => ALUControl
       );

    process
    begin
    
        Opcode <= "001000";
        funct6 <= "000000";
        wait for 20 ns;

        Opcode <= "000000";
        funct6 <= "000000";
        wait for 20 ns;

        Opcode <= "000000";
        funct6 <= "100000";
        wait for 20 ns;

        Opcode <= "000000";
        funct6 <= "000000";
        wait for 20 ns;

        Opcode <= "110000";
        funct6 <= "000000";
        wait for 20 ns;

    end process;
    
end architecture;
