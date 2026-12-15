----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/11/2022 02:55:04 PM
-- Design Name: 
-- Module Name: tb_regular_mul - test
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

entity tb_regular_mul is
--  Port ( );
end tb_regular_mul;

architecture test of tb_regular_mul is
component regular_mul is
    Port ( a : in STD_LOGIC_VECTOR (3 downto 0);
           b : in STD_LOGIC_VECTOR (3 downto 0);
           m : out STD_LOGIC_VECTOR (7 downto 0));
end component regular_mul;
Signal a , b : std_logic_vector(3 downto 0);
Signal m : std_logic_vector(7 downto 0);
begin
    mul:regular_mul port map (a=>a , b=>b , m=>m );
    a<="0011","1011" after 30ns , "1111" after 60ns;
    b<="1000","1010" after 35ns , "1111" after 70ns,"1010" after 80ns;

end test;
