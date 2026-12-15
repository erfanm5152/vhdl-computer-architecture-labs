----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/27/2022 04:41:19 PM
-- Design Name: 
-- Module Name: tb_DFF - Behavioral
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

entity tb_DFF is
--  Port ( );
end tb_DFF;

architecture Behavioral of tb_DFF is
    component DFF is 
        Port ( D : in STD_LOGIC;
            arst : in STD_LOGIC;
            clk : in STD_LOGIC;
            Q : out STD_LOGIC);
    end component DFF;
    signal D,rst,clk,Q:std_logic;
begin
    DFF_instance0:DFF port map(D=>D,arst=>rst,clk=>clk,Q=>Q);
    clk<= '0','1' after 10ns,'0'after 20ns, '1' after 30ns , '0' after 40ns,'1' after 50ns;
    D<= '1' , '0' after 15ns , '1' after 35ns;
    rst<= '1' , '0' after 60 ns;
end Behavioral;
