LIBRARY ieee ;
USE ieee.std_logic_1164.all ;

ENTITY Lab6SSEG IS
    PORT ( 
        bcd : IN STD_LOGIC_VECTOR(3 downto 0);
        leds : OUT STD_LOGIC_VECTOR(0 to 6);
        Sign : in STD_LOGIC; --Sign input
        Sign_led : OUT STD_LOGIC_VECTOR (0 to 6)
        );
        
END Lab6SSEG ;
ARCHITECTURE Behavior OF Lab6SSEG IS
BEGIN
    PROCESS (bcd)
    BEGIN    
            CASE bcd IS  --         abcdefg (lowactive after the NOT)
            WHEN "0000" => leds <=  NOT ("1111110") ; --0
            WHEN "0001" => leds <=  NOT ("0110000") ; --1
            WHEN "0010" => leds <=  NOT ("1101101") ; --2
            WHEN "0011" => leds <=  NOT ("1111001") ; --3
            WHEN "0100" => leds <=  NOT ("0110011") ; --4
            WHEN "0101" => leds <=  NOT ("1011011") ; --5    
            WHEN "0110" => leds <=  NOT ("1011111") ; --6
            WHEN "0111" => leds <=  NOT ("1110000") ; --7
            WHEN "1000" => leds <=  NOT ("1111111") ; --8
            WHEN "1001" => leds <=  NOT ("1110011") ; --9
        -- HEXA 
            WHEN "1010" => leds <= NOT ("1110111"); --A
            WHEN "1011" => leds <= NOT ("0011111"); --B
            WHEN "1100" => leds <= NOT ("1001110"); --C
            WHEN "1101" => leds <= NOT ("0111101"); --D
            WHEN "1110" => leds <= NOT ("1001111"); --E
            WHEN "1111" => leds <= NOT ("1000111"); --F
            
            WHEN OTHERS => leds <= NOT ("0000000") ; -- null/0 (turns everything off)
        END CASE;
    END PROCESS;

PROCESS (Sign)
BEGIN
if Sign = '1' then --Displays negative sign on one of the 7 segments
        Sign_led <=  NOT ("0000001"); --negative sign for negative numbers on LSB
    else --BCD to sseg logic
        Sign_led <=  NOT ("0000000"); --No 1 (no sign symbol when positive)
END if;
End PROCESS;
    
END Behavior ;
