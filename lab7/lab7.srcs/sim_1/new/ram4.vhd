----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/24/2022 09:33:51 AM
-- Design Name: 
-- Module Name: ram4 - Behavioral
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

entity ram4 is
  Port (
       data:inout std_logic_vector(3 downto 0);
       clk: in std_logic;
       address: in std_logic_vector(4 downto 0);
       write: in std_logic;
       read: in std_logic;
       reset: in std_logic
         );
end ram4;

architecture Behavioral of ram4 is
    type ram_array is array (0 to 3) of STD_LOGIC_VECTOR(3 downto 0);
    signal ram_blocks: ram_array :=("0000","0000","0000","0000");
    signal ram_reset: ram_array :=("0000","0001","0010","0011");
begin
    prc:process(clk) begin
      if(Clk'event and Clk = '1') then
        if(reset ='0') then ram_blocks <= ram_reset;
        elsif(write = '1') then ram_blocks(to_integer(unsigned(address))) <= data;
        elsif(read = '1') then data <= ram_blocks(to_integer(unsigned(address)));
        end if;
      end if;
    end process;
end Behavioral;
