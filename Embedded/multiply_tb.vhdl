library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity multiply_behav_th is
end multiply_behav_th;

architecture beh of multiply_behav_th is

    -- Component declaration
    component multiply_behav
        port (
            A, B : in  bit_vector(1 downto 0);
            P    : out bit_vector(3 downto 0)
        );
    end component;

    -- Signal declaration (as in notebook style)
    signal A, B : bit_vector(1 downto 0) := "00";
    signal P : bit_vector(3 downto 0);

begin

    -- Instantiate the UUT (Unit Under Test)
    uut: multiply_behav
        port map (
            A => A,
            B => B,
            P => P
        );

    -- Stimulus process
    stim_proc: process
        constant period: time := 200 ns;
    begin
        -- Test case 1: 0 * 0
        A <= "00";
        B <= "00";
        wait for period;

        -- Test case 2: 0 * 1
        A <= "00";
        B <= "01";
        wait for period;

        -- Test case 3: 0 * 2
        A <= "00";
        B <= "10";
        wait for period;

        -- Test case 4: 0 * 3
        A <= "00";
        B <= "11";
        wait for period;

        -- Test case 5: 1 * 0
        A <= "01";
        B <= "00";
        wait for period;

        -- Test case 6: 1 * 1
        A <= "01";
        B <= "01";
        wait for period;

        -- Test case 7: 1 * 2
        A <= "01";
        B <= "10";
        wait for period;

        -- Test case 8: 1 * 3
        A <= "01";
        B <= "11";
        wait for period;

        -- Test case 9: 2 * 0
        A <= "10";
        B <= "00";
        wait for period;
        
        -- Test case 10: 2 * 1
        A <= "10";
        B <= "01";
        wait for period;

        -- Test case 11: 2 * 2
        A <= "10";
        B <= "10";
        wait for period;

        -- Test case 12: 2 * 3
        A <= "10";
        B <= "11";
        wait for period;

        -- Test case 13: 3 * 0
        A <= "11";
        B <= "00";
        wait for period;

        -- Test case 14: 3 * 1
        A <= "11";
        B <= "01";
        wait for period;

        -- Test case 15: 3 * 2
        A <= "11";
        B <= "10";
        wait for period;

        -- Test case 16: 3 * 3
        A <= "11";
        B <= "11";
        wait for period;

        -- Wait forever after tests
        wait;
    end process;

end beh;
