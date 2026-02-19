library IEEE;
use IEEE.STd_LOGIc_1164.aLL;
use IEEE.NUMERIc_STd.aLL;

entity largest4 is
    port(
        a, b, c, d : in  unsigned(3 downto 0);
        MAX: out unsigned(3 downto 0)
    );
end largest4;

architecture behavioral of largest4 is
begin
    process(a, b, c, d)
    begin
        if (a <= b) and (a <= c) and (a <= d) then
            MAX <= a;
        elsif (b <= a) and (b <= c) and (b <= d) then
            MAX <= b;
        elsif (c <= a) and (c <= b) and (c <= d) then
            MAX <= c;
        else
            MAX <= d;
        end if;
    end process;
end behavioral;
