----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/27/2022 04:35:12 PM
-- Design Name: 
-- Module Name: TFF - Behavioral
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

entity TFF is
    Port ( T : in STD_LOGIC;
           clk : in STD_LOGIC;
           arst : in STD_LOGIC;
           Q : inout STD_LOGIC);
end TFF;

architecture Behavioral of TFF is
    component DFF is 
        Port ( D : in STD_LOGIC;
            arst : in STD_LOGIC;
            clk : in STD_LOGIC;
            Q : out STD_LOGIC);
    end component DFF;
    component not_gate is
    Port ( A : in STD_LOGIC;
           A_NOT : out STD_LOGIC);
    end component not_gate;  
    component xor_gate is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : out STD_LOGIC);
    end component xor_gate;
    Signal D_temp , rst_temp:std_logic;  
begin
    not_gate0:not_gate port map(A=>arst ,A_NOT=> rst_temp);
    xor_gate0:xor_gate port map(A=>Q,B=>T , c=>D_temp);
    DFF_instance0:DFF port map(D=>D_temp ,arst=>rst_temp , clk => clk , Q=>Q);
end Behavioral;
