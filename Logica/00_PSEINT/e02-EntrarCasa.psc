Proceso EntrarCasa
	// Precondiciones
	Definir puerta_cerrada Como Logico;
	Definir es_llave Como Logico;
	
	es_llave = Falso;
	Repetir
		Escribir "Es la llave? (Verdadero | Falso) ";
		Leer es_llave;
		
		Escribir "Insertando llave... ";
		Escribir "Probando llave... ";
		Si es_llave = Verdadero Entonces;
			Escribir "Llave correcta!";
			Escribir "Abriendo Puerta...";
			Escribir "Ingresando a la casa";
		SiNo
			Escribir "Ingrese otra llave";
		FinSi
		
	Hasta Que es_llave = Verdadero;
FinProceso
