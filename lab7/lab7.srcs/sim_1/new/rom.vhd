----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/24/2022 09:31:57 AM
-- Design Name: 
-- Module Name: rom - Behavioral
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
use IEEE.Numeric_Std.All;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity rom is
  Port (
       data:out std_logic_vector(3 downto 0);
       clk: in std_logic;
       address: in std_logic_vector(4 downto 0);
       read: in std_logic
         );
end rom;

architecture Behavioral of rom is
    type rom_array is array (0 to 3) of STD_LOGIC_VECTOR(3 downto 0);
    constant rom_blocks: rom_array :=("0010","0110","0101","1101");
begin
process(clk)
		begin
			if(clk'event and clk='1') then
                data<= rom_blocks(to_integer(unsigned(address)));
			end if;	
		end process;		

end Behavioral;
