library ieee;
use ieee.std_logic_1164.all;            
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;            

--kom ihåg och lägga i makefile
entity vga_motor is
    port(
        clk      : in std_logic;
		VR_data  : in std_logic_vector(7 downto 0); --HANTERA DETTA HUR???
		--X_player_pos : in std_logic_vector(31 downto 0);
		VR_addr  : out unsigned(10 downto 0);

		btnC    : in std_logic;
		vgaRed   : out std_logic_vector(3 downto 0);
		vgaGreen : out std_logic_vector(3 downto 0);
		vgaBlue  : out std_logic_vector(3 downto 0);
		Hsync    : out std_logic;
		Vsync    : out std_logic
        );
end vga_motor;

architecture Behavioral of vga_motor is

    signal Xpixel1, Xpixel2 : unsigned(9 downto 0); -- Horizontal pixel counter, and its pipelined version
	signal Ypixel1, Ypixel2 : unsigned(9 downto 0); -- Vertical pixel counter
	signal ClkDiv : unsigned(1 downto 0);          -- Clock divisor, to generate 25 MHz signal
	signal Clk25  : std_logic;                     -- One pulse width 25 MHz signal
	
	signal CR_addr ,CR_addr_in: unsigned(10 downto 0);       -- address for CHAR_ROM
	signal CR_data : std_logic_vector(11 downto 0); -- data from CHAR_ROM.
	
	signal blank1, blank2, blank : std_logic; -- blanking signal, with delayed versions
	signal Hsync1, Hsync2 : std_logic;
	signal Vsync1, Vsync2 : std_logic;

	-- Character image rom:
	component char_rom is
		port (
			clk      : in std_logic;
			addr     : in unsigned(10 downto 0);
			data     : out std_logic_vector(11 downto 0));
	end component;
begin

    -- Clock divisor
	-- Divide system clock (100 MHz) by 4
	process(clk, btnC)
	begin
		
		if btnC='1' then
			ClkDiv <= (others => '0');
		elsif rising_edge(clk) then
			ClkDiv <= ClkDiv + 1;
		end if;
		
	end process;
	
	-- 25 MHz clock (one system clock pulse width)
	Clk25 <= '1' when (ClkDiv = 3) else '0';


	-- Horizontal pixel counter
	-- *******************************
	-- *                             *
	-- *  VHDL for:                  *
	-- *  Xpixel1                    *
	-- *                             *
	-- *******************************
	process(clk, btnC)
	begin

		if btnC = '1' then
			Xpixel1 <= (others => '0');
		elsif rising_edge(clk) then
			
			if Clk25 = '1' then


				
				if Xpixel1 = 800 then
					Xpixel1 <= (others => '0');
	
				else
					Xpixel1 <= Xpixel1 + 1;
					
				end if;
			end if;
		end if;
	end process;
	

        -- Horizontal sync
	-- *******************************
	-- *                             *
	-- *  VHDL for:                  *
	-- *  Hsync1                     *
	-- *                             *
	-- *******************************
	Hsync1 <= '0' when (Xpixel1 > 656) and (Xpixel1 < 753) else '1';
	



        -- Vertical pixel counter
	-- *******************************
	-- *                             *
	-- *  VHDL for:                  *
	-- *  Ypixel1                    *
	-- *                             *
	-- *******************************
	process(clk, btnC)
	begin
		if btnC = '1' then
			Ypixel1 <= (others => '0');
		elsif rising_edge(clk) then
			if Clk25 = '1' then 
				if Xpixel1 = 800 then
					if Ypixel1 = 521 then
						Ypixel1 <= (others => '0');
					else 
						Ypixel1 <= Ypixel1 + 1;
					end if;
				end if;
			end if;
		end if;
	end process;

        -- Vertical Sync
	-- *******************************
	-- *                             *
	-- *  VHDL for:                  *
	-- *  Vsync1                     *
	-- *                             *
	-- *******************************
	Vsync1 <= '0' when (Ypixel1 > 490) and (Ypixel1 < 493) else '1';

	------------------------------------------------------------------------------
	
	--VR_addr <= to_unsigned(20, 7) * Ypixel1(8 downto 5) + Xpixel1(9 downto 5);

        -- Video blanking signal
	-- *******************************
	-- *                             *
	-- *  VHDL for:                  *
	-- *  Blank1                     *
	-- *                             *
	-- *******************************
	blank1 <= '1' when (Xpixel1 > 639) or (Ypixel1 > 479) else '0';
	

	VR_addr <= to_unsigned(20, 7) * Ypixel1(8 downto 5) + Xpixel1(9 downto 5);



	process(clk)
	begin
		if rising_edge(clk) then
			blank2 <= blank1;
			Hsync2 <= Hsync1;
			Vsync2 <= Vsync1;
			Xpixel2 <= Xpixel1;
			Ypixel2 <= Ypixel1;
		end if;
	end process;


	process(clk)
	begin
		if rising_edge(clk) then
			Hsync <= Hsync2;
			Vsync <= Vsync2;
			blank <= blank2;
		end if;
	end process;
	

	
	CR_addr <=unsigned(VR_data(4 downto 0)) & Ypixel2(4 downto 2) & Xpixel2(4 downto 2);
--	CR_addr <= VR_data(10 downto 0);
	

	CHARS: char_rom port map (clk=>clk, addr=>CR_addr, data=>CR_data); -- one clock cycle delay.
    	
	-- VGA generation : 4 bit red, 4 bit green ,4 bit blue
	vgaRed(3)   <= CR_data(11) when blank = '0' else '0';
	vgaRed(2)   <= CR_data(10) when blank = '0' else '0';
	vgaRed(1)   <= CR_data(9) when blank = '0' else '0';
	vgaRed(0)   <= CR_data(8) when blank = '0' else '0';
	vgaGreen(3) <= CR_data(7) when blank = '0' else '0';
	vgaGreen(2) <= CR_data(6) when blank = '0' else '0';
	vgaGreen(1) <= CR_data(5) when blank = '0' else '0';
	vgaGreen(0) <= CR_data(4) when blank = '0' else '0';
	vgaBlue(3)  <= CR_data(3) when blank = '0' else '0';
	vgaBlue(2)  <= CR_data(2) when blank = '0' else '0';
	vgaBlue(1)  <= CR_data(1) when blank = '0' else '0';
	vgaBlue(0)  <= CR_data(0) when blank = '0' else '0';



end Behavioral;
