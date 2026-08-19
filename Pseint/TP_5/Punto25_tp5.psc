Algoritmo sin_titulo
//Dada una lista de precios de productos, la cual termina con un precio igual a cero. Se
//desea saber el monto total a pagar y la cantidad de artículos comprados
	
	definir art, ac_art, c_art como entero 
	
	c_art<-0
	ac_art<-0
	
	escribir "ingrese el precio del primer articulo: "
	leer art
	mientras art<>0 Hacer
		
		c_art<-c_art+1
		
		ac_art<-ac_art+art
		
		escribir "ingrese el precio de un articulo: "
		leer art
	FinMientras
	
	mostrar "la cantidad de articulos ingresados es de: ", c_art
	mostrar "el monto total a pagar es de: $", ac_art
	
FinAlgoritmo
