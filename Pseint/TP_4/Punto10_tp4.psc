Algoritmo orden_alfabeto
//Leer tres letras, encontrar y visualizar cuál viene primero en el alfabeto
	definir letra1 Como Caracter
	definir letra2 Como Caracter
	definir letra3 Como Caracter
	
	escribir "ingresar la primera letra:"
	leer letra1
	escribir "ingresar la segunda letra:"
	leer letra2
	escribir "ingresar la tercera letra:"
	leer letra3
	Si letra1<letra2 y letra1<letra3 Entonces
		escribir "La primera letra va primero en el alfabeto"
	SiNo
		Si letra2<letra1 y letra2<letra3 Entonces
			escribir "La segunda letra va primero en el alfabeto"
		SiNo
			escribir "La tercera letra va primero en el alfabeto"
		Fin Si
	Fin Si

FinAlgoritmo
