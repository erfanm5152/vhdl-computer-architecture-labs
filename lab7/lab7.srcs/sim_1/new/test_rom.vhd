----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/24/2022 10:48:30 AM
-- Design Name: 
-- Module Name: test_rom - Behavioral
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

entity test_rom is
--  Port ( );
end test_rom;

architecture test of test_rom is
component rom is
  Port (
       data:out std_logic_vector(3 downto 0);
       clk: in std_logic;
       address: in std_logic_vector(4 downto 0);
       read: in std_logic
         );
end component rom;
signal data : std_logic_vector(3 downto 0);
signal address : std_logic_vector(4 downto 0);
signal read : std_logic;
signal clk : std_logic;

begin
    rom1:rom port map(data=> data , clk=>clk ,address=> address ,read=>read );
    read<='1';
    address<="00000","00001"after 25ns,"00010" after 45ns ,"00011"after 65ns;
    clk_process:process begin
        clk <='0';
        wait for 10ns;
        clk <='1';
        wait for 10ns;
    end process;
end test;
