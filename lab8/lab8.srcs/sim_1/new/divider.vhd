----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/24/2022 11:29:12 AM
-- Design Name: 
-- Module Name: divider - Behavioral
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
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.Numeric_Std.All;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity divider is
    Port ( a : in STD_LOGIC_VECTOR (7 downto 0);
           b : in STD_LOGIC_VECTOR (3 downto 0);
           clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           overflow : out STD_LOGIC;
           q : out STD_LOGIC_VECTOR (3 downto 0);
           r : out STD_LOGIC_VECTOR (3 downto 0));
end divider;

architecture Behavioral of divider is
begin
    prc:process(clk,reset) 
    	variable reminder : std_logic_vector(8 downto 0);
		variable over : std_logic;
		variable sc : integer;
    begin
        if(reset ='1')then
            sc:=4;
            q <="0000";
			r <="0000";
			reminder := '0'&a;
			overflow<='0';
			over:='0';
        else
            if(clk'event and clk = '1' and sc>0)then 
                if(sc = 4 and over ='0') then
                    reminder(8 downto 4) := ('0'&reminder(7 downto 4)) + not(b)+1;
                if(reminder(8) = '1')then
                    overflow<='1';
                    over:='1';
                else
                    overflow <='0';
                    over :='0';
                    reminder(8 downto 4) := ('0'&reminder(7 downto 4))+b;
                    reminder(8 downto 1) := reminder(7 downto 0);
                    reminder(0) :='0';
                if(reminder(8) ='1')then
                    reminder(8 downto 4) := ('0'&reminder(7 downto 4)) + not(b) +1;
                    reminder(0):= '1';
            else
                reminder(8 downto 4 ) := ('0'&reminder(7 downto 4))+not(b)+1;
                if (reminder (8) ='1')then reminder(0) := '1';
                else
                    reminder(8 downto 4) :=('0'& reminder(7 downto 4))+b;
                    reminder(0) := '0';
                end if;
            end if;
            sc := sc -1;
            q <= reminder(3 downto 0);
            r <= reminder (7 downto 4);
            end if;
         else
            if(over = '0')then
                reminder(8 downto 1) := reminder(7 downto 0);
                reminder(0) := '0';
                if(reminder(8) ='1') then
                    reminder(8 downto 4) := ('0'&reminder(7 downto 4))+ not(b)+1;
                    reminder(0):= '1';
                else
                    reminder(8 downto 4) :=('0'&reminder(7 downto 4)) + not(b)+1;
                    if(reminder(8)='1') then
                        reminder(0) := '1';
                    else
                        reminder(8 downto 4) := ('0'&reminder(7 downto 4)) +b;
                        reminder(0) := '0';
                    end if;
           end if;
           
           sc := sc -1;
           q <= reminder(3 downto 0);
           r <= reminder (7 downto 4);
       end if;
     end if;
    end if;
   end if;
  end process;
end Behavioral;
