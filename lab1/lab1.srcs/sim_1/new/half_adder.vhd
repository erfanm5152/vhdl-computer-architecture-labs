----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/28/2022 07:37:47 PM
-- Design Name: 
-- Module Name: half_adder - Behavioral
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

entity half_adder is
    Port ( in1 : in STD_LOGIC;
           in2 : in STD_LOGIC;
           out1 : out STD_LOGIC;
           out2 : out STD_LOGIC);
end half_adder;

architecture Behavioral of half_adder is

    component xor_gate is 
        Port(
             A,B: in std_logic;
             C: out std_logic
        );
    End component xor_gate;
    
    component and_gate is 
        Port(
             A,B: in std_logic;
             C: out std_logic
        );
    End component and_gate;
             
begin

   xor_gate_instance0 : xor_gate port map (A=>in1 ,B=> in2, C=>out1); 
   and_gate_instance0 : and_gate port map (A=>in1 ,B=> in2, C=>out2); 

end Behavioral;
