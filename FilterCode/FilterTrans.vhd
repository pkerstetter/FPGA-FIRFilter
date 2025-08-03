library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Entity declaration for the BoxCarFilter
-- This is a simple FIR filter implementation
entity BoxCarFilter is
    Port (
        clk        : in  std_logic;              -- Clock input
        rst        : in  std_logic;              -- Synchronous reset
        pulse_in   : in  unsigned(7 downto 0);   -- 8-bit input signal
        pulse_out  : out unsigned(15 downto 0)   -- 16-bit filtered output
    );
end BoxCarFilter;

architecture Behavioral of BoxCarFilter is

    -- Define filter parameters
    constant length : integer := 20;  -- Number of taps (filter length)

    -- Define data structures (arrays) to hold filter state
    type tap_array is array (0 to length) of unsigned(15 downto 0);  -- Tap register array
    signal Taps : tap_array;

    type coef_array is array (0 to length) of unsigned(7 downto 0);  -- Coefficient array
    signal Coeff : coef_array;

    type products_array is array (0 to length) of unsigned(15 downto 0);  -- Product array (unused)
    signal Products : products_array;  -- Note: Products is declared but not used in logic

    -- Intermediate signals
    signal reset : std_logic;  -- Delayed reset signal
    signal Q6 : std_logic;     -- Reset delay stage 1
    signal Q7 : std_logic;     -- Reset delay stage 2
    signal i : integer;        -- Loop variable
    signal sum : unsigned(15 downto 0);  -- Not used (can be removed)

begin

    -- Main filter process: handles reset and filter operation
    process(clk, reset)
    begin
        if reset = '0' then
            -- On reset, clear all taps and set coefficients to 1
            for i in 0 to length loop
                Taps(i) <= x"0000";
            end loop;
            for i in 0 to length loop
                Coeff(i) <= x"01";  -- Boxcar filter: all coefficients are 1
            end loop;

        elsif rising_edge(clk) then
            -- Perform FIR filtering operation

            -- Last tap gets new input multiplied by corresponding coefficient
            Taps(length) <= resize(pulse_in * Coeff(length), 16);

            -- Accumulate product of input and coefficient, passing results backward through taps
            for i in 1 to length loop
                Taps(length - i) <= resize(pulse_in * Coeff(length - i) + Taps(length - i + 1), 16);
            end loop;

            -- Output the final accumulated value
            pulse_out <= resize(Taps(0), 16);
        end if;
    end process;

    -- Reset generation process: creates a delayed reset signal
    process(clk, rst)
    begin
        if rst = '1' then
            -- On external reset, clear both delay stages
            Q6 <= '0';
            Q7 <= '0';
        elsif rising_edge(clk) then
            -- Delay reset signal by two clock cycles
            Q6 <= '1';
            Q7 <= Q6;
        end if;
    end process;

    -- Assign final reset signal used by the main process
    reset <= Q7;

end Behavioral;
