library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity tb_comp1 is
--  Port ( );
end tb_comp1;
architecture TEST of tb_comp1 is
component comprator_1bit is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           LT : in STD_LOGIC;
           GT : in STD_LOGIC;
           EQ : in STD_LOGIC;
           A_EQ_B : out STD_LOGIC;
           A_LT_B : out STD_LOGIC;
           A_GT_B : out STD_LOGIC);
end component comprator_1bit;
signal a ,b,lt,gt,eq,a_eq_b,a_gt_b,a_lt_b:std_logic;
begin
    comprator:comprator_1bit port map(A=>a ,B=>b,LT=>lt,GT=>gt,EQ=>eq,
    A_EQ_B=>a_eq_b, A_LT_B=>a_lt_b,A_GT_B=>a_gt_b);
    A<= '1','0' after 400ns;
    B<='0','1' after 200ns;
    lt<='0','1' after 300ns;
    gt<='0','1' after 300ns;
    eq<='1','0' after 300ns;
end TEST;
