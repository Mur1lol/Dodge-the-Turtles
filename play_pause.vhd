LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

-- play_pause.vhd
-- mode = '1' -> "PAUSE"
-- mode = '0' -> " PLAY" (com espaço na esquerda)
-- Cada segX é um vetor (6 DOWNTO 0) representando os segmentos: a b c d e f g
-- bit 6 = a (top), bit 5 = b (top-right), ..., bit 0 = g (middle)
-- active-high: '1' = segmento ligado

ENTITY play_pause IS
    PORT (
        mode  : IN  STD_LOGIC;                             -- 1 = PAUSE, 0 = PLAY
        seg0  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);          -- dígito mais à esquerda
        seg1  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
        seg2  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
        seg3  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
        seg4  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)           -- dígito mais à direita
    );
END play_pause;

ARCHITECTURE rtl OF play_pause IS

	--   8_
	--  3| |7
	--   2_
	--  4| |6
	--   5_
	
    CONSTANT SEG_BLANK : STD_LOGIC_VECTOR(7 DOWNTO 0) := "00000000"; -- nenhum segmento

    CONSTANT SEG_P : STD_LOGIC_VECTOR(7 DOWNTO 0) := "01110011";
    CONSTANT SEG_A : STD_LOGIC_VECTOR(7 DOWNTO 0) := "01110111";
    CONSTANT SEG_U : STD_LOGIC_VECTOR(7 DOWNTO 0) := "00111110";
    CONSTANT SEG_S : STD_LOGIC_VECTOR(7 DOWNTO 0) := "01101101";
    CONSTANT SEG_E : STD_LOGIC_VECTOR(7 DOWNTO 0) := "01111001";

 -- CONSTANT SEG_P : STD_LOGIC_VECTOR(7 DOWNTO 0) := "01110011";
    CONSTANT SEG_L : STD_LOGIC_VECTOR(7 DOWNTO 0) := "00111000";
 -- CONSTANT SEG_A : STD_LOGIC_VECTOR(7 DOWNTO 0) := "01110111";
    CONSTANT SEG_Y : STD_LOGIC_VECTOR(7 DOWNTO 0) := "01101110";

BEGIN

    process(mode)
    begin
        if mode = '1' then
            seg0 <= SEG_P;   
            seg1 <= SEG_A;   
            seg2 <= SEG_U; 
            seg3 <= SEG_S;  
            seg4 <= SEG_E; 
        else            
            seg0 <= SEG_P; 
            seg1 <= SEG_L; 
            seg2 <= SEG_A; 
            seg3 <= SEG_Y; 
				seg4 <= SEG_BLANK;
        end if;
    end process;

END rtl;
