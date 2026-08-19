Algoritmo mientas_numeros
	//estructura de control, ciclo sin cantidades especificas
	//tiene que tener una variable de control (vc)
	
	//ej: Se solicita procesar una lista de números que culmina con un cero. 
	//Se pide mostrar cada número y el total de los ingresados.
	
	definir num, i, c_num como entero
	
	mostrar "ingrese el primer numero:"
	leer num //vc
	
	Mientras num<>0 Hacer
		Mostrar "el numero ingresado es :", num
		
		c<-c+1
		
		mostrar "ingrese el primer numero:"
		leer num //para ingresar en el ciclo de nuevo y poder cargar otro numero <> de 0, si es 0 se corta el ciclo
	Fin Mientras
	
	mostrar "la cantidad de numeros ingresados fue de: ", c_num
	
FinAlgoritmo
