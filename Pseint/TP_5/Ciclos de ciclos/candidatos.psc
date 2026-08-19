Algoritmo candidatos
	definir nomb_ape, partido, provincia, buscado, part_buscado, aux_part, aux_can como cadena
	definir elec Como Caracter
	Definir c_votos, max, min Como Entero
	
	max<-0
	min<-100000000
	escribir "A que partido pertenece el candidato a buscar?"
	Leer part_buscado
	
	escribir "Ingrese el nombre y apellido de la persona"
	leer nomb_ape
	MIENTRAS nomb_ape<>""
		escribir ""
		
		si c_votos>max Entonces
			max<-c_votos
			aux_part<-partido
			aux_can<-nomb_ape
		FinSi
		
		si c_votos<min Entonces
			min<-c_votos
		FinSi
		
		si part_buscado=partido Entonces
			mostrar nomb_ape
		FinSi
		
		escribir "Ingrese el nombre y apellido de la persona"
		leer nomb_ape
	FinMientras
	
	mostrar max
	mostrar min
	mostrar "la diferencia es de: ", max-min
	
FinAlgoritmo
//Se tienen los candidatos de una elección nacional. De cada uno se lee apellido y nombre del candidato, partido, provincia y cantidad de votos.
//Se pide:
	//A. Determinar si una persona leída previamente es candidato, si es así a qué provincia y partido pertenece.
	//B. Listado de los candidatos de un partido leído previamente.
	//C. Determinar el candidato ganador y mostrar a qué partido pertenece.
	//D. Diferencia entre el candidato más votado y el menos votado.