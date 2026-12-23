Proceso EnteroPrimo
	Definir num Como Entero;
	Escribir "Ingrese entero menor a 20: ";
	Leer num;
	Si num < 20 Entonces
		Si ((num = 2) O (num = 3) O (num = 5) O (num = 7) O (num = 11) O (num = 13) O (num = 17) O (num = 19)) Entonces
			Escribir "El número ingresado es Primo";
		SiNo
			Escribir "El número ingresado NO es Primo";
		FinSi
	SiNo
		Escribir "Ingrese un entero menor a 20";		
	FinSi
FinProceso
