library IEEE;
use IEEE.STD_LOGIC_1164.ALL;           
use IEEE.NUMERIC_STD.ALL;              

--------------------------------------------------------------------------------
-- KBD encoder 
-- Description:
-- * Taken from lab 4

entity KBD_ENC is
	port (
		clk             : in std_logic;   -- system clock (100 MHz)
	    btnC            : in std_logic;   -- reset signal
		ScanCode_int 	: out std_logic_vector(31 downto 0);
		PS2KeyboardCLK  : in std_logic;   -- USB keyboard PS2 clock
		PS2KeyboardData : in std_logic   -- USB keyboard PS2 data
        );                   
end KBD_ENC;

architecture behavioral of KBD_ENC is

	signal PS2Clk  : std_logic;              -- Synchronized PS2 clock
	signal PS2Data : std_logic;              -- Synchronized PS2 data
	signal PS2Clk_Q1, PS2Clk_Q2 : std_logic; -- PS2 clock one pulse flip flop
	signal PS2Clk_op : std_logic;            -- PS2 clock one pulse 
	
	signal PS2Data_sr : std_logic_vector(10 downto 0);-- PS2 data shift register

	signal PS2BitCounter : unsigned(3 downto 0); -- PS2 bit counter
	signal counter : unsigned(31 downto 0);
    signal Jump  : std_logic_vector(31 downto 0);


	signal ScanCode_tmp : std_logic_vector(31 downto 0);

    signal D1, D2, dbg_mem: std_logic_vector(31 downto 0);
	signal BC11 : std_logic;                     -- '1' when PS2BitCounter = 11
	
	type state_type is (IDLE, MAKE, BREAK); -- declare state types for PS2
	signal PS2state : state_type;           -- PS2 state
	
	--signal BC11 : std_logic;                     -- '1' when PS2BitCounter = 11
	
--	type state_type is (IDLE, MAKE, BREAK); -- declare state types for PS2
	--signal PS2state : state_type;           -- PS2 state
	
begin
	
	-- Synchronize PS2-KBD signals
	process(clk)
	begin
		if rising_edge(clk) then
			PS2Clk <= PS2KeyboardCLK;
			PS2Data <= PS2KeyboardData;
		end if;
	end process;

	
        
	-- Generate one cycle pulse from PS2 clock, negative edge
	process(clk)
	begin
		if rising_edge(clk) then
			if btnC = '1' then
				PS2Clk_Q1 <= '1';
				PS2Clk_Q2 <= '0';
			else
				PS2Clk_Q1 <= PS2Clk;
				PS2Clk_Q2 <= not PS2Clk_Q1;
			end if;
		end if;
	end process;
	
	PS2Clk_op <= (not PS2Clk_Q1) and (not PS2Clk_Q2);
	

	-- PS2 data shift register
	-- ***********************************
	-- *                                 *
	-- *  VHDL for :                     *
	-- *  PS2Data_sr                     *
	-- *                                 *
	-- ***********************************


	process(clk)
	begin
		if rising_edge(clk) then
			if btnC = '1' then
				PS2Data_sr <= (others => '0');
			elsif PS2Clk_op = '1' then
				PS2Data_sr <= PS2Data & PS2Data_sr(10 downto 1);
			end if;
		end if;
	end process;

	-- To be used internally
	--ScanCode <= ScanCode_int;  -- Not allowed to read from out signal
	ScanCode_tmp <= (31 downto 8 => '0') & PS2Data_sr(8 downto 1); 
	--ScanCode_int <= ScanCode_tmp;

	process(clk)
	begin
		if rising_edge(clk) then
			if btnC = '1' then
				PS2BitCounter <= (others => '0');

			elsif PS2BitCounter = 11 then
				PS2BitCounter <= (others => '0');

			elsif PS2Clk_op = '1' then
				PS2BitCounter <= PS2BitCounter + 1;
				
			end if;
		end if;
	end process;
	
	BC11 <= '1' when PS2BitCounter = 11 else '0';

	process(clk)
	begin
		if rising_edge(clk) then
			if btnC = '1' then
				PS2state <= IDLE;
				counter <= (others => '0');
			else
				if (PS2state = IDLE) then
					if (BC11 = '1') and (ScanCode_tmp /= X"F0") then
						PS2state <= MAKE;

					elsif (BC11 = '1') and (ScanCode_tmp = X"F0") then
						PS2state <= BREAK;
					end if;

				elsif (PS2state = MAKE ) then
					counter <= counter + 1;
					if (counter = 30000000) then 

						PS2state <= IDLE;
						counter <= (others => '0');
					end if;
					--ScanCode_int <= ScanCode_tmp;

				elsif (PS2state = BREAK) and (BC11 = '1') then
					--ScanCode_int <= (others => '0');
					PS2state <= IDLE;
				end if;
			end if;
		end if;
	end process;

	ScanCode_int <= ScanCode_tmp  when PS2state = MAKE else x"00000000";


	--Jump <= x"00000001" when ScanCode_int /= x"00" else x"00000000";
    --Jump <= x"00000000";

    

	
end behavioral;
