library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use STD.TEXTIO.ALL;

entity decoder_tb is
-- Testbench has no ports
end decoder_tb;

architecture behavior of decoder_tb is

    -- Component declaration for the Unit Under Test (UUT)
    component decoder
        Port (
            enable : in  STD_LOGIC;
            A0     : in  STD_LOGIC;
            A1     : in  STD_LOGIC;
            Y0     : out STD_LOGIC;
            Y1     : out STD_LOGIC;
            Y2     : out STD_LOGIC;
            Y3     : out STD_LOGIC
        );
    end component;

    -- Signals to connect to UUT
    signal enable_tb : STD_LOGIC := '0';
    signal A0_tb     : STD_LOGIC := '0';
    signal A1_tb     : STD_LOGIC := '0';
    signal Y0_tb     : STD_LOGIC;
    signal Y1_tb     : STD_LOGIC;
    signal Y2_tb     : STD_LOGIC;
    signal Y3_tb     : STD_LOGIC;

begin

    -- Instantiate the decoder
    uut: decoder port map (
        enable => enable_tb,
        A0     => A0_tb,
        A1     => A1_tb,
        Y0     => Y0_tb,
        Y1     => Y1_tb,
        Y2     => Y2_tb,
        Y3     => Y3_tb
    );

    -- Stimulus + logging process
    stim_proc: process
        variable L : line;  -- textio line buffer
    begin
        -- Test case 1: Enable = 0 (all outputs should be 0)
        enable_tb <= '0'; A0_tb <= '0'; A1_tb <= '0';
        wait for 10 ns;
        write(L, string'("Enable=0, A1A0=00 -> "));  
        write(L, Y0_tb); write(L, Y1_tb); write(L, Y2_tb); write(L, Y3_tb);
        writeline(output, L);

        -- Test case 2: Enable = 1, A1A0 = 00 → Y0 = 1
        enable_tb <= '1'; A0_tb <= '0'; A1_tb <= '0';
        wait for 10 ns;
        write(L, string'("Enable=1, A1A0=00 -> "));  
        write(L, Y0_tb); write(L, Y1_tb); write(L, Y2_tb); write(L, Y3_tb);
        writeline(output, L);

        -- Test case 3: Enable = 1, A1A0 = 01 → Y1 = 1
        enable_tb <= '1'; A0_tb <= '1'; A1_tb <= '0';
        wait for 10 ns;
        write(L, string'("Enable=1, A1A0=01 -> "));  
        write(L, Y0_tb); write(L, Y1_tb); write(L, Y2_tb); write(L, Y3_tb);
        writeline(output, L);

        -- Test case 4: Enable = 1, A1A0 = 10 → Y2 = 1
        enable_tb <= '1'; A0_tb <= '0'; A1_tb <= '1';
        wait for 10 ns;
        write(L, string'("Enable=1, A1A0=10 -> "));  
        write(L, Y0_tb); write(L, Y1_tb); write(L, Y2_tb); write(L, Y3_tb);
        writeline(output, L);

        -- Test case 5: Enable = 1, A1A0 = 11 → Y3 = 1
        enable_tb <= '1'; A0_tb <= '1'; A1_tb <= '1';
        wait for 10 ns;
        write(L, string'("Enable=1, A1A0=11 -> "));  
        write(L, Y0_tb); write(L, Y1_tb); write(L, Y2_tb); write(L, Y3_tb);
        writeline(output, L);

        -- Test complete
        wait;
    end process;

end behavior;

