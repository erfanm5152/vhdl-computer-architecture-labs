----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/27/2022 07:02:51 PM
-- Design Name: 
-- Module Name: tb_1101 - test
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

entity tb_1101 is
--  Port ( );
end tb_1101;

architecture test of tb_1101 is
component sequence_1101 is
    Port ( clk : in STD_LOGIC;
           input : in STD_LOGIC;
           output : out STD_LOGIC);
end component sequence_1101;
signal clk ,input,output: std_logic;
begin

    detector: sequence_1101 port map(clk =>clk , input=>input , output=>output);
    clk_process:process begin
        clk <='0';
        wait for 10ns;
        clk <='1';
        wait for 10ns;
    end process;
    input <= '1','0' after 15 ns,'1'after 25 ns,'0' after 45ns ,'1' after 60ns,'0' after 100ns;
end test;
