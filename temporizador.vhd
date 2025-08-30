LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY temporizador IS
	PORT(clk 		 : IN  std_logic;
		  cont, cont2: OUT unsigned(3 DOWNTO 0));
END ENTITY;

ARCHITECTURE comport OF temporizador IS
BEGIN
	PROCESS(clk)
		VARIABLE contador  : unsigned(3 DOWNTO 0) := "1001";
		VARIABLE contador2 : unsigned(3 DOWNTO 0) := "1001";
	BEGIN 
		IF clk'EVENT and clk = '0' THEN
			IF contador = "0000" THEN 
				contador := "1010";
					IF contador2 = "0000" THEN 
					contador2 := "1010";
					END IF;
				contador2 := contador2 - 1;
			END IF;
			contador := contador - 1;
		END IF;
		cont  <= contador;
		cont2 <= contador2;
	END PROCESS;
END ARCHITECTURE;

