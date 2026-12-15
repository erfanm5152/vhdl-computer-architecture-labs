----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/27/2022 05:14:30 PM
-- Design Name: 
-- Module Name: tb_TFF - test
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

entity tb_TFF is
--  Port ( );
end tb_TFF;

architecture test of tb_TFF is
    component TFF is
        Port ( T : in STD_LOGIC;
               clk : in STD_LOGIC;
               arst : in STD_LOGIC;
               Q : inout STD_LOGIC);
    end component TFF;
    signal t,clk,rst,q:std_logic;
begin
    TFF0:TFF port map(T=>t,clk=>clk,arst=>rst,Q=>q);
    clk<= '0','1' after 10ns,'0'after 20ns, '1' after 30ns , '0' after 40ns,'1' after 50ns;
    rst<= '1','0' after 1ns, '1' after 60ns;
    t<= '0','1' after 15 ns ,'0' after 35ns;
end test;
