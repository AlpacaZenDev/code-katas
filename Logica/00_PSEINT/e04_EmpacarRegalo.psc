Proceso EmpacarRegalo
	// Precondiciones	
	Definir existe_regalo Como Logico;;
	Definir existe_papel_regalo Como Logico;
	Definir existe_sellante Como Logico;
	Definir existe_monho Como Logico;
	
	Escribir "Se tiene el regalo? (v | f) ";
	Leer existe_regalo;
	Escribir "Se tiene el papel de regalo? (v| f) ";
	Leer existe_papel_regalo;
	Escribir "Se tiene el sellante (v | f) ";
	Leer existe_sellante;
	Escribir "Se tiene el monho? (v | f) ";
	Leer existe_monho;
	
	Si existe_regalo Entonces
		Si existe_papel_regalo Entonces
			Si existe_sellante Entonces
				Si existe_monho Entonces
					Escribir "\n*SE PROCEDE A ENVOLVER REGALO*";
					Escribir "Se mide el papel";
					Escribir "Se encaja en el regalo";
					Escribir "Se hacen pliegues";
					Escribir "Se coloca el sellante";
					Escribir "Se coloca el moño";
					Escribir "Regalo listo para entrega";
				SiNo
					Escribir "Ir a comprar el moño";
				FinSi
			SiNo
				Escribir "Ir a comprar el sellante";
			FinSi
		SiNo
			Escribir "Ir a comprar el papel de regalo";
		FinSi
	SiNo
		Escribir "Ir a comprar el Regalo";
	FinSi
	
	
FinProceso
