----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/27/2022 04:35:12 PM
-- Design Name: 
-- Module Name: RippleCounter - Behavioral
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

entity RippleCounter is
  Port (rst : in std_logic;
        clk : in STD_LOGIC;
        output : inout STD_LOGIC_VECTOR(3 downto 0));
end RippleCounter;
architecture Behavioral of RippleCounter is
component TFF is
    Port ( T : in STD_LOGIC;
           clk : in STD_LOGIC;
           arst : in STD_LOGIC;
           Q : inout STD_LOGIC);
end component TFF;
signal clk1,clk2,clk3:std_logic;
begin
    clk1 <= not output(0);
    clk2 <= not output(1);
    clk3 <= not output(2);
    TFF0:TFF port map(T=>'1' ,clk=>clk , arst=>rst,Q=>output(0));
    TFF1:TFF port map(T=>'1' ,clk=>clk1, arst=>rst,Q=>output(1));
    TFF2:TFF port map(T=>'1' ,clk=>clk2 , arst=>rst,Q=>output(2));
    TFF3:TFF port map(T=>'1' ,clk=>clk3 , arst=>rst,Q=>output(3));

end Behavioral;
