library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity smallest_3 is
    port(
        X,Y,Z : in  unsigned(3 downto 0);
        MIN     : out unsigned(3 downto 0)
    );
end smallest_3;

architecture Behavioral of smallest_3 is
begin
    process(X,Y,Z)
    begin
        if (X <= Y) and (X <= Z) then
            MIN <= X;
        elsif (Y <= X) and (Y <= Z) then
            MIN <= Y;
        else
            MIN <= Z;
        end if;
    end process;
end Behavioral;
