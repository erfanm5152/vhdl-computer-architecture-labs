library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity tb_divider is
end tb_divider;
architecture test of tb_divider is
component divider is
    Port ( a : in STD_LOGIC_VECTOR (7 downto 0);
           b : in STD_LOGIC_VECTOR (3 downto 0);
           clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           overflow : out STD_LOGIC;
           q : out STD_LOGIC_VECTOR (3 downto 0);
           r : out STD_LOGIC_VECTOR (3 downto 0));
end component divider;

signal a:std_logic_vector(7 downto 0);
signal b:std_logic_vector(3 downto 0);
signal q:std_logic_vector(3 downto 0);
signal r:std_logic_vector(3 downto 0);
signal clk:std_logic;
signal reset:std_logic;
signal overflow:std_logic;
begin
    divider1:divider port map(a=> a,b=>b,clk=>clk , reset=> reset , overflow=> overflow,q=>q,r=>r);
	reset<='1','0' after 10 ns,'1' after 505ns,'0' after 510ns;
	a<="01011001","00001000" after 500ns;
	b<="1001","0010" after 500ns;
    clk_process:process begin
        clk <='0';
        wait for 50ns;
        clk <='1';
        wait for 50ns;
    end process;
end test;
