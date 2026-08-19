Algoritmo num_multipl_2
//Hacer un programa que lea 100 Números, indique cuáles son múltiplos de 2 y contarlos.
	definir val, I, multi Como entero
	multi<-0
	
	Para I<-1 Hasta 100 Con Paso 1 Hacer
		ESCRIBIR "ingrese el numero:"
		leer val
		Si val mod 2 =0 Entonces
			mostrar "el multiplo de 2:"
			multi<-multi+1
		Fin Si
	Fin Para
	
	escribir "cantidad de multiplos:"
	mostrar multi
	
FinAlgoritmo
