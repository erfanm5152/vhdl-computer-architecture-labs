library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity dec_2_to_4 is
    Port ( A : in STD_LOGIC_VECTOR (1 downto 0);
           O : out STD_LOGIC_VECTOR (3 downto 0));
end dec_2_to_4;

architecture Behavioral of dec_2_to_4 is

begin
    O(0) <='1' when A = "00" else'0';
    O(1) <='1' when A = "01" else'0';
    O(2) <='1' when A = "10" else'0';
    O(3) <='1' when A = "11" else'0';

end Behavioral;
