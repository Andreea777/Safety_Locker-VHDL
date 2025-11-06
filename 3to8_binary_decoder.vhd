library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- 3 to 8  binary DECODER
entity decoder is
Port ( sel : in STD_LOGIC_VECTOR (2 downto 0);
       output : out STD_LOGIC_VECTOR (7 downto 0));
end decoder;

architecture Behavioral of decoder is
begin

output (7 downto 0) <= 
    "00000001" when sel = "000" else 
    "00000010" when sel = "001" else 
    "00000100" when sel = "010" else
    "00001000" when sel =  "011" else
    "00010000" when sel = "100" else
    "00100000" when sel = "101" else
    "01000000" when sel = "110" else
    "10000000" when sel = "111" else
    "00000000";

end Behavioral;

