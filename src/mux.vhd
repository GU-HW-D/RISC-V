library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;
    use work.array_pkg.all;

entity mux is
    generic (
        nb_data_bits : natural := 32;
        nb_ctrl_bits : natural := 2
    );
    port (
        ctrl_i : in    std_logic_vector(nb_ctrl_bits - 1 downto 0);
        data_i : in    data_array(0 to 2 ** nb_ctrl_bits - 1)(nb_data_bits - 1 downto 0);
        data_o : out   std_logic_vector(nb_data_bits - 1 downto 0)
    );
end entity mux;

architecture mux_arch of mux is

begin

    data_o <= data_i(to_integer(unsigned(ctrl_i)));

end architecture mux_arch;
