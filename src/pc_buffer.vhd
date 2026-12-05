library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity pc_buffer is
    port (
        clk  : in    std_logic;
        pc_i : in    std_logic_vector(31 downto 0);
        pc_o : out   std_logic_vector(31 downto 0)
    );
end entity pc_buffer;

architecture pc_buffer_arch of pc_buffer is

begin

    pc_buffer_proc : process (clk) is
    begin

        if rising_edge(clk) then
            pc_o <= pc_i;
        end if;

    end process pc_buffer_proc;

end architecture pc_buffer_arch;
