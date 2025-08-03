library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Include standard logic and numeric libraries for signal types and arithmetic operations

entity BoxCarFilter is
    Port (
        clk        : in  std_logic;
        rst        : in  std_logic;        
        pulse_in   : in  unsigned(7 downto 0);
        pulse_out  : out unsigned(15 downto 0)
    );
end BoxCarFilter;

-- Entity declaration: defines the input/output interface of the BoxCarFilter component
-- pulse_in is the input to the filter and pulse_out is the output of the filter
architecture Behavioral of BoxCarFilter is
    -- Architecture header: begins the internal implementation of the entity

    -- Constant and type definitions
    constant length : integer := 20;
    type tap_array is array (0 to length) of unsigned(7 downto 0);
    type products_array is array (0 to length) of unsigned(15 downto 0);    

    -- Internal signal declarations
    signal Taps     : tap_array;
    signal Coeff    : tap_array;
    signal Products : products_array;
    signal reset    : std_logic;
    signal Q6, Q7   : std_logic;
    signal i        : integer;
    signal sum      : unsigned(15 downto 0); 

    -- Internal declarations: constants, types, and signals used within the architecture

begin

    -- Shift register and coefficient initialization process
    process(clk, reset)
    begin
        if reset = '0' then
            -- Asynchronous reset: clear Taps and initialize Coeffs
            for i in 0 to length loop
                Taps(i)  <= x"00";
                Coeff(i) <= x"01";
            end loop;
        elsif rising_edge(clk) then
            -- On clock edge: shift Taps and insert new input
            Taps(0) <= pulse_in;
            for i in 1 to length loop
                Taps(i) <= Taps(i - 1);
            end loop;
        end if;
    end process;

    -- Generate block: compute element-wise multiplication of Taps and Coeffs
    gen_products : for i in 0 to length generate
    begin
        Products(i) <= resize(Taps(i) * Coeff(i), 16);
    end generate;

    -- Accumulate all products to compute filter output
    process(Products)
        variable acc : unsigned(15 downto 0) := (others => '0');
    begin
        acc := (others => '0');
        for i in 0 to length loop
            acc := acc + Products(i);
        end loop;
        sum <= acc;
    end process;

    -- Assign the computed sum to the output
    pulse_out <= sum;

    -- Reset synchronizer: asynchronous assertion, synchronous deassertion
    process(clk, rst)
    begin
        if rst = '1' then
            Q6 <= '0';
            Q7 <= '0';          
        elsif rising_edge(clk) then
            Q6 <= '1';
            Q7 <= Q6;
        end if;  
    end process;

    -- Internal reset signal for use in design logic
    reset <= Q7;

end Behavioral;
