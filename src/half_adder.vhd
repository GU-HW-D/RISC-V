library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity half_adder is
    port (
        data1_i : in    std_logic;
        data2_i : in    std_logic;
        s_o     : out   std_logic;
        c_o     : out   std_logic
    );
end entity half_adder;

architecture half_adder_arch of half_adder is

begin

    s_o <= data1_i and data2_i;
    c_o <= data1_i and data2_i;

end architecture half_adder_arch;
