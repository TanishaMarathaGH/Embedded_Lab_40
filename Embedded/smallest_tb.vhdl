library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_smallest3 is
end tb_smallest3;

architecture test of tb_smallest3 is

    signal X,Y,Z : unsigned(3 downto 0);
    signal MIN     : unsigned(3 downto 0);

begin

    uut: entity work.smallest3
        port map(
            X => X,
            Y => Y,
            Z => Z,
            MIN => MIN
        );

    process
    begin
       -- Test Case 1
        X <= "0011";  -- 3
        Y <= "0101";  -- 5
        Z <= "0001";  -- 1
        wait for 10 ns;

        -- Test Case 2
        X <= "0110";  -- 6
        Y <= "0010";  -- 2
        Z <= "0100";  -- 4
        wait for 10 ns;

        -- Test Case 3
        X <= "0000";  -- 0
        Y <= "0111";  -- 7
        Z <= "1010";  -- 5
        wait for 10 ns;

        -- Test Case 4
        X <= "1001";  -- 9
        Y <= "1011";  -- 1
        Z <= "1010";  -- 10
        wait for 10 ns;

        -- Test Case 5
        X <= "1110";  -- 14
        Y <= "1011";  -- 11
        Z <= "0010";  -- 2
        wait for 10 ns;
        
        wait;
    end process;

end test;