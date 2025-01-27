library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use IEEE.std_logic_unsigned.all;

------------------------------------------------------------------------------------------------
-- Hazard/Forward_unit
-- Description:
-- * The unit that decides if we need to forward that data and select other signals on the inputs
-- * to the ALU

entity hazard_unit is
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
end hazard_unit;

architecture Behavioral of hazard_unit is
	signal stall_tmp : std_logic;
	signal ra_rd_tmp, rb_rd_tmp : std_logic;
begin

	process(IR2_ra, IR2_rb, IR3_rd, IR4_rd, IR3_regwrite, IR4_regwrite)
	begin

		-- Forward ra
		if ((IR2_ra = IR3_rd) and IR3_regwrite = '1') and (IR2_ra /= "00000") then
			Forward_ra_execute <= "10";
			
		elsif ((IR2_ra = IR4_rd) and IR4_regwrite = '1') and (IR2_ra /= "00000") then
			Forward_ra_execute <= "01";
		else
			Forward_ra_execute <= "00";
		end if;

		-- Forward rb 
		if ((IR2_rb = IR3_rd) and IR3_regwrite = '1') and (IR2_rb /= "00000") then
			Forward_rb_execute <= "10";
		elsif ((IR2_rb = IR4_rd) and IR4_regwrite = '1') and (IR2_rb /= "00000") then
			Forward_rb_execute <= "01";
		else
			Forward_rb_execute <= "00";
		end if;
		
	end process;


		-- Stall, still not added to the fetch, decode registers, check book page 449 about it
		ra_rd_tmp <= '1' when (IR1_ra = IR2_rd) else '0';
		rb_rd_tmp <= '1' when (IR1_rb = IR2_rd) else '0';
		
		stall_tmp <= ResultSource(0) and (ra_rd_tmp or rb_rd_tmp);
		Stall_fetch <= stall_tmp;
		Stall_decode <= stall_tmp;
		
		-- Flushing the pipeline when taking a branch or stalling i.e lw instruction
		Flush_execute <= stall_tmp or PCSrc;
		Flush_decode <= PCSrc;

end Behavioral;
