----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/24/2022 10:00:12 AM
-- Design Name: 
-- Module Name: test_ram - test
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

entity test_ram is
--  Port ( );
end test_ram;

architecture test of test_ram is
component ram4 is
  Port (
       data:inout std_logic_vector(3 downto 0);
       clk: in std_logic;
       address: in std_logic_vector(4 downto 0);
       write: in std_logic;
       read: in std_logic;
       reset: in std_logic
         );
end component ram4;
signal data : std_logic_vector(3 downto 0);
signal address : std_logic_vector(4 downto 0);
signal write : std_logic;
signal read : std_logic;
signal reset : std_logic;
signal clk : std_logic;

begin
    ram:ram4 port map (data => data ,clk=>clk ,address=>address , write=> write , read=>read, reset=>reset);
    reset <= '0','1' after 15 ns;
    address<="00001","00010" after 35 ns,"00000" after 65ns,"00001" after 85ns,
    "00010" after 105ns,"00011" after 125ns;
    read <='0','1' after 25ns,'0' after 35ns,'1' after 65ns;
    write<='0','1' after 45ns,'0' after 55ns;
    clk_process:process begin
        clk <='0';
        wait for 10ns;
        clk <='1';
        wait for 10ns;
    end process;
end test;
