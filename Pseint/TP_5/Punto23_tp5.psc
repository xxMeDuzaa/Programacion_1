Algoritmo mayores_mil
//Dada una lista de valores enteros positivos, hallar cuántos valores mayores que 1.000
//hay. Si la cantidad es menor que 20 calcular su factorial.
	definir num, c_mil, c_num, i Como Entero
	c_mil<-0
	ac_mil<-1
	factorial<-1
	escribir "ingrese un numero entero:"
	leer num
	
	mientras num>=0 Hacer
		
		si num>1000 Entonces
			c_mil<-c_mil+1
		FinSi
		
		escribir "ingrese un numero entero:"
		leer num
	FinMientras
	
	si c_mil<20 Entonces
		Para i<-1 Hasta c_mil Con Paso 1 Hacer
			factorial<-factorial*i 
		Fin Para
	FinSi	
	
	mostrar "Se ingresaron ", c_mil, " numeros mayores a mil."
	mostrar "La factorial es: ", factorial	
	
FinAlgoritmo
