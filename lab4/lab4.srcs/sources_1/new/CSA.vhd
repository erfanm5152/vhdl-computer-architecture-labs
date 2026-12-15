----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/28/2022 11:32:23 AM
-- Design Name: 
-- Module Name: CSA - Behavioral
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

entity CSA is
    Port ( num1 : in STD_LOGIC_VECTOR (3 downto 0);
           num2 : in STD_LOGIC_VECTOR (3 downto 0);
           cin : in STD_LOGIC;
           sum : out STD_LOGIC_VECTOR (4 downto 0));
end CSA;

architecture Behavioral of CSA is
component RA is
    Port ( num1 : in STD_LOGIC_VECTOR (3 downto 0);
           num2 : in STD_LOGIC_VECTOR (3 downto 0);
           cin : in STD_LOGIC;
           sum : out STD_LOGIC_VECTOR (4 downto 0));
end component RA;
component MUX2 is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           S : in STD_LOGIC;
           O : out STD_LOGIC);
end component MUX2;
signal temp0 , temp1 : std_logic_vector(4 downto 0);
begin
    RA0:RA port map (num1=>num1 , num2=>num2 , cin=>'0' , sum=> temp0 );
    RA1:RA port map (num1=>num1 , num2=>num2 , cin=>'1' , sum=> temp1 );
    mux_0:MUX2 port map(A=>temp0(0) , B=>temp1(0) , s=>cin , O=>sum(0) );
    mux_1:MUX2 port map(A=>temp0(1) , B=>temp1(1) , s=>cin , O=>sum(1) );
    mux_2:MUX2 port map(A=>temp0(2) , B=>temp1(2) , s=>cin , O=>sum(2) );
    mux_3:MUX2 port map(A=>temp0(3) , B=>temp1(3) , s=>cin , O=>sum(3) );
    mux_4:MUX2 port map(A=>temp0(4) , B=>temp1(4) , s=>cin , O=>sum(4) );
end Behavioral;
