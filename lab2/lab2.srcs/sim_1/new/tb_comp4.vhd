library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_comp4 is
--  Port ( );
end tb_comp4;

architecture TEST of tb_comp4 is
component comprator_4bit is
Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           B : in STD_LOGIC_VECTOR (3 downto 0);
           A_GT_B : out STD_LOGIC;
           A_EQ_B : out STD_LOGIC;
           A_LT_B : out STD_LOGIC);
end component comprator_4bit;
signal a:std_logic_vector(3 downto 0);
signal b:std_logic_vector(3 downto 0);
signal gt,eq,lt :std_logic;
begin
    comprator:comprator_4bit port map(A=>a ,B=>b ,A_GT_B=>gt ,A_EQ_B=>eq ,A_LT_B=>lt);
    a<="1101","0011" after 100ns,"0100"after 200ns,"1110"after 300ns;
    b<="0101","0011" after 150ns,"1000"after 200ns,"1010"after 250ns,"1110"after 500ns;
end TEST;
