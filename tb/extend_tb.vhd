library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity extend_tb is
end entity extend_tb;

architecture extend_tb_arch of extend_tb is

    component extend is
        generic (
            nb_bits_in  : natural := 12;
            nb_bits_out : natural := 32
        );
        port (
            data_i : in    std_logic_vector(nb_bits_in - 1 downto 0);
            data_o : out   std_logic_vector(nb_bits_out - 1 downto 0)
        );
    end component extend;

    signal data_i_s : std_logic_vector(11 downto 0);
    signal data_o_s : std_logic_vector(31 downto 0);

begin

    extend0 : component extend
        port map (
            data_i => data_i_s,
            data_o => data_o_s
        );

    tb : process is
    begin

        data_i_s <= x"005";
        wait for 100 ns;
        data_i_s <= x"FF5";
        wait for 100 ns;
        data_i_s <= x"108";
        wait for 100 ns;
        data_i_s <= x"F05";
        wait for 100 ns;
        wait;

    end process tb;

end architecture extend_tb_arch;


