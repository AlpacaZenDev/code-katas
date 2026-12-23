Proceso EnteroTresDigitos
	Definir num Como Entero;
	Escribir "Ingrese un número entero: ";
	Leer num;
	
	Si (num/100 >= 1) Y (num/100<10) Entonces
		Escribir "El número entero es de 3 dígitos";
	SiNo
		Escribir "El número No es de 3 dígitos";
	FinSi
FinProceso
