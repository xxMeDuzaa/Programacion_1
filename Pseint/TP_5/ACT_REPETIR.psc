Algoritmo ACT_REPETIR
	definir buscado, num, elec Como Entero
	
	elec<-3
	buscado<- azar(10)
	
	Repetir
		mostrar "ingrese un numero:"
		leer num
		
		si num=buscado
			mostrar "adivinaste :D"
		SiNo
			mostrar "perdiste :´("
		FinSi
		
		elec<-(elec-1)
		
	Hasta Que num=buscado
	
	
FinAlgoritmo
