Proceso EncenderAuto
	
	// Precondiciones
	Definir estaEncendido Como Logico;
	Definir esLlave Como Logico;
	Definir esNeutro Como Logico;
	
	esNeutro = Falso;
	estaEncendido = Verdadero;
	esLlave = Falso;

	Repetir
		Si esNeutro = Falso Entonces
			Escribir "Advertencia! Cambio no es Neutro";
		FinSi
		Si estaEncendido Entonces
			Escribir "Encendiendo auto";
		SiNo
			Escribir "EL auto ya está encendido";
		FinSi
		
		
	Hasta Que esLlave;

	
FinProceso
