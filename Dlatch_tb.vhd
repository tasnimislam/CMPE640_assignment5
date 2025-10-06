library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_textio.all;
use STD.textio.all;

entity Dlatch_tb is
end Dlatch_tb;

architecture behavior of Dlatch_tb is

    -- Component declaration of UUT
    component Dlatch
        port (
            d    : in  std_logic;
            clk  : in  std_logic;
            q    : out std_logic;
            qbar : out std_logic
        );
    end component;

    -- Signals for driving and observing UUT
    signal d_tb    : std_logic := '0';
    signal clk_tb  : std_logic := '0';
    signal q_tb    : std_logic;
    signal qbar_tb : std_logic;

begin

    -- Instantiate UUT
    uut: Dlatch port map (
        d    => d_tb,
        clk  => clk_tb,
        q    => q_tb,
        qbar => qbar_tb
    );

    -- Clock process (just a manual toggle for testing)
    clk_proc: process
    begin
        clk_tb <= '0';
        wait for 5 ns;
        clk_tb <= '1';
        wait for 5 ns;
    end process;

    -- Stimulus + Logging
    stim_proc: process
        variable L : line;
    begin
        -- Initial state
        d_tb <= '0'; wait for 10 ns;
        write(L, string'("Time=")); write(L, now);
        write(L, string'("  d=")); write(L, d_tb);
        write(L, string'(" clk=")); write(L, clk_tb);
        write(L, string'(" q=")); write(L, q_tb);
        write(L, string'(" qbar=")); write(L, qbar_tb);
        writeline(output, L);

        -- Apply d=1 when clk=1
        d_tb <= '1'; wait for 10 ns;
        write(L, string'("Time=")); write(L, now);
        write(L, string'("  d=")); write(L, d_tb);
        write(L, string'(" clk=")); write(L, clk_tb);
        write(L, string'(" q=")); write(L, q_tb);
        write(L, string'(" qbar=")); write(L, qbar_tb);
        writeline(output, L);

        -- Apply d=0 again
        d_tb <= '0'; wait for 10 ns;
        write(L, string'("Time=")); write(L, now);
        write(L, string'("  d=")); write(L, d_tb);
        write(L, string'(" clk=")); write(L, clk_tb);
        write(L, string'(" q=")); write(L, q_tb);
        write(L, string'(" qbar=")); write(L, qbar_tb);
        writeline(output, L);

        -- Apply d=1 again
        d_tb <= '1'; wait for 10 ns;
        write(L, string'("Time=")); write(L, now);
        write(L, string'("  d=")); write(L, d_tb);
        write(L, string'(" clk=")); write(L, clk_tb);
        write(L, string'(" q=")); write(L, q_tb);
        write(L, string'(" qbar=")); write(L, qbar_tb);
        writeline(output, L);

        wait;
    end process;

end behavior;

