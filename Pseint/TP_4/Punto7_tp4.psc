Algoritmo num_positivo_negativo
//Deducir si un número leído (distinto de cero) es positivo o negativo.
	definir num1 Como Real
	
	escribir "ingresal numero:"
	leer num1
	Si num1>0 Entonces
		escribir "el numero es positivo"
	SiNo
		Si num1<0 Entonces
			escribir "el numero es negativo"
		SiNo
			escribir "el numero es nulo"
		Fin Si
	Fin Si
	
FinAlgoritmo
