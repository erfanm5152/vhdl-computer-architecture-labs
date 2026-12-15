----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/11/2022 12:33:26 PM
-- Design Name: 
-- Module Name: array_mul - Behavioral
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

entity array_mul is
    Port ( a : in STD_LOGIC_VECTOR (3 downto 0);
           b : in STD_LOGIC_VECTOR (3 downto 0);
           m : out STD_LOGIC_VECTOR (7 downto 0));
end array_mul;
architecture Behavioral of array_mul is
    component RA is
        Port ( num1 : in STD_LOGIC_VECTOR (3 downto 0);
               num2 : in STD_LOGIC_VECTOR (3 downto 0);
               cin : in STD_LOGIC;
               sum : out STD_LOGIC_VECTOR (4 downto 0));
    end component RA;
    component and_gate is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : out STD_LOGIC);
    end component and_gate;
    Signal b0a0,b1a0,b0a1,b1a1,b0a2,b1a2,b0a3,b1a3,b2a0,b2a1,b2a2,b2a3,b3a0,b3a1,b3a2,b3a3 : std_logic;
    Signal temp1,temp2 ,temp4 ,temp6: std_logic_vector(3 downto 0);
    Signal temp3 , temp5: std_logic_vector(4 downto 0);
begin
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
    
    temp1(0)<=b1a0; temp2(0)<=b0a1; temp4(0)<=b2a0; temp6(0)<= b3a0;
    temp1(1)<=b1a1; temp2(1)<=b0a2; temp4(1)<=b2a1; temp6(1)<= b3a1;
    temp1(2)<=b1a2; temp2(2)<=b0a3; temp4(2)<=b2a2; temp6(2)<= b3a2;
    temp1(3)<=b1a3; temp2(3)<='0'; temp4(3)<=b2a3; temp6(3)<= b3a3;
       
    m(0)<= b0a0; m(1)<= temp3(0); m(2)<= temp5(0);
    RA0:RA port map(num1=>temp1 , num2=>temp2 ,cin=>'0' , sum=>temp3);
    RA1:RA port map(num1=>temp4 , num2=>temp3(4 downto 1) ,cin=>'0' , sum=>temp5);
    RA2:RA port map(num1=>temp5(4 downto 1) , num2=>temp6 ,cin=>'0' , sum=>m(7 downto 3));
end Behavioral;
