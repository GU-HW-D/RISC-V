library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity xor_gate is
    generic (
        nb_bits : natural := 2
    );
    port (
        data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
        data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
        data_o  : out   std_logic_vector(nb_bits - 1 downto 0)
    );
end entity xor_gate;

architecture xor_gate_arch of xor_gate is

begin

    data_o <= data1_i xor data2_i;

end architecture xor_gate_arch;
