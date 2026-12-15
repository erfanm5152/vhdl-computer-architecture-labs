----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/28/2022 07:37:47 PM
-- Design Name: 
-- Module Name: full_adder - Behavioral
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

entity full_adder is
    Port ( i1 : in STD_LOGIC;
           i2 : in STD_LOGIC;
           c_in : in STD_LOGIC;
           sum : out STD_LOGIC;
           c_out : out STD_LOGIC);
end full_adder;
architecture Behavioral of full_adder is
    component or_gate is 
        Port(
             A,B: in std_logic;
             C: out std_logic
        );
    End component or_gate;
    component half_adder is 
        Port(
             in1,in2: in std_logic;
             out1 , out2: out std_logic
        );
    End component half_adder;
    Signal sig1 , sig2 , sig3 : std_LOGIC;
begin 
    half_adder_instance0: half_adder port map (in1=> i1 , in2=>i2 ,out1=>sig1 ,out2=>sig2);
    half_adder_instance1: half_adder port map (in1=> sig1 , in2=>c_in ,out1=>sum ,out2=>sig3);
    or_gate_instance0: or_gate port map(A=>sig3 , B=>sig2 , C=> c_out);
end Behavioral;