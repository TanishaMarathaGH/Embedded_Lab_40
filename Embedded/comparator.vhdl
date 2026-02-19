Library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comparator is
    port(
        A, B : in  STD_LOGIC;
        y(0),y(1),y(2)    : out STD_LOGIC_VECTOR(2 downto 0)
    );
end comparator;

architecture comparch of comparator is
begin

    y(0) <= (not A) and B;         -- A < B
    y(1) <= A and (not B);         -- A > B

end comparch;
