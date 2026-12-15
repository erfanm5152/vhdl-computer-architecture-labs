library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity comprator_4bit is
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           B : in STD_LOGIC_VECTOR (3 downto 0);
           A_GT_B : out STD_LOGIC;
           A_EQ_B : out STD_LOGIC;
           A_LT_B : out STD_LOGIC);
end comprator_4bit;
architecture Behavioral of comprator_4bit is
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
 signal l,e,g:std_logic_vector(2 downto 0);
begin
    comprator0:comprator_1bit port map(A=>A(0),B=>B(0),LT=>'0',GT=>'0',EQ=>'1',A_EQ_B=>e(0),A_LT_B=>l(0),A_GT_B=>g(0));
    comprator1:comprator_1bit port map(A=>A(1),B=>B(1),LT=>l(0), GT=>g(0),EQ=>e(0),A_EQ_B=>e(1),A_LT_B=>l(1),A_GT_B=>g(1));
    comprator2:comprator_1bit port map(A=>A(2),B=>B(2),LT=>l(1), GT=>g(1),EQ=>e(1),A_EQ_B=>e(2),A_LT_B=>l(2),A_GT_B=>g(2));
    comprator3:comprator_1bit port map(A=>A(3),B=>B(3),LT=>l(2),GT=>g(2),EQ=>e(2),A_EQ_B=>A_EQ_B,A_LT_B=>A_LT_B,A_GT_B=>A_GT_B);
end Behavioral;
