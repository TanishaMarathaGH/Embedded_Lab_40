Library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_comparator is
end tb_comparator;

architecture testbench of tb_comparator is

    component comparator
        port(
            A, B : in  STD_LOGIC;
            y    : out STD_LOGIC_VECTOR(2 downto 0)
        );
    end component;

    signal A, B : STD_LOGIC := '0';
    signal y    : STD_LOGIC_VECTOR(2 downto 0);

begin

    uut : comparator port map(
        A => A,
        B => B,
        y(0) => y(0),
        y(1) => y(1),
        y(2) => y(2)
    );

    stim_proc : process
    begin
        A <= '0';
        B <= '0';
        wait for 100 ns;

        A <= '1';
        B <= '0';
        wait for 100 ns;

        A <= '0';
        B <= '1';
        wait for 100 ns;

        A <= '1';
        B <= '1';
        wait for 100 ns;

        wait;
    end process;

end testbench;
