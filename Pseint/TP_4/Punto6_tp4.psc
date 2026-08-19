Algoritmo divisibles_intercam
//Dados dos números si el primero es divisible por el segundo intercambiarlos
	definir valor1 Como Entero
	definir valor2 Como Entero
	definir primedio como real
	definir num_aux Como Entero
	
	escribir "ingresar el primer valor:"
	leer valor1
	escribir "ingresar el segundo valor:"
	leer valor2
	Si valor1>0 y valor2>0 Entonces
		promedio<-(valor1+valor2)/2
		escribir "el promedio de la suma de ambos numeros es:"
		mostrar promedio
	Fin Si
	
	num_aux<-valor1
	valor1<-valor2
	valor2<-num_aux
	escribir "el valor de su primer numero es:"
	mostrar valor1
	
FinAlgoritmo
