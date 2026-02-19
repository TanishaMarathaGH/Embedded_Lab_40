library IEEE;
use IEEE.STD_LOGIc_1164.ALL;
use IEEE.NUMERIc_STD.ALL;

entity tb_largest4 is
end tb_largest4;

architecture test of tb_largest4 is

    signal a,b,c,d : unsigned(3 downto 0);
    signal MAX : unsigned(3 downto 0);

begin

    uut: entity work.largest4
        port map(
            a => a,
            b => b,
            c => c,
            d => d,
            MAX => MAX
        );

    process
    begin

        -- Test case 1
        a <= "0011";  -- 3
        b <= "0101";  -- 5
        c <= "0001";  -- 1
        d <= "0110";  -- 6
        wait for 10 ns;

        -- Test case 2
        a <= "1000";  -- 8
        b <= "0010";  -- 2
        c <= "0100";  -- 4
        d <= "0111";  -- 7
        wait for 10 ns;

        -- Test case 3
        a <= "0101";  -- 5
        b <= "0101";  
        c <= "0101";  
        d <= "0101";  
        wait for 10 ns;

        -- Test case 4
        a <= "1111";  -- 15
        b <= "1010";  -- 10
        c <= "1100";  -- 12
        d <= "1001";  -- 9
        wait for 10 ns;

        wait;
    end process;
end test;