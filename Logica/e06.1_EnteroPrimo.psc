Proceso EnteroPrimo
	Definir num Como Entero;
	Definir divisor Como Entero;
	Definir contador Como Entero;
	Escribir "Ingrese entero menor a 20: ";
	Leer num;
	
	divisor = 1;
	contador = 0;
	Si num < 20 Entonces
		Repetir			
			Si (num%divisor = 0) Entonces
				contador = contador + 1;
			FinSi
			divisor = divisor + 1;
			// Escribir "divisor ", divisor, "| contador: ", contador;
		Hasta Que divisor - 1 = num; // `divisor -1`  es para que cuente un ciclo adicional
	
		Si (contador = 2) Entonces
			Escribir "El número ingresado es Primo";
		SiNo
			Escribir "El número ingresado NO es Primo";
		FinSi
	SiNo
		Escribir "Ingrese un entero menor a 20";		
	FinSi		
		
FinProceso
