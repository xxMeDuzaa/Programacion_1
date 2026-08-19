Algoritmo num_enteros
//Escribir un algoritmo que permita leer una serie de enteros. Contar el Nº de valores introducidos y su suma
	definir num, ac_num, c_num Como Entero
	definir next como caracter 
	
	
	ac_num<-0
	c_num<-0
	escribir "Quiere ingresar un numero: "
	leer next
	mientras next<>"n" Hacer
		escribir "ingrese un numero: "
		leer num
		c_num<-c_num+1
		ac_num<-ac_num+num
		
		escribir "Quiere ingresar un numero: "
		leer next
	FinMientras
	
	mostrar "La cantidad de enteros ingresados es de: ", c_num
	mostrar "la suma de los enteros es de: ", ac_num
	
FinAlgoritmo
