library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity xorbench is
end xorbench;

architecture tb of xorbench is

    component xor_gate is
        port (
            a : in  STD_LOGIC;
            b : in  STD_LOGIC;
            q : out STD_LOGIC
        );
    end component;

    signal a_in, b_in, q_out : STD_LOGIC;

begin

    uut: xor_gate port map (a, b, q);

     process
    begin
        a_in <= '0';
        b_in <= '0';
        wait for 100 ns;
        assert (q_out = '0') report "fail!" severity error;

        a_in <= '0';
        b_in <= '1';
        wait for 100 ns;
        assert (q_out = '1') report "fail!" severity error;

        a_in <= '1';
        b_in <= '0';
        wait for 100 ns;
        assert (q_out = '1') report "fail!" severity error;

        a_in <= '1';
        b_in <= '1';
        wait for 100 ns;
        assert (q_out = '0') report "fail!" severity error;

        a_in <= '0';
        b_in <= '0';
        assert (q_out = '0');

        assert false report "Test done" severity error;

        wait;
    end process;

end tb;

