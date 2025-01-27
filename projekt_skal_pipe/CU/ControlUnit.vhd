library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

--------------------------------------------------------------------------------
-- Control unit 
-- Description:
-- * Send out signals based on instruction to control the CPU

entity ControlUnit is
	port(
        Opcode: in std_logic_vector(5 downto 0);
        funct6: in std_logic_vector(5 downto 0);
        RegWrite : out std_logic; 
        ResultSource : out std_logic_vector(1 downto 0);
        MemWrite : out std_logic;
        Jump     : out std_logic; 
        Branch   : out std_logic_vector(2 downto 0); 
        ALUControl : out std_logic_vector(2 downto 0);
        ALUSource: out std_logic;
        ImmSource: out std_logic_vector(1 downto 0)
        );
end ControlUnit;

architecture Behavioral of ControlUnit is
    begin
    process(Opcode,funct6)
        begin
            case Opcode is 
                when "000000" =>
                -- ADD : 000000 xxxxx xxxxx xxxxx 10000000000
                    if funct6 = "100000" then
                        RegWrite <= '1';
                        ResultSource <= "00";  
                        MemWrite <= '0';
                        Jump <= '0';

                        Branch <= "000";
                        ALUControl <= "010";
                        ALUSource <= '0';
                        ImmSource <= "00"; --this is send to extention based on negative or positive

                    --SUB : 000000 xxxxx xxxxx xxxxx 10001000000
                    elsif funct6 = "100010" then
                        RegWrite <= '1';
                        ResultSource <= "00";  
                        MemWrite <= '0';
                        Jump <= '0';

                        Branch <= "000";
                        ALUControl <= "110";
                        ALUSource <= '0';
                        ImmSource <= "00"; 

                    --AND : 000000 xxxxx xxxxx xxxxx 10010000000
                    elsif funct6 = "100100" then
                        RegWrite <= '1';
                        ResultSource <= "00";  
                        MemWrite <= '0';
                        Jump <= '0';

                         Branch <= "000";
                        ALUControl <= "000";
                        ALUSource <= '0';
                        ImmSource <= "00"; 
                        
                    --OR : 000000 xxxxx xxxxx xxxxx 10010100000
                    elsif funct6 = "100101" then
                        RegWrite <= '1';
                        ResultSource <= "00";  
                        MemWrite <= '0';
                        Jump <= '0';

                         Branch <= "000";
                        ALUControl <= "001";
                        ALUSource <= '0';
                        ImmSource <= "00"; 

                    --MUL : 000000 xxxxx xxxxx xxxxx 11110000000
                    elsif funct6 = "111100" then
                        RegWrite <= '1';
                        ResultSource <= "00";  
                        MemWrite <= '0';
                        Jump <= '0';

                         Branch <= "000";
                        ALUControl <= "100";
                        ALUSource <= '0';
                        ImmSource <= "00"; 
                    
                    --SLT : 000000 xxxxx xxxxx xxxxx 11111000000
                    elsif funct6 = "111110" then
                        RegWrite <= '1';
                        ResultSource <= "00";  
                        MemWrite <= '0';
                        Jump <= '0';
    
                        Branch <= "000";
                        ALUControl <= "011";
                        ALUSource <= '0';
                        ImmSource <= "00"; 

                    --LOAD : 000000 xxxxx xxxxx xxxxx 11111100000
                    elsif funct6 = "111111" then
                            RegWrite <= '1';
                            ResultSource <= "01";  
                            MemWrite <= '0';
                            Jump <= '0';

                             Branch <= "000";
                            ALUControl <= "010";
                            ALUSource <= '0';
                            ImmSource <= "00"; 

                    --Default 
                    else 
                        RegWrite <= '0';
                        ResultSource <= "00";  
                        MemWrite <= '0';
                        Jump <= '0';

                         Branch <= "000";
                        ALUControl <= "000";
                        ALUSource <= '0';
                        ImmSource <= "00"; 

                    end if;

                --ADDI : 001000 xxxxx xxxxx xxxxx 00000000000
                when "001000" =>
                    RegWrite <= '1';
                    ResultSource <= "00";  
                    MemWrite <= '0';
                    Jump <= '0';

                     Branch <= "000";
                    ALUControl <= "010";
                    ALUSource <= '1';
                    ImmSource <= "00"; 

                --SUBI : 110000 xxxxx xxxxx xxxxx 00000000000
                when "110000" =>
                    RegWrite <= '1';
                    ResultSource <= "00";  
                    MemWrite <= '0';
                    Jump <= '0';

                     Branch <= "000";
                    ALUControl <= "110";
                    ALUSource <= '1';
                    ImmSource <= "00"; 

                --MULI : 111000 xxxxx xxxxx xxxxx 00000000000
                when "111000" =>
                    RegWrite <= '1';
                    ResultSource <= "00";  
                    MemWrite <= '0';
                    Jump <= '0';

                     Branch <= "000";
                    ALUControl <= "100";
                    ALUSource <= '1';
                    ImmSource <= "00"; 

                --LOADI : 100011 xxxxx xxxxx xxxxx 00000000000
                when "100011" =>
                    RegWrite <= '1';
                    ResultSource <= "01";  
                    MemWrite <= '0';
                    Jump <= '0';

                     Branch <= "000";
                    ALUControl <= "010";
                    ALUSource <= '1';
                    ImmSource <= "00"; 
                
                --SLTI : 000111 xxxxx xxxxx xxxxx 00000000000
                when "000111" =>
                    RegWrite <= '1';
                    ResultSource <= "00";  
                    MemWrite <= '0';
                    Jump <= '0';

                     Branch <= "000";
                    ALUControl <= "011";
                    ALUSource <= '1';
                    ImmSource <= "00"; 

                --SW : 101011 xxxxx xxxxx xxxxx 00000000000   
                when "101011" =>
                    RegWrite <= '0';
                    ResultSource <= "00";  
                    MemWrite <= '1';
                    Jump <= '0';

                     Branch <= "000";
                    ALUControl <= "010";
                    ALUSource <= '1';
                    ImmSource <= "00"; 
            
                --BEQ : 000100 xxxxx xxxxx xxxxx 00000000000   
                when "000100" =>
                    RegWrite <= '0';
                    ResultSource <= "00";  
                    MemWrite <= '0';
                    Jump <= '0';

                    Branch <= "001";
                    ALUControl <= "110"; --110
                    ALUSource <= '0';
                    ImmSource <= "00"; 

                --BNE : 000101 xxxxx xxxxx xxxxx 00000000000   
                when "000101" =>
                    RegWrite <= '0';
                    ResultSource <= "00"; 
                    MemWrite <= '0';
                    Jump <= '0';

                    Branch <= "010";
                    ALUControl <= "110";
                    ALUSource <= '0';
                    ImmSource <= "00"; 

                
                --J : 000010 xxxxx xxxxx xxxxx 00000000000
                when "000010" =>
                    RegWrite <= '0';
                    ResultSource <= "00";  
                    MemWrite <= '0';
                    Jump <= '1';

                     Branch <= "000";
                    ALUControl <= "000";
                    ALUSource <= '0';
                    ImmSource <= "01"; 

                --Default    
                when others =>
                    RegWrite <= '0';
                    ResultSource <= "00";  
                    MemWrite <= '0';
                    Jump <= '0';

                     Branch <= "000";
                    ALUControl <= "000";
                    ALUSource <= '0';
                    ImmSource <= "00"; 
            end case;
    end process;
end Behavioral;





