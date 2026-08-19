Algoritmo positivos_promedio
//Ingresar 5 pares de valores, en cada oportunidad emitir ambos valores y si ambos son positivos, emitir también su promedio.
	definir val1, val2, I Como entero
	definir promedio Como Real
	
	promedio<-0
	
	Para I<-1 Hasta 5 Con Paso 1 Hacer
		ESCRIBIR "ingrese el primer valor:"
		leer val1
		escribir "ingrese el segundo valor:"
		leer val2
		mostrar "los valores que ingreso son:", val1, "y", val2
		Si (val1>0) y (val2>0) Entonces
			promedio<-(val1+val2)/2
			escribir "el promedio seria:"
			Mostrar promedio
			promedio<-0
		Fin Si
	Fin Para
	
FinAlgoritmo
