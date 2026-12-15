----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/28/2022 11:32:23 AM
-- Design Name: 
-- Module Name: CLA - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity CLA is
    Port ( num1 : in STD_LOGIC_VECTOR (3 downto 0);
           num2 : in STD_LOGIC_VECTOR (3 downto 0);
           cin : in STD_LOGIC;
           sum : out STD_LOGIC_VECTOR (4 downto 0));
end CLA;

architecture Behavioral of CLA is
component half_adder is
    Port ( in1 : in STD_LOGIC;
           in2 : in STD_LOGIC;
           out1 : out STD_LOGIC;
           out2 : out STD_LOGIC);
end component half_adder;
signal c1 , c2 , c3 , c4 , g0 ,g1 , g2 , g3 ,p0,p1,p2,p3:std_logic;
begin
    HA0:half_adder port map(in1=>num1(0) , in2=>num2(0) ,out1=>p0 , out2=>g0);
    HA1:half_adder port map(in1=>num1(1) , in2=>num2(1) ,out1=>p1 , out2=>g1);
    HA2:half_adder port map(in1=>num1(2) , in2=>num2(2) ,out1=>p2 , out2=>g2);
    HA3:half_adder port map(in1=>num1(3) , in2=>num2(3) ,out1=>p3 , out2=>g3);
    sum(0)<= p0 xor cin;
    sum(1)<= c1 xor p1;
    sum(2)<= c2 xor p2;
    sum(3)<= c3 xor p3;
    sum(4)<= c4;
    c1 <= g0 or (p0 and cin);
    c2 <= g1 or (g0 and p1) or (p1 and p0 and cin);
    c3 <= g2 or (g1 and p2) or (p2 and p1 and g0) or (p2 and p1 and p0 and cin );
    c4 <= g3 or (g2 and p3) or (p3 and p2 and g1) or (p3 and p2 and p1 and g0 ) or
    (p3 and p2 and p1 and p0 and cin );

end Behavioral;
