----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/28/2022 11:50:58 AM
-- Design Name: 
-- Module Name: MUX2 - Behavioral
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

entity MUX2 is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           S : in STD_LOGIC;
           O : out STD_LOGIC);
end MUX2;

architecture Behavioral of MUX2 is
component and_gate is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : out STD_LOGIC);
end component and_gate;
component or_gate is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : out STD_LOGIC);
end component or_gate;
component not_gate is
    Port ( A : in STD_LOGIC;
           A_NOT : out STD_LOGIC);
end component not_gate;
signal s_not , x ,y : std_logic;
begin
    not0: not_gate port map (A=>s, A_NOT=>s_not ); 
    and0:and_gate port map(A=>A , B=>s_not, C=>x );
    and1:and_gate port map(A=>B , B=>s, C=>y );
    or0:or_gate port map (A=>x , B=> y , C=> O);
end Behavioral;
