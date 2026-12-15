library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_4_to_1 is
    Port ( S : in STD_LOGIC_VECTOR (1 downto 0);
           D : in STD_LOGIC_VECTOR (3 downto 0);
           O : out STD_LOGIC);
end mux_4_to_1;

architecture Behavioral of mux_4_to_1 is

begin

with S select
O <= D(0) when "00",D(1) when "01"
,D(2) when "10",D(3) when "11",'0' when others;

end Behavioral;
