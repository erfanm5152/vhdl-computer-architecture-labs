library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity tb_mux is
--  Port ( );
end tb_mux;
architecture TEST of tb_mux is
component mux_4_to_1 is
    Port ( S : in STD_LOGIC_VECTOR (1 downto 0);
           D : in STD_LOGIC_VECTOR (3 downto 0);
           O : out STD_LOGIC);
end component mux_4_to_1;
signal s:std_logic_vector(1 downto 0);
signal d:std_logic_vector(3 downto 0);
signal o:std_logic;

begin

    mux_instance0:mux_4_to_1 port map(S=>s,D=>d,O=>o);
    d<="1000","0100"after 100ns , "0001"after 200ns,"0100"after 300ns ,"1011" after 400ns;
    s<="00","11" after 50ns,"00" after 200ns,"10" after 300ns;
end TEST;
