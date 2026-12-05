library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity pc_buffer_tb is
end entity pc_buffer_tb;

architecture pc_buffer_tb_arch of pc_buffer_tb is

    component pc_buffer is
        port (
            clk  : in    std_logic;
            pc_i : in    std_logic_vector(31 downto 0);
            pc_o : out   std_logic_vector(31 downto 0)
        );
    end component pc_buffer;

    signal clk_s  : std_logic                     := '0';
    signal pc_i_s : std_logic_vector(31 downto 0) := x"00000038";
    signal pc_o_s : std_logic_vector(31 downto 0);

begin

    pc_buffer0 : component pc_buffer
        port map (
            clk  => clk_s,
            pc_i => pc_i_s,
            pc_o => pc_o_s
        );

    tb : process is
    begin

        wait for 100 ns;
        clk_s  <= not clk_s;
        wait for 50 ns;
        pc_i_s <= x"00000057";
        wait for 50 ns;
        clk_s  <= not clk_s;
        wait for 100 ns;
        clk_s  <= not clk_s;
        wait for 100 ns;
        clk_s  <= not clk_s;
        wait;

    end process tb;

end architecture pc_buffer_tb_arch;
