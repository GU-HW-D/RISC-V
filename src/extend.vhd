library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity extend is
    generic (
        nb_bits_in  : natural := 12;
        nb_bits_out : natural := 32
    );
    port (
        data_i : in    std_logic_vector(nb_bits_in - 1 downto 0);
        data_o : out   std_logic_vector(nb_bits_out - 1 downto 0)
    );
end entity extend;

architecture extend_arch of extend is

begin

    data_o(nb_bits_in - 1 downto 0)               <= data_i;
    data_o(nb_bits_out - 1 downto nb_bits_in - 2) <= (others => data_i(0));

end architecture extend_arch;
