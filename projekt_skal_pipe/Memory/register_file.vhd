library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;
--------------------------------------------------------------------------------
-- Register file
-- Description:
-- * General 32 register file with 4 inputs and 2 outputs
entity register_file is   
    port
    (
		clk : in std_logic;
		btnC : in std_logic;
        A1 : in std_logic_vector(4 downto 0);
        A2 : in std_logic_vector(4 downto 0);
        A3 : in std_logic_vector(4 downto 0);
        WD3 : in std_logic_vector(31 downto 0);
        WE3 : in std_logic;
        D1 : out std_logic_vector(31 downto 0);
        D2 : out std_logic_vector(31 downto 0);
        dbg_reg_addr : in std_logic_vector(31 downto 0);
		dbg_reg : out std_logic_vector(31 downto 0)
    );
end register_file;

architecture behavioral of register_file is
    type registerFile is array(0 to 31) of std_logic_vector(31 downto 0);
    signal registers : registerFile;

    begin
        process(clk, btnC)
        begin
            if btnC = '1' then
              registers <= (others => (others => '0'));

            elsif rising_edge(clk) then
                    if WE3 = '1' then
                        registers(conv_integer(A3)) <= WD3;
                    end if;
                end if;
        end process;

        D1 <= X"00000000" when A1 = "00000" else registers(conv_integer(A1));
        D2 <= X"00000000" when A2 = "00000" else registers(conv_integer(A2));
        dbg_reg <= registers(conv_integer(dbg_reg_addr));
end behavioral;