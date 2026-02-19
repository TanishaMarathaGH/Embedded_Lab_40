library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity counter is
    port (
        Clk   : in  STD_LOGIC;
        reset : in  STD_LOGIC;
        count : out STD_LOGIC_VECTOR(3 downto 0)
    );
end counter;

architecture behaviour of counter is
    signal cnt : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin

    process (Clk, reset)
    begin
        if reset = '1' then
            cnt <= "0000";
        elsif rising_edge(Clk) then
            cnt <= cnt + 1;
        end if;
    end process;

    count <= cnt;

end behaviour;
