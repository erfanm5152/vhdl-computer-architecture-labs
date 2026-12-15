----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/28/2022 12:01:53 PM
-- Design Name: 
-- Module Name: tb_CSA - test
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

entity tb_CSA is
--  Port ( );
end tb_CSA;

architecture test of tb_CSA is
component CSA is
    Port ( num1 : in STD_LOGIC_VECTOR (3 downto 0);
           num2 : in STD_LOGIC_VECTOR (3 downto 0);
           cin : in STD_LOGIC;
           sum : out STD_LOGIC_VECTOR (4 downto 0));
end component CSA;
signal A , B : std_logic_vector(3 downto 0);
signal sum : std_logic_vector(4 downto 0);
signal c : std_logic;
begin

    csa0:CSA port map (num1=>A , num2=>B , cin =>c , sum=>sum);
    A <= "1010","0011" after 10 ns,"1111" after 20ns;
    B <= "0110","0001" after 10 ns,"1001" after 20ns;
    C <= '0','1' after 25ns, '0'after 30 ns;
end test;
