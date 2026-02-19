library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity jkflipflop_tb is
end jkflipflop_tb;

architecture behaviour of jkflipflop_tb is

    component jkflipflop
        port (
            J, K, clk : in  STD_LOGIC;
            Q, Qbar   : out STD_LOGIC
        );
    end component;

    signal J, K, clk : STD_LOGIC := '0';
    signal Q, Qbar   : STD_LOGIC;

begin

    uut: jkflipflop
        port map (
            J   => J,
            K   => K,
            clk => clk,
            Q   => Q,
            Qbar=> Qbar
        );

    -- Clock process (while true loop as in image)
    clock_process: process
    begin
        while true loop
            clk <= '0';
            wait for 200 ns;
            clk <= '1';
            wait for 200 ns;
        end loop;
    end process;

    -- Stimulus process (same sequence as notebook)
    stim_proc: process
    begin
        J <= '0'; K <= '0';
        wait for 400 ns;

        J <= '0'; K <= '1';
        wait for 400 ns;

        J <= '1'; K <= '0';
        wait for 400 ns;

        J <= '1'; K <= '1';
        wait for 400 ns;

        wait;
    end process;

end behaviour;
