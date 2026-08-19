Algoritmo ulitizar_para
	definir I, N, suma, may como entero
	
	suma<-0
	may<-0
	
	Para I<-1 Hasta 5 Con Paso 1 Hacer
		Mostrar "ingrese el valor numerico:"
		leer N
		suma<-suma+N  //acumulador
		Si n>1000 Entonces
			may<-may+1  //contador
		Fin Si
	Fin Para
	
	escribir "la suma seria:"
	MOSTRAR suma
	escribir "cantidad de numeros mayores a 1.000:"
	mostrar may
	
FinAlgoritmo
