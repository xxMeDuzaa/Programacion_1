Algoritmo sin_titulo
//Confeccionar un algoritmo tal que dados dos números enteros devuelva la suma de los
//mismos, si se cumple que el primero es menor que el segundo, en caso contrario
//devolver el producto de los mismos.
	definir num1, num2, suma, multi Como Entero
	escribir "ingrese el primer numero:"
	leer num1
	escribir "ingrese el segundo numero:"
	leer num2
	Si num1<num2 Entonces
		escribir "la suma de los numeros es:"
		suma<-num1+num2
		mostrar suma
	SiNo
		escribir "el producto de los numeros es:"
		multi<-num1*num2
		mostrar multi
	Fin Si
FinAlgoritmo
