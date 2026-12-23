Proceso ApagarBombillo
	// Precondiciones
	Definir existe_bombillo Como Logico;
	Definir encendido Como Logico;
	
	// Proceso 
	existe_bombillo = Falso;
	encendido = Verdadero;
	
	Si existe_bombillo Entonces
		Escribir "Se encontró un bombillo...";
		Si encendido Entonces
			Escribir "El bombillo está encendido!";
			encendido = Falso;
			Escribir "El bombillo ha sido apagado";			
		SiNo
			Escribir "El bombillo no está encendido.";
			Escribir "No hay nada que apagar";
		FinSi
	SiNo
		Escribir "No se encontró bombillo alguno";		
	FinSi
	
	// Postproceso
	Escribir "Fin del proceso";
FinProceso
