library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity text_display is
    port (
        coluna : in std_logic_vector(9 downto 0);
        linha : in std_logic_vector(9 downto 0);
        score_in : in std_logic_vector(23 downto 0);
        hit_p1 : in std_logic;
        hit_p2 : in std_logic;
        pixel_text : out std_logic
    );
end text_display;

architecture behavior of text_display is

    component font_rom
        port (
            char_code : in std_logic_vector(7 downto 0);
            row : in std_logic_vector(2 downto 0);
            data : out std_logic_vector(7 downto 0)
        );
    end component;

    constant PLAYER1_X : integer := 78; -- 0+78 
    constant PLAYER2_X : integer := 498;-- 420+78
    constant SCORE_X : integer := 310;
    constant TEXT_Y : integer := 440;

    type string_array is array (0 to 7) of std_logic_vector(7 downto 0);
    constant PLAYER1_TEXT : string_array :=
    (x"50", x"4C", x"41", x"59", x"45", x"52", x"20", x"31");
    constant PLAYER2_TEXT : string_array :=
    (x"50", x"4C", x"41", x"59", x"45", x"52", x"20", x"32");
    constant GAMEOVER_TEXT : string_array :=
    (x"47", x"41", x"4D", x"45", x"4F", x"56", x"45", x"52");

    type score_array is array (0 to 2) of std_logic_vector(7 downto 0);
    --    CONSTANT SCORE_TEXT : score_array := (x"30", x"30", x"30");
    -- Extraindo cada dígito ASCII
    signal score_1, score_2, score_3 : std_logic_vector(7 downto 0);

    signal char_code : std_logic_vector(7 downto 0);
    signal row : std_logic_vector(2 downto 0);
    signal font_data : std_logic_vector(7 downto 0);
    signal pixel_on : std_logic := '0';

begin

    inst_font : font_rom
    port map(
        char_code => char_code,
        row => row,
        data => font_data
    );

    process (coluna, linha, score_in, hit_p1, hit_p2, font_data)
        -- usamos variáveis aqui
        variable col_int, lin_int : integer;
        variable char_index : integer;
        variable x_local, y_local : integer;
    begin
        -- conversões
        col_int := to_integer(unsigned(coluna));
        lin_int := to_integer(unsigned(linha));
        pixel_on <= '0';

        score_1 <= score_in(23 downto 16); -- centena
        score_2 <= score_in(15 downto 8); -- dezena
        score_3 <= score_in(7 downto 0); -- unidade

        -- linha dentro do caractere
        y_local := lin_int - TEXT_Y;
        if (y_local >= 0 and y_local < 8) then
            row <= std_logic_vector(to_unsigned(y_local, 3));
        else
            row <= (others => '0');
        end if;

        --------------------------------------------------
        -- PLAYER 1
        --------------------------------------------------
        if (lin_int >= TEXT_Y and lin_int < TEXT_Y + 8) and
            (col_int >= PLAYER1_X and col_int < PLAYER1_X + 8 * 8) then

            char_index := (col_int - PLAYER1_X) / 8;
            x_local := (col_int - PLAYER1_X) mod 8;

            char_code <= PLAYER1_TEXT(char_index);
            if hit_p1 = '1' then
                char_code <= GAMEOVER_TEXT(char_index);
            end if;

            if font_data(7 - x_local) = '1' then
                pixel_on <= '1';
            end if;

            --------------------------------------------------
            -- SCORE “000”
            --------------------------------------------------
        elsif (lin_int >= TEXT_Y and lin_int < TEXT_Y + 8) and
            (col_int >= SCORE_X and col_int < SCORE_X + 3 * 8) then

            char_index := (col_int - SCORE_X) / 8;
            x_local := (col_int - SCORE_X) mod 8;

            case char_index is
                when 0 => char_code <= score_1;
                when 1 => char_code <= score_2;
                when 2 => char_code <= score_3;
                when others => char_code <= x"20"; -- espaço
            end case;

            -- char_code <= SCORE_TEXT(char_index);
            if font_data(7 - x_local) = '1' then
                pixel_on <= '1';
            end if;

            --------------------------------------------------
            -- PLAYER 2
            --------------------------------------------------
        elsif (lin_int >= TEXT_Y and lin_int < TEXT_Y + 8) and
            (col_int >= PLAYER2_X and col_int < PLAYER2_X + 8 * 8) then

            char_index := (col_int - PLAYER2_X) / 8;
            x_local := (col_int - PLAYER2_X) mod 8;

            char_code <= PLAYER2_TEXT(char_index);
            if hit_p2 = '1' then
                char_code <= GAMEOVER_TEXT(char_index);
            end if;

            if font_data(7 - x_local) = '1' then
                pixel_on <= '1';
            end if;

        else
            char_code <= (others => '0');
        end if;

        pixel_text <= pixel_on;
    end process;
end behavior;