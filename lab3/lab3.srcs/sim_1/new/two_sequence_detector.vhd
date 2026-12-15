----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/27/2022 07:20:40 PM
-- Design Name: 
-- Module Name: two_sequence_detector - Behavioral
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

entity two_sequence_detector is
    Port ( input : in STD_LOGIC;
           clk : in STD_LOGIC;
           output : out STD_LOGIC);
end two_sequence_detector;
architecture Behavioral of two_sequence_detector is
component sequence_0110 is
    Port ( input : in STD_LOGIC;
           clk : in STD_LOGIC;
           output : out STD_LOGIC);
end component sequence_0110;
component sequence_0101 is
    Port ( input : in STD_LOGIC;
           clk : in STD_LOGIC;
           output : out STD_LOGIC);
end component sequence_0101;
component or_gate is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : out STD_LOGIC);
end  component or_gate;
signal out1 , out2 :std_logic;
begin
    seq0110:sequence_0110 port map (input=>input , clk =>clk , output=>out1);
    seq0101:sequence_0101 port map (input=>input , clk =>clk , output=>out2);
    or_gate0:or_gate port map(A=>out1 , B=>out2 , C=> output);
end Behavioral;
