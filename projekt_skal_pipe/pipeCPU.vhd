library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use ieee.std_logic_unsigned.all;

------------------------------------------------------------------------------------------------
-- pipeCPU
-- Description:
-- * top level for cpu that connects ever stage together

entity pipeCPU is
	port(
		clk : in std_logic;
		btnC : in std_logic;
		A2 : in std_logic_vector(31 downto 0);
		D2 : out std_logic_vector(31 downto 0);
		A3 : in std_logic_vector(31 downto 0);
		D3 : in std_logic_vector(31 downto 0);
		dbg_reg_addr : in std_logic_vector(31 downto 0);
		dbg_reg : out std_logic_vector(31 downto 0);
		dbg_mem_addr : in std_logic_vector(31 downto 0);
		dbg_mem : out std_logic_vector(31 downto 0)
		);
end pipeCPU;

architecture func of pipeCPU is

	component cpu_fetch is
		Port(
				clk, btnC : in std_logic;
				PCSrc     : in std_logic;
				PC_Target : in std_logic_vector(31 downto 0);
				IR1       : out std_logic_vector(31 downto 0);
				IR1_PC    : out std_logic_vector(31 downto 0);
				IR1_PCP4  : out std_logic_vector(31 downto 0)
			);
	end component;	

	component cpu_decode is
		Port(
				clk, btnC    : in std_logic;
				RegWrite     : in std_logic;
				IR1          : in std_logic_vector(31 downto 0);
				RD           : in std_logic_vector(4 downto 0);
				Result       : in std_logic_vector(31 downto 0);
				IR1_PC       : in std_logic_vector(31 downto 0);
				IR1_PCP4     : in std_logic_vector(31 downto 0);
				D1           : out std_logic_vector(31 downto 0);
				D2           : out std_logic_vector(31 downto 0);
				IR2_cu       : out std_logic_vector(31 downto 0);
				IR2_PC       : out std_logic_vector(31 downto 0);
				IR2          : out std_logic_vector(31 downto 0);
				IR2_extend   : out std_logic_vector(31 downto 0);
				IR2_PCP4     : out std_logic_vector(31 downto 0);
				dbg_reg_addr : in std_logic_vector(31 downto 0);
				dbg_reg      : out std_logic_vector(31 downto 0)
			);
	end component;

	component cpu_execute is
		Port(
            clk, btnC      : in std_logic;
            Flush          : in std_logic;
            Forward_ra     : in std_logic_vector(1 downto 0);
            Forward_rb     : in std_logic_vector(1 downto 0);
            IR2_cu         : in std_logic_vector(31 downto 0);
            IR2            : in std_logic_vector(31 downto 0);
            D1             : in std_logic_vector(31 downto 0);
            D2             : in std_logic_vector(31 downto 0);
			Result         : in std_logic_vector(31 downto 0);
            IR2_PCP4       : in std_logic_vector(31 downto 0);
            IR2_PC         : in std_logic_vector(31 downto 0);
			IR2_extend     : in std_logic_vector(31 downto 0);
			Forward_jump   : in std_logic;
			MUX_result     : in std_logic;
			ALU_result_mem : in std_logic_vector(31 downto 0);
			IR3_cu         : out std_logic_vector(31 downto 0);
			PC_Target      : out std_logic_vector(31 downto 0);
			Write_data     : out std_logic_vector(31 downto 0);
			PCSrc          : out std_logic;
			ALU_result     : out std_logic_vector(31 downto 0);
			IR3			   : out std_logic_vector(31 downto 0);
            IR3_PCP4       : out std_logic_vector(31 downto 0)
        );
	end component;

	component cpu_memory is
		Port(
            clk, btnC      : in std_logic;
            IR3_cu         : in std_logic_vector(31 downto 0);
            ALU_result     : in std_logic_vector(31 downto 0);
            A2             : in std_logic_vector(31 downto 0);
			A3 			   : in std_logic_vector(31 downto 0);
			D3 			   : in std_logic_vector(31 downto 0);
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
	end component;

	component cpu_writeback is
		Port(
				clk, btnC      : in std_logic;
				ALU_result_exe : in std_logic_vector(31 downto 0);
				IR4_PCP4       : in std_logic_vector(31 downto 0);
				IR4_cu         : in std_logic_vector(31 downto 0);
				Forward_rd     : in std_logic_vector(4 downto 0);
				D1             : in std_logic_vector(31 downto 0);
				Forward_wb     : in std_logic;
				IR4_rd         : in std_logic_vector(4 downto 0);
				Reg_write      : out std_logic;
				Result         : out std_logic_vector(31 downto 0);
				RD         : out std_logic_vector(4 downto 0)
			);
	end component;
	
	component hazard_unit is
		Port(		
		
			IR1_ra : in std_logic_vector(4 downto 0);	
			IR1_rb : in std_logic_vector(4 downto 0);
			IR2_ra : in std_logic_vector(4 downto 0);
			IR2_rb : in std_logic_vector(4 downto 0);	
			IR2_rd : in std_logic_vector(4 downto 0);
			IR3_rd : in std_logic_vector(4 downto 0);
			IR4_rd : in std_logic_vector(4 downto 0);
			IR3_regwrite : in std_logic;
			IR4_regwrite : in std_logic;
			ResultSource : in std_logic_vector(1 downto 0);		
			PCSrc	     : in std_logic;
			Forward_ra_execute : out std_logic_vector(1 downto 0);
			Forward_rb_execute : out std_logic_vector(1 downto 0);
			Stall_fetch : out std_logic;
			Stall_decode : out std_logic;
			Flush_decode : out std_logic;
			Flush_execute : out std_logic
    		);
	end component;

	-- Fetch signals
	signal PCSrc_fetch : std_logic;
	signal PC_Target_fetch : std_logic_vector(31 downto 0);
	signal IR1_fetch : std_logic_vector(31 downto 0);
	signal IR1_PC_fetch : std_logic_vector(31 downto 0);
	signal IR1_PCP4_fetch : std_logic_vector(31 downto 0);

	-- Decode signals
	signal RegWrite_decode : std_logic;
	signal RD_decode : std_logic_vector(4 downto 0);
	signal Result_decode : std_logic_vector(31 downto 0);
	signal D1_decode, D2_decode : std_logic_vector(31 downto 0);
	signal IR2_cu_decode : std_logic_vector(31 downto 0);
	signal IR2_PC_decode : std_logic_vector(31 downto 0);
	signal IR2_decode : std_logic_vector(31 downto 0);
	signal IR2_extend_decode : std_logic_vector(31 downto 0);
	signal IR2_PCP4_decode : std_logic_vector(31 downto 0);
	

	-- Execute signals
	signal Flush_execute, Forward_jump_execute : std_logic;
	signal MUX_result_execute : std_logic;
	signal Forward_ra_execute : std_logic_vector(1 downto 0);
	signal Forward_rb_execute : std_logic_vector(1 downto 0);
	signal IR3_cu_execute : std_logic_vector(31 downto 0);
	signal Write_data_execute : std_logic_vector(31 downto 0);
	signal ALU_result_execute : std_logic_vector(31 downto 0);
	signal IR3_PCP4_execute : std_logic_vector(31 downto 0);
	signal IR3_execute : std_logic_vector(31 downto 0);
	
	-- Memory signals
	signal ALU_result_exe_memory : std_logic_vector(31 downto 0);
	signal ALU_result_wb_memory : std_logic_vector(31 downto 0);
	signal IR4_PCP4_memory : std_logic_vector(31 downto 0);
	signal IR4_cu_memory : std_logic_vector(31 downto 0);
	signal D1_memory : std_logic_vector(31 downto 0);
	signal IR4_memory : std_logic_vector(31 downto 0);

	-- Write back signals
	signal Forward_rd_wb : std_logic_vector(4 downto 0);
	
	-- Hazard unit signals
	signal Stall_fetch_tmp, Stall_decode_tmp, Flush_decode_tmp, Flush_execute_tmp : std_logic;
begin

	cpu_fetch_instance : cpu_fetch port map(
		clk       => clk, 
		btnC      => btnC,
		PCSrc     => PCSrc_fetch, 
		PC_Target => PC_Target_fetch, 
		IR1       => IR1_fetch, 
		IR1_PC    => IR1_PC_fetch, 
		IR1_PCP4  => IR1_PCP4_fetch 
	);

	cpu_decode_instance : cpu_decode port map(
		clk => clk, 
		btnC => btnC,
		RegWrite => RegWrite_decode,
		IR1 => IR1_fetch,
		RD => RD_decode,
		Result => Result_decode,
		IR1_PC => IR1_PC_fetch,
		IR1_PCP4 => IR1_PCP4_fetch,
		D1 => D1_decode,
		D2 => D2_decode,
		IR2_cu => IR2_cu_decode,
		IR2_PC => IR2_PC_decode,
		IR2 => IR2_decode,
		IR2_extend => IR2_extend_decode,
		IR2_PCP4 => IR2_PCP4_decode,
		dbg_reg_addr => dbg_reg_addr,
		dbg_reg => dbg_reg
	);

	cpu_execute_instance : cpu_execute port map(
		clk => clk, 
		btnC => btnC,
		Flush => Flush_execute,
		Forward_ra => Forward_ra_execute,
		Forward_rb => Forward_rb_execute,
		IR2_cu => IR2_cu_decode,
		IR2 => IR2_decode, 
		D1 => D1_decode,
		D2 => D2_decode,
		Result => Result_decode,
		IR2_PCP4 => IR2_PCP4_decode,
		IR2_PC => IR2_PC_decode,
		IR2_extend => IR2_extend_decode,
		Forward_jump => Forward_jump_execute,
		MUX_result => MUX_result_execute,
		ALU_result_mem => ALU_result_exe_memory,
		IR3_cu => IR3_cu_execute,
		PC_Target => PC_Target_fetch,
		Write_data => Write_data_execute,
		PCSrc => PCSrc_fetch, 
		ALU_result => ALU_result_execute,
		IR3 => IR3_execute,
		IR3_PCP4 => IR3_PCP4_execute
	);

	cpu_memory_instance : cpu_memory port map(
		clk => clk, 
		btnC => btnC,
		IR3_cu => IR3_cu_execute,
		ALU_result => ALU_result_execute, 
		A2 => A2,
		A3 => A3, 
		D3 => D3,
		IR3_write_data => Write_data_execute,
		IR3 => IR3_execute,
		IR3_PCP4 => IR3_PCP4_execute,
		dbg_mem_addr => dbg_mem_addr,
		Forward_wb => IR3_cu_execute(31),
		ALU_result_exe => ALU_result_exe_memory,
		ALU_result_wb => ALU_result_wb_memory,
		IR4_PCP4 => IR4_PCP4_memory,
		dbg_mem => dbg_mem,
		IR4_cu => IR4_cu_memory,
		D1 => D1_memory,
		IR4 => IR4_memory, 
		D2 => D2
	);

	cpu_wb_instance : cpu_writeback port map(
		clk => clk, 
		btnC => btnC,
		ALU_result_exe => ALU_result_wb_memory,
		IR4_PCP4 => IR4_PCP4_memory, 
		IR4_cu => IR4_cu_memory, 
		Forward_rd => Forward_rd_wb,
		D1 => D1_memory,
		Forward_wb => IR4_cu_memory(31),
		IR4_rd => IR4_memory(25 downto 21), 
		Reg_write => RegWrite_decode, 
		Result => Result_decode,
		RD => RD_decode
	);
	
	hazard_unit_instance : hazard_unit port map (
			IR1_ra => IR1_fetch(20 downto 16), 	
			IR1_rb => IR1_fetch(15 downto 11),
			IR2_ra => IR2_decode(20 downto 16),
			IR2_rb => IR2_decode(15 downto 11),	
			IR2_rd => IR2_decode(25 downto 21),
			IR3_rd => IR3_execute(25 downto 21),
			IR4_rd => IR4_memory(25 downto 21),
			IR3_regwrite => IR3_cu_execute(31),
			IR4_regwrite => RegWrite_decode,
			ResultSource => IR2_cu_decode(30 downto 29),		
			PCSrc => PCSrc_fetch,
			Forward_ra_execute => Forward_ra_execute,
			Forward_rb_execute => Forward_rb_execute,
			Stall_fetch => Stall_fetch_tmp,
			Stall_decode => Stall_decode_tmp,
			Flush_decode => Flush_decode_tmp,
			Flush_execute => Flush_execute_tmp
    	);
end architecture;
