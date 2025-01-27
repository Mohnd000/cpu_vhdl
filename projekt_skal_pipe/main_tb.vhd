library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity main_tb is
end main_tb;

architecture sim of main_tb is
	-- vcom "+acc" ../pipeCPU.vhd ../uMem.vhd ../pMem.vhd
	-- vcom "+acc" ../pipeCPU_tb.vhd
	-- vsim pipeCPU_tb
component main is
	port (
		clk : in std_logic;
		btnC : in std_logic;
        Hsync    : out std_logic;                        -- horizontal sync
		Vsync    : out std_logic;                        -- vertical sync
		vgaRed   : out std_logic_vector(3 downto 0);     -- VGA red
		vgaGreen : out std_logic_vector(3 downto 0);     -- VGA green
		vgaBlue  : out std_logic_vector(3 downto 0);     -- VGA blue
		PS2Clk : in std_logic;
        PS2Data : in std_logic
		);
end component;

	signal clk : std_logic;
	signal rst, Hsync, Vsync,  PS2KeyboardData, PS2KeyboardCLK: std_logic;
    signal vgaRed, vgaGreen, vgaBlue : std_logic_vector(3 downto 0); 
	--signal dbg_reg_addr, dbg_reg, dbg_mem_addr, dbg_mem, A2, D2 : std_logic_vector(31 downto 0);
		
    constant clk_period : time := 10 ns;


	constant FPGA_clk_period : time := 10 ns;
	constant PS2_clk_period : time := 60 us;
	constant PS2_time : time := 1 ms;
begin

	U0 : main port map(
		clk => clk,
		btnC => rst,
        Hsync => Hsync,
		Vsync => Vsync,
		vgaRed => vgaRed, 
		vgaGreen => vgaGreen,
		vgaBlue => vgaBlue,
		PS2Clk => PS2KeyboardCLK,
        PS2Data =>PS2KeyboardData
		
	);

	PS2_stimuli : process
		type pattern_array is array(natural range <>) of unsigned(7 downto 0);
		constant patterns : pattern_array :=
			("00011100",		-- x"1C" = Make scancode 'A'
			"11110000",		-- x"F0" = Break ...
			"00011100",		-- x"1C" = ... scancode 'A'
			"00110010",		-- x"32" = Make scancode 'B'
			"11110000",		-- x"F0" = Break ...
			"00110010",		-- x"32" = ... scancode 'B'
			"00110101",		-- x"35" = Make scancode 'Y'
			"11110000",		-- x"F0" = Break ...
			"00110101"			-- x"35" = ... scancode 'Y'
			);
	begin
		PS2KeyboardData <= '1';											-- initial value
		PS2KeyboardCLK <= '1';
		wait for PS2_time;
		for i in patterns'range loop
			PS2KeyboardData <= '0';										-- start bit
			wait for PS2_clk_period/2;
			PS2KeyboardCLK <= '0';
			for j in 0 to 7 loop
				wait for PS2_clk_period/2;
				PS2KeyboardData <= patterns(i)(j);			-- data bit(s)
				PS2KeyboardCLK <= '1';
				wait for PS2_clk_period/2;
				PS2KeyboardCLK <= '0';									-- data valid on negative flank
			end loop;
			wait for PS2_clk_period/2;
			PS2KeyboardData <= '0';										-- parity bit (bogus value, always '0')
			PS2KeyboardCLK <= '1';
			wait for PS2_clk_period/2;
			PS2KeyboardCLK <= '0';
			wait for PS2_clk_period/2;
			PS2KeyboardData <= '1';										-- stop bit
			PS2KeyboardCLK <= '1';
			wait for PS2_clk_period/2;
			PS2KeyboardCLK <= '0';
			wait for PS2_clk_period/2;
			PS2KeyboardCLK <= '1';
			if (((i mod 3) = 0) or (((i+1) mod 3) = 0)) then
				wait for PS2_time;											-- wait between Make and Break
			else
				wait for PS2_clk_period/2;
			end if;
		end loop;
		wait; -- for ever
	end process;


	clk_process : process
	begin
		clk <= '0';
		wait for FPGA_clk_period/2;
		clk <= '1';
		wait for FPGA_clk_period/2;
	end process;

	rst <= '1', '0' after 25 ns;



    
    
        -- clk_process : process
        -- begin
        --     clk <= '0';
        --     wait for clk_period/2;
        --     clk <= '1';
        --     wait for clk_period/2;
        -- end process;
    
        -- rst <= '1', '0' after 25 ns;
    end architecture;