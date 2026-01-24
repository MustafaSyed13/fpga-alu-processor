LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY dec4to16 IS
    PORT(
        w  : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        En : IN  STD_LOGIC;
        y  : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)   -- ACTIVE HIGH
    );
END dec4to16;

ARCHITECTURE Behaviour OF dec4to16 IS
    SIGNAL Enw : STD_LOGIC_VECTOR(4 DOWNTO 0);
BEGIN

    Enw <= En & w; 

    WITH Enw SELECT
        -- selected output = 1, all others = 0 so active high (MAKE SURE EACH DECODER LINE LIKE FUNCTION 1 OF DECODER IS THE SAME AS ALU1's (for ex) CORRESPONDING OPERATION AS YOU SHIFT TO EACH)
        y <= "0000000000000001" WHEN "10000", -- Operation 0 
             "0000000000000010" WHEN "10001", -- Operation 1
             "0000000000000100" WHEN "10010", -- Operation 2
             "0000000000001000" WHEN "10011", -- Operation 3
             "0000000000010000" WHEN "10100", -- Operation 4
             "0000000000100000" WHEN "10101", -- Operation 5
             "0000000001000000" WHEN "10110", -- Operation 6
             "0000000010000000" WHEN "10111", -- Operation 7
             "0000000100000000" WHEN "11000", -- Operation 8
             "0000001000000000" WHEN "11001", -- Operation 9
             "0000000000000000" WHEN OTHERS;
END Behaviour;
