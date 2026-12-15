library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_enc is
--  Port ( );
end tb_enc;

architecture TEST of tb_enc is
component enc_4_to_2 is
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           O : out STD_LOGIC_VECTOR (1 downto 0));
end component enc_4_to_2;
signal a :std_logic_vector(3 downto 0);
signal o :std_logic_vector(1 downto 0);
begin
    enc_instance0:enc_4_to_2 port map(A=>a,O=>o);
    a<= "0001","0010"after 100ns,"0100" after 200ns,"1000"after 300ns;

end TEST;
