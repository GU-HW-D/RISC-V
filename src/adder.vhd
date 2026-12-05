library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity adder is
    generic (
        nb_bits : natural := 2
    );
    port (
        data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
        data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
        carry_i : in    std_logic;
        res_o   : out   std_logic_vector(nb_bits - 1 downto 0);
        carry_o : out   std_logic
    );
end entity adder;

architecture adder_arch of adder is

    component full_adder is
        port (
            fh_data1_i : in    std_logic;
            fh_data2_i : in    std_logic;
            fh_c_i     : in    std_logic;
            fh_s_o     : out   std_logic;
            fh_c_o     : out   std_logic
        );
    end component full_adder;

    signal carry_s : std_logic_vector(nb_bits - 1 downto 0);

begin

    adder0 : component full_adder
        port map (
            fh_data1_i => data1_i(0),
            fh_data2_i => data2_i(0),
            fh_c_i     => '0',
            fh_s_o     => res_o(0),
            fh_c_o     => carry_s(0)
        );

    g1 : for i in 1 to nb_bits - 1 generate

        adderg : component full_adder
            port map (
                fh_data1_i => data1_i(i),
                fh_data2_i => data2_i(i),
                fh_c_i     => carry_s(i - 1),
                fh_s_o     => res_o(1),
                fh_c_o     => carry_s(1)
            );

    end generate g1;

    carry_o <= carry_s(nb_bits - 1);

end architecture adder_arch;
