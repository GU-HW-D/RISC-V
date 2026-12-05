library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity instr_mem_tb is
end entity instr_mem_tb;

architecture instr_mem_tb_arch of instr_mem_tb is

    component instr_mem is
        port (
            pc_i    : in    std_logic_vector(31 downto 0);
            instr_o : out   std_logic_vector(31 downto 0);

            charge_clk_i  : in    std_logic;
            charge_addr_i : in    std_logic_vector(31 downto 0);
            charge_data_i : in    std_logic_vector(31 downto 0)
        );
    end component instr_mem;

    signal pc_i_s    : std_logic_vector(31 downto 0) := x"00000001"; -- (others => '0')
    signal instr_o_s : std_logic_vector(31 downto 0);

    signal charge_clk_i_s  : std_logic                     := '0';
    signal charge_addr_i_s : std_logic_vector(31 downto 0) := x"00000000";
    signal charge_data_i_s : std_logic_vector(31 downto 0) := x"00000000";

begin

    instr_mem0 : component instr_mem
        port map (
            pc_i          => pc_i_s,
            instr_o       => instr_o_s,
            charge_clk_i  => charge_clk_i_s,
            charge_addr_i => charge_addr_i_s,
            charge_data_i => charge_data_i_s
        );

    tb : process is
    begin

        charge_data_i_s <= x"00000010";
        wait for 100 ns;
        charge_clk_i_s  <= not charge_clk_i_s;
        wait for 100 ns;
        charge_clk_i_s  <= not charge_clk_i_s;
        wait for 50 ns;
        charge_data_i_s <= x"00000020";
        charge_addr_i_s <= x"00000001";
        wait for 50 ns;
        charge_clk_i_s  <= not charge_clk_i_s;
        wait for 100 ns;

        wait;

    end process tb;

end architecture instr_mem_tb_arch;
