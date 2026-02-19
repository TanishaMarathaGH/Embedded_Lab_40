Library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decoderbench is
end decoderbench;

architecture behaviour of decoderbench is

    component decoder
        port(
            x : in  STD_LOGIC_VECTOR(1 downto 0);
            y : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    signal x : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal y : STD_LOGIC_VECTOR(3 downto 0);

begin

    uut : decoder port map(
        x => x,
        y => y
    );

    stim_proc : process
    begin
        wait for 10 ns;
        x <= "00";

        wait for 10 ns;
        x <= "01";

        wait for 10 ns;
        x <= "10";

        wait for 10 ns;
        x <= "11";

        wait;
    end process;

end behaviour;
