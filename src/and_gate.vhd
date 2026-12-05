library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity and_gate is
    generic (
        nb_bits : natural := 2
    );
    port (
        data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
        data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
        data_o  : out   std_logic_vector(nb_bits - 1 downto 0)
    );
end entity and_gate;

architecture and_gate_arch of and_gate is

begin

    data_o <= data1_i and data2_i;

end architecture and_gate_arch;
