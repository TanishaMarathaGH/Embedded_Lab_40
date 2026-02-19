library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    port (
        inp_b   : in  signed(3 downto 0);
        inp_c   : in  signed(3 downto 0);
        sel     : in  STD_LOGIC_VECTOR(2 downto 0);
        out_alu : out signed(3 downto 0)
    );
end alu;

architecture behavior of alu is
begin

    process (inp_b, inp_c, sel)
    begin
        case sel is
            when "000" =>
                out_alu <= inp_b + inp_c;     -- Addition

            when "001" =>
                out_alu <= inp_b - inp_c;     -- Subtraction

            when "010" =>
                out_alu <= inp_b - 1;         -- Decrement

            when "011" =>
                out_alu <= inp_b + 1;         -- Increment

            when "100" =>
                out_alu <= inp_b and inp_c;   -- AND operation

            when "101" =>
                out_alu <= inp_b or inp_c;    -- OR operation

            when "110" =>
                out_alu <= not inp_b;         -- NOT operation

            when "111" =>
                out_alu <= inp_b xor inp_c;   -- XOR operation (added)

            when others =>
                Null;   -- Default case
        end case;
    end process;

end behavior;


 --- out_alu <= (others => '0');   -- Safe default (no latch)