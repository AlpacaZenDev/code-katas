Proceso TomarBanio
	// Precondiciones
	Definir persona Como Caracter;
	Definir ducha Como Caracter;
	Definir prendas Como Caracter;
	Definir hayAgua Como Logico;
	
	Escribir "Hay agua? ";
	Leer hayAgua;
	// Proceso 
	Si hayAgua Entonces
		Escribir "persona se quita las prendas";
		Escribir "persona se dirije a la ducha";
		Escribir "persona habilita la ducha";
		Escribir "persona se ducha";
	SiNo
		Escribir "No hay agua";
	FinSi
	
FinProceso
