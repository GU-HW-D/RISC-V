library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;
    use work.array_pkg.all;

entity alu is
    generic (
        n            : natural := 32;
        nb_ctrl_bits : natural := 2
    );
    port (
        data_a_i : in    std_logic_vector(n - 1 downto 0);
        data_b_i : in    std_logic_vector(n - 1 downto 0);
        ctrl_i   : in    std_logic_vector(nb_ctrl_bits - 1 downto 0);
        res_o    : out   std_logic_vector(n - 1 downto 0);
        flags    : out   std_logic_vector(3 downto 0)
    );
end entity alu;

architecture alu_arch of alu is

    component and_gate is
        generic (
            nb_bits : natural := 2
        );
        port (
            data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data_o  : out   std_logic_vector(nb_bits - 1 downto 0)
        );
    end component and_gate;

    component not_gate is
        generic (
            nb_bits : natural := 2
        );
        port (
            data_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data_o : out   std_logic_vector(nb_bits - 1 downto 0)
        );
    end component not_gate;

    component or_gate is
        generic (
            nb_bits : natural := 2
        );
        port (
            data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data_o  : out   std_logic_vector(nb_bits - 1 downto 0)
        );
    end component or_gate;

    component xor_gate is
        generic (
            nb_bits : natural := 2
        );
        port (
            data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data_o  : out   std_logic_vector(nb_bits - 1 downto 0)
        );
    end component xor_gate;

    component xnor_gate is
        generic (
            nb_bits : natural := 2
        );
        port (
            data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data_o  : out   std_logic_vector(nb_bits - 1 downto 0)
        );
    end component xnor_gate;

    component mux is
        generic (
            nb_data_bits : natural := 32;
            nb_ctrl_bits : natural := 2
        );
        port (
            ctrl_i : in    std_logic_vector(nb_ctrl_bits - 1 downto 0);
            data_i : in    data_array(0 to 2 ** nb_ctrl_bits - 1)(N - 1 downto 0);
            data_o : out   std_logic_vector(N - 1 downto 0)
        );
    end component mux;

    component adder is
        generic (
            nb_bits : natural := 2
        );
        port (
            data1_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data2_i : in    std_logic_vector(nb_bits - 1 downto 0);
            carry_i : in    std_logic;
            res_o   : out   std_logic_vector(nb_bits - 1 downto 0);
            carry_o : out   std_logic
        );
    end component adder;

    component and_n is
        generic (
            nb_bits : natural := 2
        );
        port (
            data_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data_o : out   std_logic
        );
    end component and_n;

    component xnor_n is
        generic (
            nb_bits : natural := 2
        );
        port (
            data_i : in    std_logic_vector(nb_bits - 1 downto 0);
            data_o : out   std_logic
        );
    end component xnor_n;

    signal flag_n_s         : std_logic;
    signal flag_z_s         : std_logic;
    signal flag_c_s         : std_logic_vector(0 downto 0);
    signal flag_v_s         : std_logic;
    signal data_b_not_s     : std_logic_vector(n - 1 downto 0);
    signal data_b_not_arr_s : data_array(0 to 1)(n - 1 downto 0);
    signal data_b_mux0_s    : std_logic_vector(n - 1 downto 0);
    signal res_add0_s       : std_logic_vector(n - 1 downto 0);
    signal res_and0_s       : std_logic_vector(n - 1 downto 0);
    signal res_or0_s        : std_logic_vector(n - 1 downto 0);
    signal carry_s          : std_logic;
    signal carry_vect_s     : std_logic_vector(0 downto 0);
    signal res_s            : data_array(0 to 2 ** nb_ctrl_bits - 1)(n - 1 downto 0);
    signal res_mux1_s       : std_logic_vector(n - 1 downto 0);
    signal res_not1_s       : std_logic_vector(n - 1 downto 0);
    signal ctrl_1_not_s     : std_logic_vector(0 downto 0);
    signal res_xor0_s       : std_logic_vector(0 downto 0);
    signal xnor_n_i_s       : std_logic_vector(n - 1 downto 0);
    signal xnor_n_o_s       : std_logic;
    signal and_n_1_i_s      : std_logic_vector(2 downto 0);

begin

    not_gate0 : component not_gate
        generic map (
            nb_bits => n
        )
        port map (
            data_i => data_b_i,
            data_o => data_b_not_s
        );

    data_b_not_arr_s(0) <= data_b_i;
    data_b_not_arr_s(1) <= data_b_not_s;

    mux0 : component mux
        generic map (
            nb_data_bits => n,
            nb_ctrl_bits => 1
        )
        port map (
            ctrl_i => ctrl_i(1 downto 1),
            data_i => data_b_not_arr_s,
            data_o => data_b_mux0_s
        );

    add0 : component adder
        generic map (
            nb_bits => n
        )
        port map (
            data1_i => data_a_i,
            data2_i => data_b_mux0_s,
            carry_i => ctrl_i(0),
            res_o   => res_add0_s,
            carry_o => carry_s
        );

    and_gate0 : component and_gate
        generic map (
            nb_bits => n
        )
        port map (
            data1_i => data_a_i,
            data2_i => data_b_i,
            data_o  => res_and0_s
        );

    or_gate0 : component or_gate
        generic map (
            nb_bits => n
        )
        port map (
            data1_i => data_a_i,
            data2_i => data_b_i,
            data_o  => res_or0_s
        );

    res_s(0) <= res_add0_s;
    res_s(1) <= res_add0_s;
    res_s(2) <= res_and0_s;
    res_s(3) <= res_or0_s;

    mux1 : component mux
        generic map (
            nb_data_bits => n,
            nb_ctrl_bits => nb_ctrl_bits
        )
        port map (
            ctrl_i => ctrl_i,
            data_i => res_s,
            data_o => res_mux1_s
        );

    flag_n_s <= res_mux1_s(0);

    not_gate1 : component not_gate
        generic map (
            nb_bits => n
        )
        port map (
            data_i => res_mux1_s,
            data_o => res_not1_s
        );

    and_n0 : component and_n
        generic map (
            nb_bits => n
        )
        port map (
            data_i => res_not1_s,
            data_o => flag_z_s
        );

    not_gate2 : component not_gate
        generic map (
            nb_bits => 1
        )
        port map (
            data_i => ctrl_i(0 downto 0),
            data_o => ctrl_1_not_s
        );

    carry_vect_s(0) <= carry_s;

    and_gate1 : component and_gate
        generic map (
            nb_bits => 1
        )
        port map (
            data1_i => ctrl_1_not_s,
            data2_i => carry_vect_s,
            data_o  => flag_c_s
        );

    xor_gate0 : component xor_gate
        generic map (
            nb_bits => 1
        )
        port map (
            data1_i => data_a_i(0 downto 0),
            data2_i => data_b_i(0 downto 0),
            data_o  => res_xor0_s
        );

    xnor_n_i_s(0) <= data_a_i(0);
    xnor_n_i_s(1) <= data_b_i(0);
    xnor_n_i_s(2) <= ctrl_i(1);

    xnor_n0 : component xnor_n
        generic map (
            nb_bits => n
        )
        port map (
            data_i => xnor_n_i_s,
            data_o => xnor_n_o_s
        );

    and_n_1_i_s(0) <= xnor_n_o_s;
    and_n_1_i_s(1) <= res_xor0_s(0);
    and_n_1_i_s(2) <= xnor_n_o_s;

    and_n1 : component and_n
        generic map (
            nb_bits => 3
        )
        port map (
            data_i => and_n_1_i_s,
            data_o => flag_v_s
        );

    flags(0) <= flag_n_s;
    flags(1) <= flag_z_s;
    flags(2) <= flag_c_s(0);
    flags(3) <= flag_v_s;

end architecture alu_arch;
