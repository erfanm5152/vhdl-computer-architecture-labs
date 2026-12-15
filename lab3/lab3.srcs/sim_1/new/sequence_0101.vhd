----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/27/2022 07:19:49 PM
-- Design Name: 
-- Module Name: sequence_0101 - Behavioral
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

entity sequence_0101 is
    Port ( input : in STD_LOGIC;
           clk : in STD_LOGIC;
           output : out STD_LOGIC);
end sequence_0101;

architecture Behavioral of sequence_0101 is
    type state_t is (A , B, C, D, E);
    signal state : state_t:=A;
    signal next_state : state_t:=A;
begin
    CMB: process(state , input) begin
            case state is
                when A =>
                    if( input='1')then
                        next_state <= A;
                    else
                        next_state <= B;
                    end if;
                when B =>
                    if( input='1')then
                        next_state <= C;
                    else
                        next_state <= B;
                    end if;                     
                when C =>
                    if( input='1')then
                        next_state <= A;
                    else
                        next_state <= D;
                    end if;
                when D =>
                    if( input='1')then
                        next_state <= E;
                    else
                        next_state <= B;
                    end if;                      
                when E =>
                    if( input='1')then
                        next_state <= A;
                    else
                        next_state <= D;
                    end if;
            end case;
    end process;
    
    REG:process(clk)
        begin 
                if(clk'event and clk='1')then
                    state <= next_state;
                end if;
        end process;
        output<= '1' when state = E else '0';
end Behavioral;
