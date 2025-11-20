library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity turtles is
    port (
        clk : in std_logic;
        reset : in std_logic;
        coluna : in std_logic_vector(9 downto 0);
        linha : in std_logic_vector(9 downto 0);
        gameover : in std_logic;
		  score_num : in std_logic_vector (10 downto 0);
        pixel_turtles : out std_logic;
        obj_passed_left : out std_logic;
        obj_passed_right : out std_logic;
        x_left_out : out integer;
        y_left_out : out integer;
        x_right_out : out integer;
        y_right_out : out integer

    );
end turtles;

architecture behavior of turtles is

    constant OBJ_SIZE : integer := 32;
    constant SCREEN_H : integer := 408; -- 408 + 32
    constant SPEED : integer := 10;
    constant MIN_PONTOS : integer := 20;

    type sprite_array is array (0 to 31, 0 to 31) of std_logic;

    constant turtle : sprite_array := (
    ("00000000001111111111110000000000"),
        ("00000000001111111111110000000000"),
        ("00000000111100000000111100000000"),
        ("00000000111100000000111100000000"),
        ("00000011000011111111000011000000"),
        ("00000011000011111111000011000000"),
        ("00001100001100000000110000110000"),
        ("00001100001100000000110000110000"),
        ("00001100110000000000001100110000"),
        ("00001100110000000000001100110000"),
        ("00110011000000000000000011001100"),
        ("00110011000000000000000011001100"),
        ("00111100110000000000001100111100"),
        ("00111100110000000000001100111100"),
        ("11110000001100000000110000001111"),
        ("11110000001100000000110000001111"),
        ("11000000000011111111000000000011"),
        ("11000000000011111111000000000011"),
        ("11111100001100000000110000111111"),
        ("11111100001100000000110000111111"),
        ("00001111110000000000001111110000"),
        ("00001111110000000000001111110000"),
        ("11000000110000000000001100000011"),
        ("11000000110000000000001100000011"),
        ("00111100001111111111110000111100"),
        ("00111100001111111111110000111100"),
        ("00000011000000000000000011000000"),
        ("00000011000000000000000011000000"),
        ("00000000111100000000111100000000"),
        ("00000000111100000000111100000000"),
        ("00000000000011111111000000000000"),
        ("00000000000011111111000000000000")
    );

    type pos_array is array (0 to 1) of integer;
    constant POS_LEFT : pos_array := (60, 220);
    constant POS_RIGHT : pos_array := (380, 540);

    signal x_left  : integer := 60;
	 signal y_left  : integer := 60;
	 
    signal x_right : integer := 380;
	 signal y_right : integer := 380;

    signal timer_left, timer_right : integer := 0;
    signal rand_left, rand_right : integer := 1;

    signal seed_counter : integer range 0 to 3 := 0;
	 signal first_game : std_logic := '0';
	 signal turtle_speed : integer := SPEED;

begin

    -------------------------------------------------
    -- Atualização das posições e geração de eventos
    -------------------------------------------------
    process (clk, reset)
    begin
        if reset = '1' then
            y_left <= seed_counter * OBJ_SIZE*3 + 6;
            y_right <= (seed_counter + 1) mod 2 * OBJ_SIZE*3 + 6;
				
            rand_left <= (rand_left * 5 + rand_right * 3 + 7) mod 97;
            rand_right <= (rand_right * 7 + rand_left * 2 + 5) mod 89;

            x_left <= POS_LEFT(rand_left mod 2);
            x_right <= POS_RIGHT(rand_right mod 2);

            obj_passed_left <= '0';
            obj_passed_right <= '0';
            timer_left <= 0;
            timer_right <= 0;

        elsif rising_edge(clk) then
            seed_counter <= (seed_counter + 1) mod 2;
				if first_game = '0' then
					y_left <= seed_counter * OBJ_SIZE*3 + 6;
					y_right <= (seed_counter + 1) mod 2 * OBJ_SIZE*3 + 6;
					
					rand_left <= (rand_left * 5 + rand_right * 3 + 7) mod 97;
					rand_right <= (rand_right * 7 + rand_left * 2 + 5) mod 89;

					x_left <= POS_LEFT(rand_left mod 2);
					x_right <= POS_RIGHT(rand_right mod 2);

					first_game <= '1';
				end if;
				
            if gameover = '0' then
					 turtle_speed <= SPEED + 2 * (to_integer(unsigned(score_num)) / MIN_PONTOS);
                obj_passed_left <= '0';
                obj_passed_right <= '0';

                -------------------------------------------------
                -- tartaruga do lado esquerdo
                -------------------------------------------------
                if y_left < SCREEN_H - OBJ_SIZE then
                    y_left <= y_left + turtle_speed;
                else
                    -- tartaruga passou completamente da tela
                    obj_passed_left <= '1';

							timer_left <= 0;
							y_left <= 0;
							rand_left <= (rand_left * 7 + 3) mod 97;
							x_left <= POS_LEFT(rand_left mod 2);
                    
                end if;

                -------------------------------------------------
                -- tartaruga do lado direito
                -------------------------------------------------
                if y_right < SCREEN_H - OBJ_SIZE then
                    y_right <= y_right + turtle_speed;
                else
                    -- tartaruga passou completamente da tela
                    obj_passed_right <= '1';

							timer_right <= 0;
							y_right <= 0;
							rand_right <= (rand_right * 11 + 5) mod 89;
							x_right <= POS_RIGHT(rand_right mod 2);
                    
                end if;
            end if;
        end if;
    end process;

    -------------------------------------------------
    -- Desenho dos tartarugas
    -------------------------------------------------
    process (coluna, linha, x_left, y_left, x_right, y_right)
        variable col_int, lin_int : integer;
        variable x, y : integer;
        variable pixel_on : std_logic := '0';
    begin
        col_int := to_integer(unsigned(coluna));
        lin_int := to_integer(unsigned(linha));
        pixel_on := '0';

        -- tartaruga do lado esquerdo
        if (col_int >= x_left and col_int < x_left + OBJ_SIZE) and
            (lin_int >= y_left and lin_int < y_left + OBJ_SIZE) then
            x := col_int - x_left;
            y := lin_int - y_left;
            if turtle(y, x) = '1' then
                pixel_on := '1';
            end if;
        end if;

        -- tartaruga do lado direito
        if (col_int >= x_right and col_int < x_right + OBJ_SIZE) and
            (lin_int >= y_right and lin_int < y_right + OBJ_SIZE) then
            x := col_int - x_right;
            y := lin_int - y_right;
            if turtle(y, x) = '1' then
                pixel_on := '1';
            end if;
        end if;

        pixel_turtles <= pixel_on;
    end process;

    x_left_out <= x_left;
    y_left_out <= y_left;
    x_right_out <= x_right;
    y_right_out <= y_right;

end behavior;