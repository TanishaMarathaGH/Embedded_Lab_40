library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity counter_tb is
end counter_tb;

architecture behaviour of counter_tb is

    component counter
        port (
            clk   : in  STD_LOGIC;
            reset : in  STD_LOGIC;
            count : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    signal clk   : STD_LOGIC := '0';
    signal reset : STD_LOGIC := '0';
    signal count : STD_LOGIC_VECTOR(3 downto 0);

    constant clk_period : time := 10 ns;

begin

    uut: counter
        port map (
            clk   => clk,
            reset => reset,
            count => count
        );

    -- Clock process (while true loop as in image)
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for clk_period/2;
            clk <= '1';
            wait for clk_period/2;
        end loop;
    end process;

    -- Stimulus process (same reset sequence as notebook)
    stim_proc : process
    begin
        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        wait for 200 ns;

        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        wait for 100 ns;

        wait;
    end process;

end behaviour;
