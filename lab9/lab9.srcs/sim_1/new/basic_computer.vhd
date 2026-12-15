library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity tb_basic_computer is
end tb_basic_computer;
architecture test of tb_basic_computer is
component CPU is
    port ( data: inout std_logic_vector(7 downto 0);
    adress: out std_logic_vector(4 downto 0);
    oe: out std_logic;
    we: out std_logic; -- Asynchronous memory interface
    rst: in std_logic;
    clk: in std_logic);
end component CPU;
component ram is
  Port (
       data:inout std_logic_vector(7 downto 0);
       clk: in std_logic;
       address: in std_logic_vector(4 downto 0);
       write: in std_logic;
       read: in std_logic;
       reset: in std_logic
         );
end component ram;
    signal data:std_logic_vector(7 downto 0);
    signal adress:std_logic_vector(4 downto 0);
    signal rst , clk , oe , we :std_logic;
begin
    ram0:ram port map (data => data ,clk=> clk , address=> adress , write => we , read =>oe , reset=>rst);
    cpu0:cpu port map (data => data , adress=> adress , oe=>oe , we => we , rst=> rst , clk=> clk);
    rst <= '0','1' after 30 ns;
   clk_process :process
   begin
		clk <= '0';
		wait for 25ns;
		clk <= '1';
		wait for 25ns;
   end process;
end test;
