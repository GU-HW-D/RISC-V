library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;
    use work.array_pkg.all;

entity and_n is
    generic (
        nb_bits : natural := 2
    );
    port (
        data_i : in    std_logic_vector(nb_bits - 1 downto 0);
        data_o : out   std_logic
    );
end entity and_n;

architecture and_n_arch of and_n is

    component and_gate is
        generic (
            nb_bits : natural := 2
        );
        port (
            data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data_o  : out   std_logic_vector(nb_bits - 1 downto 0)
        );
    end component and_gate;

    signal and_s : std_logic_vector(nb_bits downto 0);

begin

    and_s(0) <= '0';

    g1 : for i in 0 to nb_bits - 1 generate

        andg : component and_gate
            generic map (
                nb_bits => 1
            )
            port map (
                data1_i => and_s(i downto i),
                data2_i => data_i(i downto i),
                data_o  => and_s(i + 1 downto i + 1)
            );

    end generate g1;

    data_o <= and_s(nb_bits);

end architecture and_n_arch;
