library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_dec is
--  Port ( );
end tb_dec;

architecture TEST of tb_dec is
component dec_2_to_4 is
    Port ( A : in STD_LOGIC_VECTOR (1 downto 0);
           O : out STD_LOGIC_VECTOR (3 downto 0));
end component dec_2_to_4;
signal a : std_logic_vector(1 downto 0);
signal o : std_logic_vector(3 downto 0);
begin

    dec_instance0:dec_2_to_4 port map(A=>a,O=>o);
    a <= "00","01" after 100ns,"10" after 200ns , "11" after 300ns;

end TEST;
