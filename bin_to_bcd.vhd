library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bin_to_bcd is
    port (
        bin_in : in std_logic_vector(7 downto 0); -- entrada binária (0–255)
        unidade : out std_logic_vector(3 downto 0); -- dígito das unidades
        dezena : out std_logic_vector(3 downto 0) -- dígito das dezenas

    );
end bin_to_bcd;

architecture behavior of bin_to_bcd is
    signal value : integer range 0 to 255;
    signal d, u : integer range 0 to 9;
begin

    process (bin_in)
    begin
        value <= to_integer(unsigned(bin_in));

        -- Calcula os dígitos
        d <= (value / 10) mod 10; -- dezena
        u <= value mod 10; -- unidade

        -- Converte para STD_LOGIC_VECTOR
        dezena <= std_logic_vector(to_unsigned(d, 4));
        unidade <= std_logic_vector(to_unsigned(u, 4));
    end process;

end behavior;