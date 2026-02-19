library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dflipflop is
    port (
        D     : in  std_logic;
        Clock : in  std_logic;
        Q     : out std_logic;
        Qb    : out std_logic
    );
end dflipflop;

architecture behaviour of dflipflop is
begin
    process (Clock)
    begin
        if rising_edge(Clock) 
        then
            Q  <= D;
            Qb <= not D;
        end if;
    end process;
end behaviour;
