library IEEE;
use IEEE.STD_LOGIC_1164.ALL;            -- basic IEEE library
use IEEE.NUMERIC_STD.ALL;               -- IEEE library for the unsigned type
use ieee.std_logic_unsigned.all;

------------------------------------------------------------------------------------------------
-- main
-- Description:
-- * top level that connects every component, cpu, keyboard encoder, vga motor and vga controller

entity main is   
    port
    (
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
end main;

architecture behavioral of main is

    component pipeCPU is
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
    end component;


    component vga_motor is
        port(
            clk      : in std_logic;
            btnC    : in std_logic;
            VR_data  : in std_logic_vector(7 downto 0);
            VR_addr  : out unsigned(10 downto 0);
            vgaRed   : out std_logic_vector(3 downto 0);
            vgaGreen : out std_logic_vector(3 downto 0);
            vgaBlue  : out std_logic_vector(3 downto 0);
            Hsync    : out std_logic;
            Vsync    : out std_logic
            );
    end component;

    component VIDEO_RAM is
        port (
            clk       : in std_logic;
            btnC , r_in : in std_logic;
            -- port 1
            we1       : in std_logic;
            data_in1  : in std_logic_vector(7 downto 0);
            data_out1 : out std_logic_vector(7 downto 0);
            addr1     : in unsigned(10 downto 0);
            -- port 2
            we2       : in std_logic;
            data_in2  : in std_logic_vector(7 downto 0);
            data_out2 : out std_logic_vector(7 downto 0);
            addr2     : in unsigned(10 downto 0);
            addr3     : in unsigned(10 downto 0);
            A2        : in std_logic_vector(31 downto 0)
        );
    end component;


    component vga_controller is
        port(
            clk : in std_logic;
            btnC : in std_logic;
            A2 : in std_logic_vector(31 downto 0);
            D2_in : in unsigned(31 downto 0);
            data     : out std_logic_vector(7 downto 0);  
            addr     : out unsigned(10 downto 0);         
            playerData     : out std_logic_vector(7 downto 0);  
            playerAddr     : out unsigned(10 downto 0);         
            we1       : out std_logic;
            we2       : out std_logic;
            r_out  : out std_logic
     

            );
    end component;

    component KBD_ENC is
        port (
            clk             : in std_logic;   
            btnC             : in std_logic;  
            ScanCode_int        : out std_logic_vector(31 downto 0);
            PS2KeyboardCLK  : in std_logic;   
            PS2KeyboardData : in std_logic   
            );                   
    end component;

    signal dbg_reg_addr, dbg_reg, dbg_mem_addr, dbg_mem, A2, D2: std_logic_vector(31 downto 0);

    signal ScanCode_tmp : std_logic_vector(31 downto 0);
    signal data_out2_s :  std_logic_vector(7 downto 0);

    signal data, playerData : std_logic_vector(7 downto 0); 
    signal addr, VR_addr, playerAddr  : unsigned(10 downto 0);         
    signal we1, we2,  r_out_tmp : std_logic;

    signal D2_out : unsigned(31 downto 0);
    signal D2_out_1 : std_logic_vector(31 downto 0);
	
    begin
        -- Calculate address to get data from data memory
        process(clk, btnC)
        begin
            if btnC = '1' then
                A2 <=  (others => '0'); 
            elsif rising_edge(clk) then
                if A2 = x"00000009" then
                    A2 <=  (others => '0');
                elsif A2 /= x"00000009" then
                    A2 <= A2 + 1;
                end if;
            end if;
        end process;

        U1 : pipeCPU port map(
            clk => clk, 
            btnC =>btnC, 
            A2 => A2, 
            D2 => D2, 
            A3 => x"00000008", -- data is always written to address 8 for kbd_enc
            D3 => ScanCode_tmp,
            dbg_reg_addr => dbg_reg_addr,
            dbg_reg=> dbg_reg,
            dbg_mem_addr => dbg_mem_addr,
            dbg_mem => dbg_mem
        );

        U2 : vga_motor port map (
            clk=>clk,
            btnC=>btnC,
            VR_data => data_out2_s,
      
            VR_addr =>VR_addr, 
            vgaRed=>vgaRed, 
            vgaGreen =>vgaGreen, 
            vgaBlue=> vgaBlue,
            Hsync =>Hsync,
            Vsync=> Vsync
        );


        U3 : video_ram port map(
            clk=>clk,
            btnC=>btnC,
            r_in => r_out_tmp,
            we1=>we1,
            data_in1=> data,
            addr1=>addr,
            we2=> we2,
            data_in2=> playerData,
            data_out2=>data_out2_s,
            addr2=> VR_addr,
            addr3 => playerAddr, 
            A2 => A2
            );

        D2_out_1 <= D2;
        D2_out <= unsigned(D2_out_1);

        U4 : vga_controller port map(
            clk => clk, 
            btnC =>btnC, 
            A2 => A2, 
            D2_in => D2_out, 
            data => data,
            addr => addr,
            playerData => playerData,
            playerAddr => playerAddr,   
            we1 => we1,
            we2 => we2,
            r_out => r_out_tmp
        
            );

        U5 : KBD_ENC port map(
            clk => clk,         
            btnC => btnC,
            ScanCode_int => ScanCode_tmp,       
            PS2KeyboardCLK => PS2Clk,
            PS2KeyboardData => PS2Data
            );       

end behavioral;