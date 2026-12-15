----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/11/2022 06:48:27 PM
-- Design Name: 
-- Module Name: tb_array_mul - test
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

entity tb_array_mul is
--  Port ( );
end tb_array_mul;

architecture test of tb_array_mul is   
    component array_mul is
        Port ( a : in STD_LOGIC_VECTOR (3 downto 0);
               b : in STD_LOGIC_VECTOR (3 downto 0);
               m : out STD_LOGIC_VECTOR (7 downto 0));
    end component array_mul;
    Signal a , b : std_logic_vector(3 downto 0);
    Signal m : std_logic_vector(7 downto 0);
begin
    mul:array_mul port map (a=>a , b=>b , m=>m );
    a<="0011","1011" after 30ns , "1111" after 60ns;
    b<="1000","1010" after 35ns , "1111" after 70ns,"1010" after 80ns;
end test;
