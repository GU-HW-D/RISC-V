library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;

entity instr_mem is
    port (
        pc_i    : in    std_logic_vector(31 downto 0);
        instr_o : out   std_logic_vector(31 downto 0);

        charge_clk_i  : in    std_logic;
        charge_addr_i : in    std_logic_vector(31 downto 0);
        charge_data_i : in    std_logic_vector(31 downto 0)
    );
end entity instr_mem;

architecture instr_mem_arch of instr_mem is

    type t_mem is array(0 to 31) of std_logic_vector(31 downto 0);

    signal mem_s : t_mem;

begin

    mem0 : process (charge_clk_i) is
    begin

        if (rising_edge(charge_clk_i)) then
            mem_s(to_integer(unsigned(charge_addr_i))) <= charge_data_i;
        end if;

    end process mem0;

    instr_o <= mem_s(to_integer(unsigned(pc_i)));

end architecture instr_mem_arch;
