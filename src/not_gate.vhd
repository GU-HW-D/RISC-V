library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity not_gate is
    generic (
        nb_bits : natural := 2
    );
    port (
        data_i : in    std_logic_vector(nb_bits - 1 downto 0);
        data_o : out   std_logic_vector(nb_bits - 1 downto 0)
    );
end entity not_gate;

architecture not_gate_arch of not_gate is

begin

    data_o <= not (data_i);

end architecture not_gate_arch;