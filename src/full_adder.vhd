library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity full_adder is
    port (
        fh_data1_i : in    std_logic;
        fh_data2_i : in    std_logic;
        fh_c_i     : in    std_logic;
        fh_s_o     : out   std_logic;
        fh_c_o     : out   std_logic
    );
end entity full_adder;

architecture full_adder_arch of full_adder is

    component half_adder is
        port (
            data1_i : in    std_logic;
            data2_i : in    std_logic;
            s_o     : out   std_logic;
            c_o     : out   std_logic
        );
    end component half_adder;

    component or_gate is
        generic (
            nb_bits : natural := 2
        );
        port (
            data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data_o  : out   std_logic_vector(nb_bits - 1 downto 0)
        );
    end component or_gate;

    signal ha1s_to_ha2a : std_logic;
    signal ha1c_to_org  : std_logic;
    signal ha2c_to_org  : std_logic;
    signal carry_s      : std_logic_vector(0 downto 0);

begin

    half1 : component half_adder
        port map (
            data1_i => fh_data1_i,
            data2_i => fh_c_i,
            s_o     => ha1s_to_ha2a,
            c_o     => ha1c_to_org
        );

    half2 : component half_adder
        port map (
            data1_i => ha1s_to_ha2a,
            data2_i => fh_data2_i,
            s_o     => fh_s_o,
            c_o     => ha2c_to_org
        );

    org : component or_gate
        generic map (
            nb_bits => 1
        )
        port map (
            data1_i => (0 => ha1c_to_org),
            data2_i => (0 => ha2c_to_org),
            data_o  => carry_s
        );

    fh_c_o <= carry_s(0);

end architecture full_adder_arch;
