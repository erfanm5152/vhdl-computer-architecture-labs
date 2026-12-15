----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/19/2022 03:48:05 PM
-- Design Name: 
-- Module Name: shift_register - Behavioral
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

entity shift_register is
    Port ( L : in STD_LOGIC;
           R : in STD_LOGIC;
           reset : in STD_LOGIC;
           load : in STD_LOGIC;
           clk : in STD_LOGIC;
           paraller : in STD_LOGIC_VECTOR (3 downto 0);
           Q : inout STD_LOGIC_VECTOR (3 downto 0));
end shift_register;

architecture Behavioral of shift_register is
component DFF is
    Port ( D : in STD_LOGIC;
           clk : in STD_LOGIC;
           Q : out STD_LOGIC);
end component DFF;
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
component mux_8_to_1 is
    Port ( s : in STD_LOGIC_vector(2 downto 0);
           i0 : in STD_LOGIC;
           i1 : in STD_LOGIC;
           i2 : in STD_LOGIC;
           i3 : in STD_LOGIC;
           i4 : in STD_LOGIC;
           i5 : in STD_LOGIC;
           i6 : in STD_LOGIC;
           i7 : in STD_LOGIC;
           O : out STD_LOGIC);
end component mux_8_to_1;

Signal sel: std_logic_vector(2 downto 0 );
signal temp : std_logic_vector(3 downto 0);
signal temp1 : std_logic_vector(3 downto 0);
signal nreset: std_logic;
begin
    
    sel(0)<= R;
    sel(1)<= L;
    nreset<= not reset;
    or0: or_gate port map (A=> load , B=> reset , C=> sel(2));
    and0: and_gate port map (A=>nreset , B=> paraller(0) ,C=> temp1(0));
    and1: and_gate port map (A=>nreset , B=> paraller(1) ,C=> temp1(1));
    and2: and_gate port map (A=>nreset , B=> paraller(2) ,C=> temp1(2));
    and3: and_gate port map (A=>nreset , B=> paraller(3) ,C=> temp1(3));
    dff0: DFF port map (D=> temp(0), clk=>clk,Q=> Q(0));
    dff1: DFF port map (D=> temp(1), clk=>clk,Q=> Q(1));
    dff2: DFF port map (D=> temp(2), clk=>clk,Q=> Q(2));
    dff3: DFF port map (D=> temp(3), clk=>clk,Q=> Q(3));
    
    mux0: mux_8_to_1 port map (s=>sel,i0=>Q(0),i1=>Q(1),i2=>'0' ,i3=>Q(1) ,i4=>temp1(0) ,i5=>Q(0) ,i6=>Q(0) ,i7=>Q(0) ,o=>temp(0));
    mux1: mux_8_to_1 port map (s=>sel,i0=>Q(1),i1=>Q(2),i2=>Q(0) ,i3=>Q(2) ,i4=>temp1(1) ,i5=>Q(1) ,i6=>Q(1) ,i7=>Q(1) ,o=>temp(1));
    mux2: mux_8_to_1 port map (s=>sel ,i0=>Q(2),i1=>Q(3),i2=>Q(1) ,i3=>Q(3) ,i4=>temp1(2) ,i5=>Q(2) ,i6=>Q(2) ,i7=>Q(2) ,o=>temp(2));
    mux3: mux_8_to_1 port map (s=>sel,i0=>Q(3),i1=>'0',i2=>Q(2) ,i3=>Q(3) ,i4=>temp1(3) ,i5=>Q(3) ,i6=>Q(3) ,i7=>Q(3) ,o=>temp(3));

end Behavioral;
