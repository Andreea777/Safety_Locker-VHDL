library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity holdandload is
    Port (
        clk : in std_logic;
        load : in std_logic;
        data_in : in std_logic_vector(3 downto 0);
        hold : in std_logic;
        data_out : out std_logic_vector(3 downto 0)
    );
end holdandload;

architecture Behavioral of holdandload is
    signal register_data : std_logic_vector(3 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if hold = '1' then
                data_out <= register_data; -- keep current value
            elsif load = '1' then
                register_data <= data_in; -- load new data
                data_out <= data_in;      -- output loaded data
            end if;
        end if;
    end process;
end Behavioral;
