Proceso DarBeso
	// Precondiciones
	Definir  primera_persona Como Caracter;
	Definir segunda_persona Como Caracter;
	Definir correspondido Como Logico;
	
	Escribir "Nombre de primera persona? ";
	Leer primera_persona;
	Escribir "Nombre de segunda persona? ";
	Leer segunda_persona;	
	Escribir primera_persona + " y " segunda_persona + " se acercan...";
	
	Escribir "Es correspondido? (Verdadero | Falso)";
	Leer correspondido;
	
	Escribir "Juntan los labios...";
	Si correspondido = Verdadero Entonces
		Escribir "Es un beso correspondido!";
	SiNo
		Escribir "Soldado caido!";
	FinSi
		
FinProceso
