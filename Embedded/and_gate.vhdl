library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity andgate is
    port (
        a : in  STD_LOGIC;
        b : in  STD_LOGIC;
        c : out STD_LOGIC
    );
end andgate;

architecture at_1 of andgate is
begin
    c <= a and b;
end at_1;
