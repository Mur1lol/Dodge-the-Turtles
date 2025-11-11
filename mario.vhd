LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY mario IS
    PORT (
        coluna  : IN  STD_LOGIC_VECTOR(9 DOWNTO 0);
        linha   : IN  STD_LOGIC_VECTOR(9 DOWNTO 0);
        base_x  : IN  INTEGER;  -- posição inicial X
        base_y  : IN  INTEGER;  -- posição inicial Y
        flip    : IN  STD_LOGIC; -- '0' = normal / '1' = espelhado
        pixel_mario : OUT STD_LOGIC
    );
END mario;

ARCHITECTURE behavior OF mario IS

    TYPE sprite_array IS ARRAY (0 TO 31, 0 TO 31) OF STD_LOGIC;

    -- 1 = pixel preto (ligado), 0 = fundo
    CONSTANT mario : sprite_array := (
    -- 32x32 baseado no sprite clássico, ajustado para preto e branco
		("00000111111111111111110000000000"),
		("00001111111111111111111000000000"),
		("00001111111111111111111111110000"),
		("00001111111111111111111111111100"),
		("00011111110000000011000100000000"),
		("00110011110000000011000111110000"),
		("00110011000000000011000000011100"),
		("00110011000000000000000000000010"),
		("00110011110000000000110000000010"),
		("00110011110000000011111111111110"),
		("00111100000000000011111111111110"),
		("00111100000000000000000010000000"),
		("00000110000000000000000100000000"),
		("00001111111111111111111000000000"),
		("00010000001100000000000100000000"),
		("00010000001100001100000010000000"),
		("00100000001100001100000010000000"),
		("01111110001111111100000001000000"),
		("01000010001111111100011111100000"),
		("01000011110011110011010000100000"),
		("01000000110011110011110000100000"),
		("01000000111111111111000000100000"),
		("01000000111111111111000000100000"),
		("01000011111111111111110000100000"),
		("01111111111111111111111111100000"),
		("00000011111111111111110000000000"),
		("00001111111110011111111100000000"),
		("00010000001100001100000010000000"),
		("00110000001000000100000011000000"),
		("01000000001000000100000000100000"),
		("01000000001000000100000000100000"),
		("01111111111000000111111111100000")
	);

BEGIN

    process(coluna, linha)
        variable col_int, lin_int : INTEGER;
        variable x, y : INTEGER;
        variable bit_x : INTEGER;
    begin
        col_int := to_integer(unsigned(coluna));
        lin_int := to_integer(unsigned(linha));
        pixel_mario <= '0';

        if (col_int >= base_x and col_int < base_x + 32) and
           (lin_int >= base_y and lin_int < base_y + 32) then

            -- coordenadas locais
            x := col_int - base_x;
            y := lin_int - base_y;

            if flip = '1' then
                bit_x := 31 - x; -- espelha horizontalmente
            else
                bit_x := x;
            end if;

            if mario(y, 31 - bit_x) = '1' then
                pixel_mario <= '1';
            end if;
        end if;
    end process;
END behavior;
