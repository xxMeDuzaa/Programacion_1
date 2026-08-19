Algoritmo candidatos_nacional
	definir nom_apel, partido, provincia, n_buscado, aux_partido, aux_can, part_buscado como cadena
	definir c_votos, max, min Como Entero
	definir elec Como Caracter
	
	max<-0
	min<-1000000
	
	escribir "ingrese el nombre y apellido del candidato a buscar"
	leer n_buscado 
	
	Escribir "Ingrese el partido que quiere buscar:"
	leer part_buscado
	
	escribir "quiere ingresar datos? (S o N)"
	leer elec
	mientras elec="s" Hacer
		escribir "ingrese el nombre y apellido"
		leer nom_apel
		escribir "ingrese partido"
		leer partido
		escribir "ingrese provincia"
		leer provincia
		escribir "ingrese la cantidad de votos"
		leer c_votos
		
		si max<c_votos Entonces
			max<-c_votos
			aux_can<-nom_apel
			aux_partido<-partido
		FinSi
		
		si min>c_votos Entonces
			min<-c_votos
		FinSi
		
		si part_buscado=partido Entonces
			mostrar "el nombre del candidato es: ", nom_apel
		FinSi
		
		si n_buscado=nom_apel Entonces
			mostrar "pertene al partido: ", partido
			mostrar "pertenece a la provincia: ", provincia
		FinSi
		
		escribir "quiere ingresar datos? (S o N)"
		leer elec
	FinMientras
	
	mostrar "el candidato con mas votos es: ", aux_can
	mostrar "pertenece al partido de: ", aux_partido
	mostrar "su cantidad de votos es de: ", max
	
	mostrar "la diferencia de votos entre el mas votado y el menos es de: ", (max-min)
	
FinAlgoritmo
//Se tienen los candidatos de una elección nacional. De cada uno se lee apellido y nombre del candidato, partido, provincia y cantidad de votos.
//Se pide:
//A. Determinar si una persona leída previamente es candidato, si es así a qué provincia y partido pertenece.
//B. Listado de los candidatos de un partido leído previamente.
//C. Determinar el candidato ganador y mostrar a qué partido pertenece.
//D. Diferencia entre el candidato más votado y el menos votado.