library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MUX_16X1 is
    Port ( data_in : in STD_LOGIC_VECTOR (15 downto 0);
           sel : in STD_LOGIC_VECTOR (3 downto 0);
           data_out : out STD_LOGIC);
end MUX_16X1;

architecture Behavioral of MUX_16X1 is

begin

process (sel, data_in)
begin
case sel is 
    when "0000" =>
        data_out <= data_in(0);
    when "0001" =>
        data_out <= data_in(1);
    when "0010" =>
        data_out <= data_in(2);
    when "0011" =>
        data_out <= data_in(3);
    when "0100" =>
        data_out <= data_in(4);    
    when "0101" =>
        data_out <= data_in(5);
    when "0110" =>
        data_out <= data_in(6);
    when "0111" =>
        data_out <= data_in(7);
    when "1000" =>
        data_out <= data_in(8); 
    when "1001" =>
        data_out <= data_in(9);   
    when "1010" =>
        data_out <= data_in(10);
    when "1011" =>
        data_out <= data_in(11);
    when "1100" =>
        data_out <= data_in(12);
    when "1101" =>
         data_out <= data_in(13);
    when "1110" =>
         data_out <= data_in(14);
    when "1111" =>
         data_out <= data_in(15);
    when others =>
        data_out <= '0';
    
end case;
end process;

end Behavioral;