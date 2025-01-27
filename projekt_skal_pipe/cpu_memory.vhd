library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use ieee.std_logic_unsigned.all;

------------------------------------------------------------------------------------------------
-- CPU_memory
-- Description:
-- * The stage where we either write to data memory, get value from data memory, forward from last stage to next
-- * or sending the ALU result back

entity cpu_memory is
    Port(
            clk, btnC      : in std_logic;
            IR3_cu         : in std_logic_vector(31 downto 0);
            ALU_result     : in std_logic_vector(31 downto 0);
            A2             : in std_logic_vector(31 downto 0);
            A3             : in std_logic_vector(31 downto 0);
            D3             : in std_logic_vector(31 downto 0);
            IR3_write_data : in std_logic_vector(31 downto 0);
            IR3            : in std_logic_vector(31 downto 0);
            IR3_PCP4       : in std_logic_vector(31 downto 0);
            dbg_mem_addr   : in std_logic_vector(31 downto 0);
            Forward_wb     : in std_logic;
            ALU_result_exe : out std_logic_vector(31 downto 0);
            ALU_result_wb  : out std_logic_vector(31 downto 0);
            IR4_PCP4       : out std_logic_vector(31 downto 0);
			dbg_mem        : out std_logic_vector(31 downto 0);
            IR4_cu         : out std_logic_vector(31 downto 0);
            IR4            : out std_logic_vector(31 downto 0);
            D1             : out std_logic_vector(31 downto 0);
            D2             : out std_logic_vector(31 downto 0)
        );
end cpu_memory;

architecture Behavioral of cpu_memory is

	component resettable_register is
		port(
			clk: in std_logic;
			btnC: in std_logic;
			I: in std_logic_vector(31 downto 0);
			Q: out std_logic_vector(31 downto 0)
			);
	end component;

	component uMem is
		port (
			clk: in std_logic;
			btnC: in std_logic;
			WE : in std_logic;
			A1 : in std_logic_vector(31 downto 0);
			A2 : in std_logic_vector(31 downto 0);
			WD : in std_logic_vector(31 downto 0);
			D1 : out std_logic_vector(31 downto 0);
			D2 : out std_logic_vector(31 downto 0);
            A3 : in std_logic_vector(31 downto 0);
            D3 : in std_logic_vector(31 downto 0);
			dbg_mem_addr : in std_logic_vector(31 downto 0);
			dbg_mem : out std_logic_vector(31 downto 0)
		);
	end component;

    signal IR3_cu_tmp   : std_logic_vector(31 downto 0);
	alias IR3_reg_write : std_logic is IR3_cu_tmp(31);
	alias IR3_result_source : std_logic_vector(1 downto 0) is IR3_cu_tmp(30 downto 29);
	alias IR3_mem_write : std_logic is IR3_cu_tmp(28);

    signal D1_tmp, IR4_cu_tmp : std_logic_vector(31 downto 0);

begin
    IR3_cu_tmp <= IR3_cu;
    -- Control signals and sending the unused forward
    IR4_cu_tmp(31) <= IR3_reg_write;
    IR4_cu_tmp(30 downto 29) <= IR3_result_source;
    IR4_cu_tmp(28 downto 0) <= (others => '0');
    IR4_cu_instance : resettable_register port map(clk => clk, btnC => btnC, I => IR4_cu_tmp, Q => IR4_cu);
    

    -- Getting and writing data to the data memory, the cpu uses A1 and WD. A3 and D3 are used for outside writing
	data_memory_instance : uMem port map(
        clk => clk, 
        btnC => btnC, 
        WE => IR3_mem_write, 
        A1 => ALU_result, 
        A2 => A2, 
        WD => IR3_write_data, 
        D1 => D1_tmp, 
        D2 => D2,
        A3 => A3,
        D3 => D3,
        dbg_mem_addr => dbg_mem_addr,
        dbg_mem => dbg_mem
    );
    
    ALU_result_exe <= ALU_result;
    
    -- sending rest to pipeline
    D1_instance : resettable_register port map(clk => clk, btnC => btnC, I => D1_tmp, Q => D1);
    IR4_PCP4_instance : resettable_register port map(clk => clk, btnC => btnC, I => IR3_PCP4, Q => IR4_PCP4);

    --Result_exe_instance : resettable_register port map(clk => clk, btnC => btnC, I => ALU_result, Q => ALU_result_exe);
    Result_wb_instance : resettable_register port map(clk => clk, btnC => btnC, I => ALU_result, Q => ALU_result_wb);

    IR4_instance : resettable_register port map(clk => clk, btnC => btnC, I => IR3, Q => IR4);

end Behavioral;
