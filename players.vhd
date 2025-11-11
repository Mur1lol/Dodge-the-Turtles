library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity players is
    port (
        coluna : in std_logic_vector(9 downto 0);
        linha : in std_logic_vector(9 downto 0);
        sw1 : in std_logic; -- controle do Player 1
        sw2 : in std_logic; -- controle do Player 2
        gameover : in std_logic;
        pixel_players : out std_logic;
        p1_x_out : out integer;
        p1_y_out : out integer;
        p2_x_out : out integer;
        p2_y_out : out integer
    );
end players;

architecture behavior of players is

    -- Declaração do componente mario
    component mario
        port (
            coluna : in std_logic_vector(9 downto 0);
            linha : in std_logic_vector(9 downto 0);
            base_x : in integer;
            base_y : in integer;
            flip : in std_logic;
            pixel_mario : out std_logic
        );
    end component;

    -- Posições base dos jogadores
    constant BASE_Y : integer := 360; -- altura dos jogadores

    -- Player 1
    constant P1_LEFT_X : integer := 60;
    constant P1_RIGHT_X : integer := 220;

    -- Player 2
    constant P2_LEFT_X : integer := 380;
    constant P2_RIGHT_X : integer := 540;

    -- Sinais internos para sprites
    signal p1_pixel, p2_pixel : std_logic;
    signal p1_x, p2_x : integer;
    signal flip_p1, flip_p2 : std_logic;

begin

    -------------------------------------------------
    -- Seleção da posição de cada jogador
    -------------------------------------------------
    process (sw1, sw2)
    begin
        if gameover = '0' then
            -- Player 1 (lado esquerdo, olhando para direita)
            if sw1 = '0' then
                p1_x <= P1_LEFT_X;
                flip_p1 <= '1';
            else
                p1_x <= P1_RIGHT_X;
                flip_p1 <= '0';
            end if;

            -- Player 2 (lado direito, olhando para esquerda)
            if sw2 = '0' then
                p2_x <= P2_LEFT_X;
                flip_p2 <= '1';
            else
                p2_x <= P2_RIGHT_X;
                flip_p2 <= '0';
            end if;
        end if;
    end process;

    -------------------------------------------------
    -- Instâncias dos dois jogadores (Mario)
    -------------------------------------------------
    mario_p1 : mario
    port map(
        coluna => coluna,
        linha => linha,
        base_x => p1_x,
        base_y => BASE_Y,
        flip => flip_p1, -- Player 1 olha para a direita
        pixel_mario => p1_pixel
    );

    mario_p2 : mario
    port map(
        coluna => coluna,
        linha => linha,
        base_x => p2_x,
        base_y => BASE_Y,
        flip => flip_p2, -- Player 2 olha para a esquerda
        pixel_mario => p2_pixel
    );

    -------------------------------------------------
    -- Combinação das saídas
    -------------------------------------------------
    pixel_players <= p1_pixel or p2_pixel;
    p1_x_out <= p1_x;
    p1_y_out <= BASE_Y;
    p2_x_out <= p2_x;
    p2_y_out <= BASE_Y;

end behavior;