Proceso NumeroDosDigitos
	Definir num Como Entero;
	Definir resultado Como Entero;
	Escribir "Ingrese entero de 2 dígitos";
	Leer num;
	
	Si (num/10 < 1) O (num/10 >= 10) Entonces
		Escribir "Debe ingresar un entero de 2 digitos";
	SiNo
		Escribir "El número ingresado tiene 2 dígitos";
		resultado = trunc(num/10) + (num Mod 10);
		Escribir "Suma de ambos dígitos: ", resultado;
	FinSi
FinProceso
