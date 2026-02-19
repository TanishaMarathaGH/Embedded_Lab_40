library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity andbench is
end andbench;

architecture tb of andbench is

    component andgate is
        port (
            a : in  STD_LOGIC;
            b : in  STD_LOGIC;
            c : out STD_LOGIC
        );
    end component;

    signal a_in, bn_in, c_out  : STD_LOGIC;
    

begin

    uut: andgate port map (a_in, b_in, c_out);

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
