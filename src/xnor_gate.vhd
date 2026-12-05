library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity xnor_gate is
    generic (
        nb_bits : natural := 2
    );
    port (
        data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
        data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
        data_o  : out   std_logic_vector(nb_bits - 1 downto 0)
    );
end entity xnor_gate;

architecture xnor_gate_arch of xnor_gate is

begin

    data_o <= data1_i xnor data2_i;

end architecture xnor_gate_arch;
