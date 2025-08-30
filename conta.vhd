LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY conta IS 
	PORT(cont: IN  std_logic_vector(3 downto 0);
		  ssd:  OUT std_logic_vector(0 to 6));
END ENTITY;

ARCHITECTURE comport OF conta IS
BEGIN
	ssd<= "0000001" WHEN cont= "0000" ELSE -- 0
			"1001111" WHEN cont= "0001" ELSE -- 1
			"0010010" WHEN cont= "0010" ELSE -- 2
			"0000110" WHEN cont= "0011" ELSE -- 3
			"1001100" WHEN cont= "0100" ELSE -- 4
			"0100100" WHEN cont= "0101" ELSE -- 5
			"0100000" WHEN cont= "0110" ELSE -- 6
			"0001111" WHEN cont= "0111" ELSE -- 7
			"0000000" WHEN cont= "1000" ELSE -- 8
			"0000100" WHEN cont= "1001" ELSE -- 9
			"0001000" WHEN cont= "1010" ELSE -- A
			"1100000" WHEN cont= "1011" ELSE -- B
			"0110001" WHEN cont= "1100" ELSE -- C
			"1000010" WHEN cont= "1101" ELSE -- D
			"0110000" WHEN cont= "1110" ELSE -- E
			"0111000" WHEN cont= "1111" ELSE -- F
			"1111111";
END ARCHITECTURE;