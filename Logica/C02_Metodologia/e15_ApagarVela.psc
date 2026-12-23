Proceso ApagarVela
	// Precondiciones
	Definir es_vela Como Logico;
	Definir es_encendido Como Logico;
	
	// Proceso 
	es_vela = Verdadero;
	es_encendido = Falso;
	
	Si es_vela Entonces
		Escribir "Existe una vela...";
		Si es_encendido Entonces
			Escribir "La vela está encendida!";
			es_encendido = Falso;
			Escribir "La vela ha sido apagada";			
		SiNo
			Escribir "La vela no está encendida.";
			Escribir "No hay nada que apagar";
		FinSi
	SiNo
		Escribir "No se encontró vela alguna";		
	FinSi
	
	// Postproceso
	Escribir "Fin del proceso";
	
FinProceso
