library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity orbench is
end orbench;

architecture tb of orbench is

    component orgate is
        port (
            a : in  STD_LOGIC;
            b : in  STD_LOGIC;
            c : out STD_LOGIC
        );
    end component;

    signal a_in, b_in, c_out  : STD_LOGIC;

begin

    uut: orgate port map (a_in, b_in, c_out);

    process
    begin
        a_in <= '0';
        b_in <= '0';
        wait for 100 ns;

        a_in <= '0';
        b_in <= '1';
        wait for 100 ns;

        a_in <= '1';
        b_in <= '0';
        wait for 100 ns;

        a_in <= '1';
        b_in <= '1';
        wait for 100 ns;

        wait;
    end process;

end tb;
