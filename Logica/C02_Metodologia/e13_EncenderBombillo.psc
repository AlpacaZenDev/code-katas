Proceso EncenderBombillo
	
	// Precondiciones
	Definir existe_bombillo Como Logico;
	Definir es_interruptor Como Logico;
	Definir es_energia Como Logico;
	
	
	existe_bombillo = Verdadero;
	es_interruptor = Verdadero;
	es_energia = Falso;
	
	// Proceso 
	Si existe_bombillo Entonces
		Escribir "Bombillo localizado";
		Escribir "Buscar inerruptor...";
		Si es_interruptor Entonces
			Escribir "Se procede a encender";
			
			Si es_energia Entonces				
				Escribir "Se hizo la luz!";
			SiNo
				Escribir "No hay energía eléctrica";
				Escribir "Quedamos a oscuras";
				Escribir "No hay fluido eléctrico";				
			FinSi
		SiNo
			Escribir "No es posible encender el bombillo";
		FinSi
		
	SiNo
		Escribir "Buscar en otra ubicación";		
	FinSi
	
	// Postcondiciones
	Escribir "Bombillo encendido?";
	
FinProceso
