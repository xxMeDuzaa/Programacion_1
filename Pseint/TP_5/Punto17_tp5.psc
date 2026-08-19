Algoritmo lista_num
//Construir un algoritmo que, dada una secuencia de enteros acabada con el valor cero,
//devuelva el mayor de ellos. Determinar cuántos números negativos han aparecido.
	definir num, c_nega, n_mayor Como Entero
	
	c_nega<-0
	n_mayor<-0
	
	mostrar "ingrese un numero: "
	leer num
	
	mientras num<>0 hacer 
		
		si n_mayor<num Entonces
			n_mayor<-num
		FinSi
		
		si num<0 Entonces
			c_nega<-c_nega+1
		fin si
		
		
		mostrar "ingrese un numero: "
		leer num
	FinMientras
	
	mostrar "el mayor numero ingresado es: ", n_mayor
	
FinAlgoritmo
