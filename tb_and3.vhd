library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use STD.TEXTIO.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;

entity tb_and3 is
end tb_and3;

architecture behavior of tb_and3 is

    -- Component under test
    component and3
        Port ( input1 : in  STD_LOGIC;
               input2 : in  STD_LOGIC;
               input3 : in  STD_LOGIC;
               output : out STD_LOGIC );
    end component;

    signal a, b, c : STD_LOGIC := '0';
    signal y       : STD_LOGIC;

begin
    -- Instantiate DUT
    uut: and3 port map(
        input1 => a,
        input2 => b,
        input3 => c,
        output => y
    );

    -- Stimulus process
    stim_proc: process
        variable L : line;
    begin
        -- Case 1
        a <= '0'; b <= '0'; c <= '0';
        wait for 10 ns;
        write(L, string'("a=")); write(L, a);
        write(L, string'(" b=")); write(L, b);
        write(L, string'(" c=")); write(L, c);
        write(L, string'(" -> y=")); write(L, y);
        writeline(output, L);

        -- Case 2
        a <= '1'; b <= '0'; c <= '1';
        wait for 10 ns;
        write(L, string'("a=")); write(L, a);
        write(L, string'(" b=")); write(L, b);
        write(L, string'(" c=")); write(L, c);
        write(L, string'(" -> y=")); write(L, y);
        writeline(output, L);

        -- Case 3
        a <= '1'; b <= '1'; c <= '1';
        wait for 10 ns;
        write(L, string'("a=")); write(L, a);
        write(L, string'(" b=")); write(L, b);
        write(L, string'(" c=")); write(L, c);
        write(L, string'(" -> y=")); write(L, y);
        writeline(output, L);

        wait; -- stop simulation
    end process;
end behavior;

