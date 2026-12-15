library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity comprator_1bit is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           LT : in STD_LOGIC;
           GT : in STD_LOGIC;
           EQ : in STD_LOGIC;
           A_EQ_B : out STD_LOGIC;
           A_LT_B : out STD_LOGIC;
           A_GT_B : out STD_LOGIC);
end comprator_1bit;

architecture Behavioral of comprator_1bit is

component and_gate is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : out STD_LOGIC);
end component and_gate;
component or_gate is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : out STD_LOGIC);
end component or_gate;
component not_gate is
 Port ( A : in STD_LOGIC;
           A_NOT : out STD_LOGIC);
end component not_gate;
component xnor_gate is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : out STD_LOGIC);
end component xnor_gate;
signal a_not , b_not ,t1 ,t2,t3,t4,t5:std_logic;
begin

    not_instance_A:not_gate port map(A=>A,A_NOT=>a_not);
    not_instance_B:not_gate port map(A=>B,A_NOT=>b_not);
    and_instance0:and_gate port map(A=>a_not,B=>B,C=>t1);
    and_instance1:and_gate port map(A=>LT,B=>t3,C=>t2);
    or_insatnce0:or_gate port map(A=>t1,B=>t2,C=>A_LT_B);
    xnor_instance0:xnor_gate port map(A=>A,B=>B,C=>t3);
    and_instance2:and_gate port map(A=>t3,B=>EQ,C=>A_EQ_B);
    and_instance3:and_gate port map(A=>A,B=>b_not,C=>t4);
    and_instance4:and_gate port map(A=>t3,B=>GT,C=>t5);
    or_insatnce1:or_gate port map(A=>t4,B=>t5,C=>A_GT_B);
    

end Behavioral;
