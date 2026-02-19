Library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decoder is
    port(
        x : in  STD_LOGIC_VECTOR(1 downto 0);
        y : out STD_LOGIC_VECTOR(3 downto 0)
    );
end decoder;

architecture bhv of decoder is
begin

    y(0) <= not x(0) and not x(1);
    y(1) <= not x(0) and x(1);
    y(2) <= x(0) and not x(1);
    y(3) <= x(0) and x(1);

end bhv;
