Algoritmo rango_lista
//Dada una lista de valores numéricos, hallar su rango, es decir la diferencia entre su valor máximo y su valor mínimo.
	definir num, max, min, rango Como Entero
	definir elec Como Caracter
	
	escribir "quiere ingresar otro numero? (S o N):"
	leer elec
	
	escribir "ingrese un el primer valor: "
	leer num
	max<-num
	min<-num
	
	mientras elec="s" Hacer
		
		si max<num entonces 
			max<-num
		sino  
			si num<min Entonces
				min<-num
			FinSi
		FinSi
		
		escribir "quiere ingresar otro numero? (S o N):"
		leer elec
		
		si elec="s" Entonces
			escribir "ingrese un el primer valor: "
			leer num
		FinSi
	FinMientras
	
	rango<-max-min
	mostrar "el rango de la lista es: ", rango
	mostrar "el valor maxino es: ", max
	mostrar "el valor minimo es: ", min
	
FinAlgoritmo