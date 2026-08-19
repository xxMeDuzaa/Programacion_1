Algoritmo sin_titulo
//Leer un lote de 475 valores de a uno por vez. Determinar y emitir el valor máximo del conjunto y el orden en que fue leído. 
//Si hay más de un máximo considerar solo el primer valor hallado.
	definir i, n, may_n, post como entero
	may_n<-(-1000)
	post<-0
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		mostrar "ingrese un numero:"
		leer n
		Si n>may_n Entonces
			may_n<-n
			post<-i
		Fin Si
	Fin Para
	mostrar "el mayor es:", may_n, "," "en posicion:", post
	
FinAlgoritmo
