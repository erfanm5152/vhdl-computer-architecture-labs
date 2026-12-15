----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/28/2022 11:32:23 AM
-- Design Name: 
-- Module Name: RA - Behavioral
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

entity RA is
    Port ( num1 : in STD_LOGIC_VECTOR (3 downto 0);
           num2 : in STD_LOGIC_VECTOR (3 downto 0);
           cin : in STD_LOGIC;
           sum : out STD_LOGIC_VECTOR (4 downto 0));
end RA;

architecture Behavioral of RA is
component full_adder is
    Port ( i1 : in STD_LOGIC;
           i2 : in STD_LOGIC;
           c_in : in STD_LOGIC;
           sum : out STD_LOGIC;
           c_out : out STD_LOGIC);
end component full_adder;
signal c0 , c1 , c2 : std_logic;
begin

    fa0:full_adder port map(i1=>num1(0) ,i2=>num2(0),c_in=> cin , sum=> sum(0),c_out=> c0 );
    fa1:full_adder port map(i1=>num1(1) ,i2=>num2(1),c_in=> c0 , sum=> sum(1),c_out=> c1 );
    fa2:full_adder port map(i1=>num1(2) ,i2=>num2(2),c_in=> c1 , sum=> sum(2),c_out=> c2 );
    fa3:full_adder port map(i1=>num1(3) ,i2=>num2(3),c_in=> c2 , sum=> sum(3),c_out=> sum(4));

end Behavioral;
