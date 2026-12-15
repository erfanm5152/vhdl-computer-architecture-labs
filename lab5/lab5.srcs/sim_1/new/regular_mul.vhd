library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity regular_mul is
    Port ( a : in STD_LOGIC_VECTOR (3 downto 0);
           b : in STD_LOGIC_VECTOR (3 downto 0);
           m : out STD_LOGIC_VECTOR (7 downto 0));
end regular_mul;

architecture Behavioral of regular_mul is
    component full_adder is
        Port ( i1 : in STD_LOGIC;
               i2 : in STD_LOGIC;
               c_in : in STD_LOGIC;
               sum : out STD_LOGIC;
               c_out : out STD_LOGIC);
    end component full_adder;
    component half_adder is 
        Port(
             in1,in2: in std_logic;
             out1 , out2: out std_logic
        );
    end component half_adder;
    component and_gate is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : out STD_LOGIC);
    end component and_gate;
    Signal b0a0,b1a0,b0a1,b1a1,b0a2,b1a2,b0a3,b1a3,b2a0,b2a1,b2a2,b2a3,b3a0,b3a1,b3a2,b3a3 : std_logic;
    Signal temp: std_logic_vector(16 downto 0);
begin
--and gates
    and0:and_gate port map(A=>a(0) , B=>b(0),c=>b0a0);
    and1:and_gate port map(A=>a(0) , B=>b(1),c=>b1a0);
    and2:and_gate port map(A=>a(1) , B=>b(0),c=>b0a1);
    and3:and_gate port map(A=>a(1) , B=>b(1),c=>b1a1);
    and4:and_gate port map(A=>a(2) , B=>b(0),c=>b0a2);
    and5:and_gate port map(A=>a(2) , B=>b(1),c=>b1a2);
    and6:and_gate port map(A=>a(3) , B=>b(0),c=>b0a3);
    and7:and_gate port map(A=>a(3) , B=>b(1),c=>b1a3);
    and8:and_gate port map(A=>a(0) , B=>b(2),c=>b2a0);
    and9:and_gate port map(A=>a(1) , B=>b(2),c=>b2a1);
    and10:and_gate port map(A=>a(2) , B=>b(2),c=>b2a2);
    and11:and_gate port map(A=>a(3) , B=>b(2),c=>b2a3);
    and12:and_gate port map(A=>a(0) , B=>b(3),c=>b3a0);
    and13:and_gate port map(A=>a(1) , B=>b(3),c=>b3a1);
    and14:and_gate port map(A=>a(2) , B=>b(3),c=>b3a2);
    and15:and_gate port map(A=>a(3) , B=>b(3),c=>b3a3);
    
    m(0) <= b0a0;
    ha0:half_adder port map (in1=>b1a0 ,in2=>b0a1 ,out1=>m(1) , out2=>temp(0));
    fa0:full_adder port map (i1=>b1a1 ,i2=>b0a2 ,c_in=>temp(0) ,sum=>temp(4) ,c_out=>temp(1));
    fa1:full_adder port map (i1=>b1a2 ,i2=>b0a3 ,c_in=>temp(1) ,sum=>temp(5) ,c_out=>temp(2));
    ha1:half_adder port map (in1=>b1a3 ,in2=>temp(2) ,out1=>temp(6) , out2=>temp(3));
    ha2:half_adder port map (in1=>b2a0 ,in2=>temp(4) ,out1=>m(2) , out2=>temp(7));
    ha3:half_adder port map (in1=>b3a0 ,in2=>temp(11) ,out1=>m(3) , out2=>temp(14));
    fa2:full_adder port map (i1=>b2a1 ,i2=>temp(5) ,c_in=>temp(7) ,sum=>temp(11) ,c_out=>temp(8));
    fa3:full_adder port map (i1=>b2a2 ,i2=>temp(6) ,c_in=>temp(8) ,sum=>temp(12) ,c_out=>temp(9));
    fa4:full_adder port map (i1=>b2a3 ,i2=>temp(3) ,c_in=>temp(9) ,sum=>temp(13) ,c_out=>temp(10));
    fa5:full_adder port map (i1=>b3a1 ,i2=>temp(12) ,c_in=>temp(14) ,sum=>m(4) ,c_out=>temp(15));
    fa6:full_adder port map (i1=>b3a2 ,i2=>temp(13) ,c_in=>temp(15) ,sum=>m(5) ,c_out=>temp(16));
    fa7:full_adder port map (i1=>b3a3 ,i2=>temp(10) ,c_in=>temp(16) ,sum=>m(6) ,c_out=>m(7));
    

end Behavioral;
