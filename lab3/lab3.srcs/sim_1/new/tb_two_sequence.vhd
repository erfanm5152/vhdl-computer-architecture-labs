----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/27/2022 07:40:04 PM
-- Design Name: 
-- Module Name: tb_two_sequence - Behavioral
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

entity tb_two_sequence is
--  Port ( );
end tb_two_sequence;

architecture test of tb_two_sequence is
component two_sequence_detector is
    Port ( input : in STD_LOGIC;
           clk : in STD_LOGIC;
           output : out STD_LOGIC);
end component two_sequence_detector;

signal clk ,input,output: std_logic;
begin

    detector: two_sequence_detector port map( input=>input ,clk =>clk , output=>output);
    clk_process:process begin
        clk <='0';
        wait for 10ns;
        clk <='1';
        wait for 10ns;
    end process;
    input <= '0','1' after 15 ns,'0' after 60ns ,'1' after 80ns,'0' after 100ns , '1' after 120ns;
end test;
