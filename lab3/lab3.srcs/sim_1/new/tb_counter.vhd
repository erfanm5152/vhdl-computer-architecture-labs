----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/27/2022 06:39:12 PM
-- Design Name: 
-- Module Name: tb_counter - test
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

entity tb_counter is
--  Port ( );
end tb_counter;

architecture test of tb_counter is
component RippleCounter is
  Port (rst : in std_logic;
        clk : in STD_LOGIC;
        output : inout STD_LOGIC_VECTOR(3 downto 0));
end component RippleCounter;
signal rst: std_logic;
signal clk: std_logic;
signal output: std_logic_vector(3 downto 0);
begin
    RippleCounter0: RippleCounter port map(rst=>rst , clk=>clk ,output=>output);
    rst <= '1','0' after 1ns,'1'after 365 ns , '0' after 370ns;
    clk_process:process begin
        clk <='0';
        wait for 10ns;
        clk <='1';
        wait for 10ns;
    end process;
end test;
