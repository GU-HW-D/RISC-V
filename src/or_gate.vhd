library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity or_gate is
    generic (
        nb_bits : natural := 2
    );
    port (
        data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
        data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
        data_o  : out   std_logic_vector(nb_bits - 1 downto 0)
    );
end entity or_gate;

architecture or_gate_arch of or_gate is

begin

    data_o <= data1_i or data2_i;

end architecture or_gate_arch;
