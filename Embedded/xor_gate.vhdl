library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity xor_gate is
    port (
        a : in  STD_LOGIC;
        b : in  STD_LOGIC;
        q : out STD_LOGIC
    );
end xor_gate;

architecture atr_1 of xor_gate is
begin
    q <= a xor b;
end atr_1;
