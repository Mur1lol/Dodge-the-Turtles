library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity collision is
    port (
        clk : in std_logic;
        reset : in std_logic;

        -- Posições dos jogadores
        p1_x, p1_y : in integer;
        p2_x, p2_y : in integer;

        -- Posições dos objetos
        obj_left_x, obj_left_y : in integer;
        obj_right_x, obj_right_y : in integer;

        -- Saídas de colisão
        hit_p1 : out std_logic;
        hit_p2 : out std_logic;
        game_over : out std_logic
    );
end collision;

architecture behavior of collision is
    constant PLAYER_W : integer := 32;
    constant PLAYER_H : integer := 32;
    constant OBJ_W : integer := 32;
    constant OBJ_H : integer := 32;

    signal col_p1, col_p2 : std_logic := '0';
    signal freeze : std_logic := '0';
begin

    -------------------------------------------------
    -- Detecção de colisão
    -------------------------------------------------
    process (clk, reset)
    begin
        if reset = '1' then
            col_p1 <= '0';
            col_p2 <= '0';
            freeze <= '0';

        elsif rising_edge(clk) then
            if freeze = '0' then
                -------------------------------------------------
                -- Player 1 vs Objeto Esquerdo
                -------------------------------------------------
                if (p1_x < obj_left_x + OBJ_W) and
                    (p1_x + PLAYER_W > obj_left_x) and
                    (p1_y < obj_left_y + OBJ_H) and
                    (p1_y + PLAYER_H > obj_left_y) then
                    col_p1 <= '1';
                else
                    col_p1 <= '0';
                end if;

                -------------------------------------------------
                -- Player 2 vs Objeto Direito
                -------------------------------------------------
                if (p2_x < obj_right_x + OBJ_W) and
                    (p2_x + PLAYER_W > obj_right_x) and
                    (p2_y < obj_right_y + OBJ_H) and
                    (p2_y + PLAYER_H > obj_right_y) then
                    col_p2 <= '1';
                else
                    col_p2 <= '0';
                end if;

                -- Se qualquer um colidiu, congela o jogo
                if col_p1 = '1' or col_p2 = '1' then
                    freeze <= '1';
                end if;
            end if;
        end if;
    end process;

    hit_p1 <= col_p1;
    hit_p2 <= col_p2;
    game_over <= freeze;

end behavior;