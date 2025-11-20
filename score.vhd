library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity score is
    port (
        clk : in std_logic;
        reset : in std_logic;
        obj_passed_left : in std_logic;
        obj_passed_right : in std_logic;
        score_digits : out std_logic_vector(23 downto 0); -- 3 dígitos ASCII
		  score_number : out std_logic_vector(10 downto 0) -- 11 bits
    );
end score;

architecture behavior of score is

    signal score_value : integer range 0 to 999 := 0;
    signal d1, d2, d3 : integer range 0 to 9 := 0; -- centenas, dezenas, unidades

begin

    -------------------------------------------------
    -- Atualização do placar
    -------------------------------------------------
    process (clk, reset)
    begin
        if reset = '1' then
            score_value <= 0;

        elsif rising_edge(clk) then
            -- Incrementa ao detectar objetos que passaram
            if obj_passed_left = '1' then
                if score_value < 999 then
                    score_value <= score_value + 1;
                end if;
            end if;

            if obj_passed_right = '1' then
                if score_value < 999 then
                    score_value <= score_value + 1;
                end if;
            end if;
        end if;
    end process;

    -------------------------------------------------
    -- Conversão de valor para 3 dígitos ASCII
    -------------------------------------------------
    process (score_value)
        variable val : integer;
    begin
        val := score_value;
        d1 <= val / 100;
        d2 <= (val / 10) mod 10;
        d3 <= val mod 10;
    end process;

    -- Saída em formato ASCII (0x30 = '0')
    score_digits <= std_logic_vector(to_unsigned(d1 + 48, 8)) &
        std_logic_vector(to_unsigned(d2 + 48, 8)) &
        std_logic_vector(to_unsigned(d3 + 48, 8));
	 score_number <= std_logic_vector(to_unsigned(score_value, 11));

end behavior;