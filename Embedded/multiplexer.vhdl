Library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity multiplexer is
    port(
        W, X, Y, Z : in  STD_LOGIC;
        S0, S1     : in  STD_LOGIC;
        A          : out STD_LOGIC
    );
end multiplexer;

architecture bhv of multiplexer is
begin

    process(W, X, Y, Z, S0, S1)
    begin
        if (S0 = '0' and S1 = '0') then
            A <= W;

        elsif (S0 = '1' and S1 = '0') then
            A <= X;

        elsif (S0 = '0' and S1 = '1') then
            A <= Y;

        else
            A <= Z;

        end if;
    end process;

end bhv;
