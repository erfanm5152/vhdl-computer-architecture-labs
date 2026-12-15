library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.Numeric_Std.All;
entity ram is
  Port (
       data:inout std_logic_vector(7 downto 0);
       clk: in std_logic;
       address: in std_logic_vector(4 downto 0);
       write: in std_logic;
       read: in std_logic;
       reset: in std_logic
         );
end ram;

architecture Behavioral of ram is
    type ram_array is array (0 to 31) of STD_LOGIC_VECTOR(7 downto 0);
    signal program1: ram_array :=
    ( 
    "10011111","00111100","10111110","11011001",
    "00010101","01010001","11101101","11110010",
    "00000000","01100101","00000000","00000000",
    "01101100","00000000","00000000","00000000",
    "00000000","00000000","01110010","00000000",
    "00000000","00010111","00000000","00000000",
    "00000000","00000011","00000000","00000000",
    "10000011","00000000","00000011","10011000"
    );
    signal ram_blocks: ram_array := program1;   
begin

    prc1:process(write , reset) begin
        if(reset = '0') then
        ram_blocks <= program1;
        else if (write= '0') then 
        ram_blocks(to_integer(unsigned(address))) <= data;
        end if;
        end if;
    end process;
    prc2:process(read) begin
        if (read= '0') then data <= ram_blocks(to_integer(unsigned(address)));
        end if;
        if (data(7 downto 5) = "010")then -- store
        data <= "ZZZZZZZZ";
        end if;
    end process;
end Behavioral;
