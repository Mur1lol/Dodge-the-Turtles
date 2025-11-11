library ieee;
use ieee.std_logic_1164.all;

entity layout is
    port (
        coluna : in std_logic_vector(9 downto 0);
        linha : in std_logic_vector(9 downto 0);
        pixel_layout : out std_logic
    );
end layout;

architecture behavior of layout is
begin
    process (coluna, linha)
    begin
        -- cria borda em 640*480
        -- bordas externas
        if (linha = 10d"1" or linha = 10d"479" or coluna = 10d"0" or coluna = 10d"638" or
            linha = 10d"3" or linha = 10d"477" or coluna = 10d"2" or coluna = 10d"636") then
            pixel_layout <= '1';

            -- linha inferior da área de jogo
        elsif (linha = 10d"408" and coluna > 10d"3" and coluna < 10d"637") then
            pixel_layout <= '1';

            -- linha central
        elsif (coluna = 10d"320" and linha > 10d"3" and linha < 10d"408") then
            pixel_layout <= '1';

            -- divisões verticais do placar
        elsif (coluna = 10d"220" and linha >= 10d"408" and linha <= 10d"477") or
            (coluna = 10d"420" and linha >= 10d"408" and linha <= 10d"477") then
            pixel_layout <= '1';

        else
            pixel_layout <= '0';
        end if;
    end process;
end behavior;