-- Minimal 8 Bit CPU
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all; 

entity CPU is
    port ( data: inout std_logic_vector(7 downto 0);
    adress: out std_logic_vector(4 downto 0);
    oe: out std_logic;
    we: out std_logic; -- Asynchronous memory interface
    rst: in std_logic;
    clk: in std_logic);
end;

architecture CPU_ARCH of CPU is
    signal akku: std_logic_vector(8 downto 0); -- akku(8) is carry !
    signal adreg: std_logic_vector(4 downto 0);
    signal pc: std_logic_vector(4 downto 0);
    signal states: std_logic_vector(3 downto 0);
    signal halt: std_logic;
begin
    Process(clk,rst)
    begin
     If (rst = '0') then
            adreg <= (others => '0'); -- start execution at memory location 0
            states <= "0000";
            akku <= (others => '0');
            pc <= (others => '0');
            halt <= '1';
     elsIf rising_edge(clk) then
            -- PC / Adress path
            If (states = "0000") then
                pc <= adreg + halt;
                adreg <= data(4 downto 0);
            else
                adreg <= pc;
            end If;
            -- ALU / Data Path
            Case states is
                    when "0110" => akku <= ("0" & akku(7 downto 0)) + ("0" & data); -- add
                    when "0111" => akku(7 downto 0) <= akku(7 downto 0) nand data; -- nand
                    when "1111" => akku(8) <= '0'; -- branch not taken, clear carry
                    when "0011" => akku <= ("0" & data); --load
                    when "0010" => akku <=  std_logic_vector(shift_right( unsigned(akku) ,to_integer(unsigned(data)))); -- shift right
                    when "0001" => akku <=  std_logic_vector(shift_left( unsigned(akku) ,to_integer(unsigned(data)))); -- shift left
                    when "1000" => halt <= '0'; -- halt
                    when others => null; -- instr. fetch, jcc taken (0000), sta (0010)
            end Case;
 
            If (states /= "0000") then states <= "0000"; -- fetch next opcode
            elsIf (data(7 downto 5) = "111" and akku(8)='1') then states <= "1111"; -- branch not taken
            elsIf (data(7 downto 5) = "011") then states <= "1000"; --halt
            else states <= "0" & not data(7 downto 5); -- execute instruction
            end If;
     end If;
    end Process;
    adress <= adreg;
    data <= "ZZZZZZZZ" when (states /= "0101") else akku(7 downto 0);
    oe <= '1' when (clk='1' or states = "0101" or rst='0' or states = "1111" or halt = '0') else '0';
    we <= '1' when (clk='1' or states /= "0101" or rst='0' or halt = '0') else '0';
    
end CPU_ARCH;