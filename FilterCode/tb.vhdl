-- Include standard logic libraries
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- Testbench entity declaration (no ports since it's a testbench)
entity tb_BoxCarFilter is
end tb_BoxCarFilter;

-- Architecture for the testbench
architecture behavior of tb_BoxCarFilter is

    -- Component declaration of the Unit Under Test (UUT)
    component BoxCarFilter
        port (
            clk        : in  std_logic;
            rst        : in  std_logic;
            pulse_in   : in  unsigned(7 downto 0);    -- 8-bit input
            pulse_out  : out unsigned(15 downto 0)    -- 16-bit output
        );
    end component;

    -- Signals to connect to the UUT
    signal clk        : std_logic := '0';             -- Clock signal
    signal rst        : std_logic := '1';             -- Reset signal (active high initially)
    signal pulse_in   : unsigned(7 downto 0) := (others => '0'); -- Input stimulus
    signal pulse_out  : unsigned(15 downto 0);         -- Output from UUT

    -- Clock period definition (10 ns = 100 MHz)
    constant clk_period : time := 10 ns;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: BoxCarFilter
        port map (
            clk        => clk,
            rst        => rst,
            pulse_in   => pulse_in,
            pulse_out  => pulse_out
        );

    -- Clock generation process: creates a 100 MHz square wave
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for clk_period / 2;
            clk <= '1';
            wait for clk_period / 2;
        end loop;
        wait; -- optional but included for completeness
    end process;

    -- Stimulus process to provide input and control signals
    stim_proc: process
    begin
        -- Initial state: input = 0
        pulse_in <= to_unsigned(0, 8);
        wait for 25 ns;       -- Wait for 2.5 clock cycles

        -- Deassert reset to allow normal operation
        rst <= '0';

        -- Provide a series of test inputs on pulse_in
        wait for clk_period;
        pulse_in <= to_unsigned(1, 8);   -- Apply input value 1
        wait for clk_period;
        pulse_in <= to_unsigned(1, 8);   -- Apply input value 1 again
        wait for clk_period;
        pulse_in <= to_unsigned(0, 8);   -- Apply input value 0

        -- Maintain the last value for observation
        wait for 50 us;

        -- End simulation (simulator stops here)
        wait;
    end process;

end behavior;
