Proceso EncenderVela
	
	// Precondiciones
	Definir es_vela Como Logico;
	Definir es_cerillo Como Logico;
	Definir conmutador Como Entero;
	Definir es_encendido Como Logico;
		
	// Proceso 
	es_vela = Verdadero;
	es_cerillo = Verdadero;
	es_encendido = Falso;
		
	Si es_vela Entonces
				
		Escribir "Vela encontrada!";
		Si es_cerillo Entonces
			Escribir "Cerillos disponibles. Procediendo a encender!";
			Repetir
				conmutador = azar(2);
				Si conmutador = 1 Entonces;
					es_encendido = Verdadero;
					Escribir "Vela encendida!";					
				Sino
					Escribir "No se logró encender. Reintentando...";
				FinSi
				
			Hasta Que es_encendido;
			
		SiNo
			Escribir "Sin cerillos. Ir a comprar unos..!";			
		FinSi		
	SiNo
		Escribir "No hay vela. No hay nada que encender!";
	FinSi
	
	
	// Postcondiciones
	// Escribir "Vela encendida?";
	
FinProceso
