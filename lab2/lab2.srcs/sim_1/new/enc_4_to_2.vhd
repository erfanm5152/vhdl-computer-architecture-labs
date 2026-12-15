library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity enc_4_to_2 is
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           O : out STD_LOGIC_VECTOR (1 downto 0));
end enc_4_to_2;

architecture Behavioral of enc_4_to_2 is
    component or_gate is
        Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : out STD_LOGIC);
    end component or_gate;
begin
     or_instance0:or_gate port map (A => A(1) , B=>A(3) , C=>O(0));   
     or_instance1:or_gate port map (A => A(2) , B=>A(3) , C=>O(1));   
end Behavioral;
