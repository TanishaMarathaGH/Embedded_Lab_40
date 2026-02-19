library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity jkflipflop is
    port (
        J, K, clk : in  STD_LOGIC;
        Q, Qbar   : out STD_LOGIC
    );
end jkflipflop;

architecture behaviour of jkflipflop is
    signal qn : STD_LOGIC := '0';
begin

    process (clk)
    begin
        if rising_edge(clk) then
            if (J = '0' and K = '0') then
                qn <= qn;
            elsif (J = '0' and K = '1') then
                qn <= '0';
            elsif (J = '1' and K = '0') then
                qn <= '1';
            elsif (J = '1' and K = '1') then
                qn <= not qn;
            end if;
        end if;
    end process;

    Q    <= qn;
    Qbar <= not qn;

end behaviour;
