library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use ieee.std_logic_unsigned.all;
--------------------------------------------------------------------------------
-- Vga controller
-- Description:
-- * Takes input from data memory, sends to video ram.
                          

entity vga_controller is
	port(
		clk : in std_logic;
		btnC : in std_logic;
		A2 : in std_logic_vector(31 downto 0);
		D2_in    : in unsigned(31 downto 0);
		data     : out std_logic_vector(7 downto 0);  -- tile data
		addr     : out unsigned(10 downto 0);         -- tile address
		playerData     : out std_logic_vector(7 downto 0);  -- tile data
		playerAddr     : out unsigned(10 downto 0);         -- tile address
		we1       : out std_logic;
		we2       : out std_logic;
		r_out : out std_logic
		);
end vga_controller;

architecture behavioral of vga_controller is


    type wr_type is (STANDBY, WRINDEX, WRCUR); -- declare state types for write cycle
    signal WRstate : wr_type;


    signal make_op, start_Erase,draw_pipe,start_drawing ,pipeCheck,pipeCheck1, we2_check,we1_check: std_logic; --should come from kbd
    signal we1_tmp , we2_tmp    :  std_logic;
    signal curposX : unsigned(5 downto 0); 
    signal curposY,tmp_curposY : unsigned(4 downto 0); 
    signal playerX : unsigned(5 downto 0); 
    signal playerY,counterErase: unsigned(4 downto 0); 

	signal pipeX ,tmp_pipeX,we1_counter, we2_counter : unsigned(5 downto 0); 
	signal lowerPipeY , counter, r_in : unsigned(4 downto 0); 
	    



begin
	process(clk, btnC) -- * Reads from data memory based on adress A2.
	begin 
	if btnC='1' then
		curposY <= "00000";
		curposX <= "000111";
		pipeX <= "001110";
		lowerPipeY <="01000";
		draw_pipe <= '0';
		start_drawing <= '0';
		tmp_curposY  <= "00000";
		tmp_pipeX <= "000000";
		r_out <= '0';
	elsif rising_edge(clk) then
				
			if WRstate = STANDBY then
				if A2 = x"00000002" then 
					curposY <= unsigned(D2_in(4 downto 0));
					tmp_curposY <= curposY;
					if start_drawing = '1' and tmp_curposY /= curposY then 
						draw_pipe <= '0';
						
						make_op <= '1';
					
					elsif curposY = "00001" then
						start_drawing <= '1';
					end if;

				elsif A2 = x"00000006"  then
					pipeX <= unsigned(D2_in(5 downto 0));
					tmp_pipeX <= pipeX;
					if start_drawing = '1' and tmp_pipeX /= pipeX then 
						draw_pipe <= '1';
						make_op <= '0'; 
					end if;
					

				
				elsif A2 = x"00000004"  then
					lowerPipeY <= unsigned(D2_in(4 downto 0));
					draw_pipe <= '0';
					make_op <= '0';
					
			
				elsif A2 = x"00000007"  then
					r_in <= D2_in(4 downto 0);
					if (r_in = "00001") then
						r_out <= '1';
					else
						r_out <= '0';
					end if;
					
					
		
				else 
					 draw_pipe <= '0';
					 make_op <= '0';
				end if;
				
			end if;
		end if;
	end process;
	



	
	process(clk, btnC) -- * Determine what state to start drawing
		begin
			if btnC='1' then
				WRstate <= STANDBY;
			elsif rising_edge(clk) then
				
				case WRstate is
					when STANDBY =>
						if make_op = '1' or draw_pipe = '1' then
							WRstate <= WRINDEX;
						else
							WRstate <= STANDBY;
						end if;
					when WRINDEX =>
						WRstate <= WRCUR;
					when WRCUR =>
						WRstate <= STANDBY;
					when others =>
						WRstate <= STANDBY;
				end case;
			end if;
	end process;
		
	
	process(clk, btnC) -- * Activates WE2 (for player) based on state
	begin
		if btnC = '1' then
			we2 <= '0';
			we2_tmp <= '0';
			we2_counter <= (others => '0');
			we2_check <= '0';
		elsif rising_edge(clk) then
			
			if (make_op ='1' and WRstatE = STANDBY ) then 
				we2_check <= '1';
			
			elsif we2_check = '1' and we1_tmp /= '1'then

				we2 <= '1';
				we2_tmp <= '1';
				if (we2_tmp ='1' and WRstate /= STANDBY ) then
					we2 <='1';
					we2_tmp <= '1';

				elsif (we2_counter /= 40) and we2_check = '1' then 
					we2_counter <= 	we2_counter +1;

					we2 <='1';
					we2_tmp <= '1';
					
				else
					we2_counter<=(others => '0');
					we2_check <= '0';
					we2 <='0';
					we2_tmp <= '0';
				end if;
			end if; 
		end if;

	end process;

	process(clk, btnC)  -- * Activates WE1 (for pipes) based on state
	begin
		if btnC = '1' then
			we1_counter <= (others => '0');
			we1 <= '0';
			we1_tmp <= '0';
		elsif rising_edge(clk) then
			if (draw_pipe ='1' and WRstate = STANDBY ) then
				we1_check<= '1';
				
			elsif we1_check = '1' and we2_tmp /= '1'then
				
				we1 <= '1';
				we1_tmp <= '1';

				if (we1_tmp  ='1' and WRstate /= STANDBY ) then
					we1 <='1';
					we1_tmp <= '1';
				elsif (we1_counter /= 60) and we1_check = '1' then 
					we1_counter <= 	we1_counter +1;

					we1 <='1';
					we1_tmp <= '1';
				else
					we1 <='0';
					we1_tmp <= '0';
					we1_check <= '0';
					we1_counter <= (others => '0');
				end if;
			end if; 
		end if;

	end process;


		
		process(clk, btnC)
		begin
			if btnC = '1' then
				
				playerX <=  "000111";
				playerY <=  "00000";
	
			elsif rising_edge(clk) then

				playerX <=  curposX;
				playerY <= curposY;

			end if;
		end process;

		process(clk, btnC) -- * Sends player data and address to vedio ram
		begin
			if btnC = '1' then
				playerAddr <= "00000000001";
				playerData <= (others => '0');
			elsif rising_edge(clk) then

				if(we2_tmp = '1') then 

					if (we2_counter <= 39) then
						playerAddr <= to_unsigned(20, 6) * playerY + playerX;
						playerData <= x"1F";
					else
						playerAddr <= to_unsigned(20, 6) * playerY + playerX;
						playerData <= x"00";
					
					end if;
				end if;
			end if;
		end process;

		
		-- * Draws upper and lower pipe based on lower pipe position and also draws the tails of the pipes
		-- * Erase the pipe when moved
		process(clk, btnC) 
		begin
			if btnC = '1' then
				addr <= (others => '0');
				data <= "00000000";
				counter <= "00001";
				counterErase <= (others => '0'); 
				pipeCheck <= '0';
				pipeCheck1 <= '0';
				start_Erase <= '0';


			elsif rising_edge(clk) then
				------------------------ DRAW ---------------------
				if(pipeX /= 0)then
					if we1_tmp = '1' then
						
						if(pipeCheck = '1' )and(counter /= 16) then
							counter <= counter +1;
							if((lowerPipeY + counter) < 16) then
								if(counter = "00001" )then
									addr <= to_unsigned(20, 6) * lowerPipeY + pipeX;
									data <= x"01";
								else
									addr <= to_unsigned(20, 6) * (lowerPipeY -1+ counter)  + pipeX;
									data <= x"02";
								end if;
							end if;
						elsif (counter = 16)and (pipeCheck1 = '0') then
							counter <= "00001";
							pipeCheck <= '0';
							pipeCheck1 <= '1';
						elsif (pipeCheck1 = '1' )and(counter /= 16) then
							counter <= counter +1;
							if((lowerPipeY - 6 - counter) >= 0) then
								if(counter = "00001" )then
									addr <= to_unsigned(20, 6) * (lowerPipeY -6)  + pipeX;
									data <= x"03";
								else
									addr <= to_unsigned(20, 6) * (lowerPipeY -5 - counter)  + pipeX;
									data <= x"02";
								end if;
							end if;
						elsif (counter = 16) then
							start_Erase <= '1';
							counter <= "00001";
							pipeCheck1 <= '0';
						elsif start_Erase = '0'then
							pipeCheck <= '1';
						end if;
					end if;
				end if;
				if(start_Erase = '1'or pipeX = 0)then
					if(counterErase /= 16)  then
						counterErase <= counterErase +1;
						addr <= to_unsigned(20, 6) * counterErase + pipeX+1;
						data <= x"00";
					elsif counterErase = 16 then
						start_Erase <= '0';
						counterErase <= (others => '0');
					end if;
				end if;
			end if;
		end process;

end behavioral;
