library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

--------------------------------------------------------------------------------
-- ALU
-- Description:
-- * Does operations on two 32 bit numbers

entity alu is
    Port(  A, B : in  std_logic_vector(31 downto 0);
           OP_code   : in  std_logic_vector(2 downto 0);  
           S     : out std_logic_vector(31 downto 0);
           V, C, Z : out std_logic
        );
end alu;

architecture Behavioral of alu is
    component arith is
        Port ( A, B : in  std_logic_vector(31 downto 0);
               Sub   : in  std_logic;
               S     : out std_logic_vector(31 downto 0);
               V, C  : out std_logic
               );
    end component;

    signal arithS_add, arithS_sub, S_tmp, slt_tmp : STD_LOGIC_VECTOR(31 downto 0);
    signal arith_mul : std_logic_vector(63 downto 0);
begin
    arith_add_instance : arith port map(A => A , B => B, Sub => '0', S => arithS_add, V => V, C => C);
    arith_sub_instance : arith port map(A => A , B => B, Sub => '1', S => arithS_sub, V => V, C => C);
    z <= '1' when S_tmp = x"00000000" else '0';
    slt_tmp <= x"00000001" when arithS_sub(31) = '0' else x"00000000";
    arith_mul <= std_logic_vector(unsigned(A) * unsigned(B));
    S <= S_tmp;
    with OP_code select
                     S_tmp <= arithS_add when "010",
                     arithS_sub when "110",
		     slt_tmp when "011",
                     A and B when "000",
                     A or B when "001",
                     A xor B when "111",
                     A nor B when "101",
                     arith_mul(31 downto 0) when "100",                  
                    (others => '0') when others;

end Behavioral;
