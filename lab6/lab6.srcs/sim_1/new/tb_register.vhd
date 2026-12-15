----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/19/2022 04:16:14 PM
-- Design Name: 
-- Module Name: tb_register - test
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

entity tb_register is
--  Port ( );
end tb_register;
architecture test of tb_register is
component shift_register is
    Port ( L : in STD_LOGIC;
           R : in STD_LOGIC;
           reset : in STD_LOGIC;
           load : in STD_LOGIC;
           clk : in STD_LOGIC;
           paraller : in STD_LOGIC_VECTOR (3 downto 0);
           Q : inout STD_LOGIC_VECTOR (3 downto 0));
end component shift_register;
Signal L,R , reset , load , clk: std_logic;
signal paraller , Q : std_logic_vector(3 downto 0);

begin
    reg: shift_register port map (L=>L , R=> R , reset=> reset , load => load, clk=>clk , paraller=> paraller , Q=> Q);
    load <= '1','0' after 15ns,'1' after 45ns,'0' after 55ns , '1' after 85ns , '0' after 95 ns;
    paraller <="1001";
    L <='0','1' after 65ns , '0' after 75ns,'1' after 105ns,'0' after 115ns;
    R <= '0','1' after 20ns ,'0' after 35ns,'1' after 105ns,'0' after 115ns;
    reset <= '0','1' after 125ns,'0' after 135ns;
    clk_process:process begin
        clk <='0';
        wait for 10ns;
        clk <='1';
        wait for 10ns;
    end process;
    
end test;
