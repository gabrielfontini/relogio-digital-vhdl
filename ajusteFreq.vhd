LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY ajusteFreq IS
	PORT(clkin : IN  std_logic;
		  clkout: OUT std_logic);
END ENTITY;

ARCHITECTURE comport OF ajusteFreq IS
BEGIN
	PROCESS(clkin)
		VARIABLE pulso : std_logic := '0';
		VARIABLE contador : unsigned(5 DOWNTO 0) := "000000";
	BEGIN 
		IF clkin'EVENT and clkin = '0' THEN
			contador := contador + 1;
			IF contador = "110010" THEN 
				contador := "000000";
				pulso := (not pulso);
				END IF;
		END IF;
		clkout <= pulso;
	END PROCESS;
END ARCHITECTURE;

