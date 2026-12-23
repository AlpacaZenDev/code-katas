Proceso AdquirirRevista
	Definir nombreRevista Como Caracter;
	Definir nombreKiosko Como Caracter;
	Definir disponible Como Logico;
	
	Escribir "Nombre de la revista? ";
	Leer nombreRevista;
	
	disponible <- Falso;
	Repetir
		Escribir "Ingrese el nombre del kiosko";
		Leer nombreKiosko;
		
		Escribir "Está disponible? (VERDADERO | FALSO)";
		Leer  disponible;
		
		Si disponible = Verdadero Entonces
			Escribir "Solicitando ejemplar...";
			Escribir "Verificando...";
			Escribir "Pagando...";
			Escribir "Revista adquirida!";
			
		SiNo
			Escribir "No disponible. Buscando otro kiosko";
		FinSi
	Hasta Que disponible = Verdadero	
	
FinProceso
