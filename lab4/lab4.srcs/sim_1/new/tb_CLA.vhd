----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/28/2022 12:06:00 PM
-- Design Name: 
-- Module Name: tb_CLA - test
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

entity tb_CLA is
--  Port ( );
end tb_CLA;

architecture test of tb_CLA is
component CLA is
    Port ( num1 : in STD_LOGIC_VECTOR (3 downto 0);
           num2 : in STD_LOGIC_VECTOR (3 downto 0);
           cin : in STD_LOGIC;
           sum : out STD_LOGIC_VECTOR (4 downto 0));
end component CLA;
signal A , B : std_logic_vector(3 downto 0);
signal sum : std_logic_vector(4 downto 0);
signal c : std_logic;
begin
    cla0:CLA port map (num1=>A , num2=>B , cin =>c , sum=>sum);
    A <= "1010","0011" after 10 ns,"1111" after 20ns;
    B <= "0110","0001" after 10 ns,"1001" after 20ns;
    C <= '0','1' after 25ns, '0'after 30 ns;
end test;
