library ieee;
use ieee.std_logic_1164.all;

entity adderbench is
end adderbench;

architecture tb of adderbenchis
    component Full_adder is
        port(
            x:in std_logic;
            z:in std_logic;
            cin:in std_logic;
            s:out std_logic;
            cout:out std_logic;

        )
    end component;

signal x_in : std_logic = '0';
signal z_in : std_logic = '0';
signal cin_in : std_logic = '0';
signal s : std_logic; 
signal c_out : std_logic; 

begin 
        uut:Full_adder port map(x_in, z_in,cin_in,c_out,q_out);
        process
            begin
                x_in <= '0';
                z_in <= '0';
                cin_in <='0';
                wait for 100ns;

                x_in <= '0';
                z_in <= '0';
                cin_in <='0';
                wait for 100ns;

                x_in <= '0';
                z_in <= '0';
                cin_in <='0';
                wait for 100ns;

                x_in <= '0';
                z_in <= '0';
                cin_in <='0';
                wait for 100ns;

                x_in <= '0';
                z_in <= '0';
                cin_in <='0';
                wait for 100ns;

                x_in <= '0';
                z_in <= '0';
                cin_in <='0';
                wait for 100ns;

                x_in <= '0';
                z_in <= '0';
                cin_in <='0';
                wait for 100ns;

                x_in <= '0';
                z_in <= '0';
                cin_in <='0';
                wait for 100ns;

                wait;
            end process;
        end tb;