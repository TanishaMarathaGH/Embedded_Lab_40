library ieee;
use iee std_logic_1164.all;
entity Full_adder is 
    port (
        x:in std_logic;
        z:in std_logic;
        cin:in std_logic;
        s:out std_logic;
        cout:out std_logic;
    )
end Full_adder

architecture atr1 of Full_adder is 
begin
    process(x,z,cin) is
    begin
        s<=x XOR z XOR cin;
        cout <=(x AND z) OR (cin AND A) OR (cin AND B)
end process;
end atr1;
