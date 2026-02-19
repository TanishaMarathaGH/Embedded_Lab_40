library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Tb_alu is
end Tb_alu;

architecture beh of Tb_alu is

    -- Component declaration
    component alu
        port (
            inp_b   : in  signed(3 downto 0);
            inp_c   : in  signed(3 downto 0);
            sel     : in  std_logic_vector(2 downto 0);
            out_alu : out signed(3 downto 0)
        );
    end component;

    -- Signal declaration
    signal inp_b   : signed(3 downto 0) := (others => '0');
    signal inp_c   : signed(3 downto 0) := (others => '0');
    signal sel     : std_logic_vector(2 downto 0) := (others => '0');
    signal out_alu : signed(3 downto 0);

begin

    -- Instantiate the ALU (UUT)
    uut: alu
        port map (
            inp_b   => inp_b,
            inp_c   => inp_c,
            sel     => sel,
            out_alu => out_alu
        );

    -- Stimulus process
    stim_proc: process
    begin
        wait for 100 ns;
        inp_b <= "1000";
        inp_c <= "1111";
        sel   <= "000";  -- Addition

        wait for 100 ns;
        sel <= "001";    -- Subtraction

        wait for 100 ns;
        sel <= "010";    -- Decrement

        wait for 100 ns;
        sel <= "011";    -- Increment

        wait for 100 ns;
        sel <= "100";    -- AND

        wait for 100 ns;
        sel <= "101";    -- OR

        wait for 100 ns;
        sel <= "110";    -- NOT

        wait for 100 ns;
        sel <= "111";    -- XOR

        wait;
    end process;

end beh;
