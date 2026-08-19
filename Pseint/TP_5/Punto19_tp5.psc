Algoritmo contar_negativos
//Contar la cantidad de Números negativos de una lista que finaliza con el Nº 0
	definir num, c_net Como Entero
	
	c_net<-0
	
	escribir "ingrese un numero: "
	leer num
	
	mientras num<>0 Hacer
		
		si num<0 Entonces
			c_net<-c_net+1
		FinSi
		
		mostrar "ingrese un numero: "
		leer num
	FinMientras
	
	mostrar "Se ingresaron ", c_net, " numeros negativos."
FinAlgoritmo
