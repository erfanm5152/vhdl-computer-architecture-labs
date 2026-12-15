library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_full_adder is
--  Port ( );
end tb_full_adder;
architecture Test of tb_full_adder is
component full_adder is
       Port ( i1 : in STD_LOGIC;
           i2 : in STD_LOGIC;
           c_in : in STD_LOGIC;
           sum : out STD_LOGIC;
           c_out : out STD_LOGIC);
end component full_adder;
signal A: std_logic;
signal B: std_logic;
signal C: std_logic;
signal S: std_logic;
signal cOut: std_logic;
begin
    full_adder_instance0:full_adder port map(i1=>A,i2=>B ,c_in=>C,sum=>S , c_out=>cOut );
    A <= '0','1'after 400 ns, '0'after 800ns;
    B <= '0' ,'1' after 200 ns ,'0' after 400ns , '1' after 600ns , '0' after 800ns;
    C <= '0' ,'1' after 100 ns ,'0' after 200ns , '1' after 300ns,'0' after 400ns ,
     '1' after 500ns,'0' after 600ns , '1' after 700ns , '0' after 800ns;
end Test;
