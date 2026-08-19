SubProceso factorial(n por copia, fact Por Referencia)
	fact<-1;
	Repetir
		fact<-fact*n;
		n<-n-1
	Hasta Que (n=1)
FinSubProceso


Algoritmo carcular
	Definir num, factor Como Entero
	
	Mostrar "Ingrese el numeor para calcular su factorial"
	leer num
	factorial(num, factor)
	mostrar "el factorial es: ", factor
FinAlgoritmo
//Escribir un procedimiento que calcule el factorial de un Nº entero usando parámetro valor y variable.