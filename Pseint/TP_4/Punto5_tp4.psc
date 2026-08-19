Algoritmo promedio_num
//Ingresar un par de valores, emitirlos, y si ambos son positivos, emitir también su promedio.
	definir valor1 Como Entero
	definir valor2 Como Entero
	definir primedio como real
	
	escribir "ingresar el primer valor:"
	leer valor1
	escribir "ingresar el segundo valor:"
	leer valor2
	Si valor1>0 y valor2>0 Entonces
		promedio<-(valor1+valor2)/2
		escribir "el promedio de la suma de ambos numeros es:"
		mostrar promedio
	Fin Si
	
FinAlgoritmo
