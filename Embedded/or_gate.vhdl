library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity orgate is
    port (
        a : in  STD_LOGIC;
        b : in  STD_LOGIC;
        c : out  STD_LOGIC;
    );
end orgate;

architecture behaviour of orgate is
begin
    c <= a or b;
end behaviour;
