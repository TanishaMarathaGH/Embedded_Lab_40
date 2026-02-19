library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_dflipflop is
end tb_dflipflop;

architecture behaviour of tb_dflipflop is

    component dflipflop is
        port (
            D     : in  STD_LOGIC;
            Clock : in  STD_LOGIC;
            Q     : out STD_LOGIC;
            Qb    : out STD_LOGIC
        );
    end component;

    signal D, CLK, Q, Qb : STD_LOGIC;

begin

    uut: entity work.dflipflop
        port map (
            D     => D,
            Clock => CLK,
            Q     => Q,
            Qb    => Qb
        );

    -- Clock process (as shown: while true loop)
    clock_process : process
    begin
        while true loop
            CLK <= '0';
            wait for 100 ns;
            CLK <= '1';
            wait for 100 ns;
        end loop;
    end process;

    -- Stimulus process (exact timing from image)
    stim_process : process
    begin
        D <= '0';
        wait for 100 ns;

        D <= '1';
        wait for 150 ns;

        D <= '0';
        wait for 200 ns;

        D <= '1';
        wait;
    end process;

end behaviour;
