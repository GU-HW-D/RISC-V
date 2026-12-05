library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;
    use work.array_pkg.all;

entity xnor_n is
    generic (
        nb_bits : natural := 2
    );
    port (
        data_i : in    std_logic_vector(nb_bits - 1 downto 0);
        data_o : out   std_logic
    );
end entity xnor_n;

architecture xnor_n_arch of xnor_n is

    component xnor_gate is
        generic (
            nb_bits : natural := 2
        );
        port (
            data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data_o  : out   std_logic_vector(nb_bits - 1 downto 0)
        );
    end component xnor_gate;

    signal xnor_s : std_logic_vector(nb_bits - 1 downto 0);

begin

    xnor0 : component xnor_gate
        generic map (
            nb_bits => 1,
        )
        port map (
            data1_i => data_i(0),
            data2_i => data_i(1),
            data_o  => xnor_s(0)
        );

    g1 : for i in 1 to nb_bits - 1 generate

        xnorg : component xnor_gate
            port map (
                data1_i => xnor_s(i - 1),
                data2_i => data_s(i + 1),
                data_o  => xnor_s(i)
            );

    end generate g1;

    data_o <= xnor_s(nb_bits - 1);

end architecture xnor_n_arch;
