Algoritmo cartas
//Dada la siguiente situación: se dispone de un mazo de cartas españolas. Se debe sacar la primera carta y separarla. 
//Luego sacar de a una carta por vez hasta encontrar una del mismo palo y número mayor a la primera. 
//El problema planteado es determinar cuántas cartas fue necesario extraer del mazo.
	definir palo1, palo2 como cadena
	definir num1, num2, c_cartas como entero
	
	c_cartas<-1
	escribir "ingrese la primera carta (palo y numero):"
	leer palo1, num1
	escribir "ingrese las demas cartas (palo y numero):"
	leer palo2, num2
	
	mientras (palo1<>palo2 o num1>num2) y num1<>12 Hacer
		
		c_cartas<-c_cartas+1
		
		escribir "ingresar las demas cartas (palo y numero):"
		leer palo2, num2
	FinMientras
	
	Escribir "las cartas extraidas fueron: ", c_cartas
FinAlgoritmo