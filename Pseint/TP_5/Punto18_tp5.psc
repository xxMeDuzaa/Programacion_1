Algoritmo Busca_caracter
//Dada una secuencia de caracteres acabada en punto, obtener un algoritmo que
//determine cuantas veces aparece un determinado carácter, el cual será leído previamente.
	definir ca, c_buscado Como caracter
	definir c_cbus como entero
	
	c_cbus<-0
	
	escribir "ingrese el caracter a buscar: "
	leer c_buscado
	escribir "Ingrese un caracter: "
	leer ca
	Mientras ca <> "." Hacer
		
		si ca = c_buscado entonces 
			c_cbus<-c_cbus+1
		FinSi
		
		escribir "Ingrese un caracter: "
		leer ca
	Fin Mientras
	Mostrar  "la cantidad de caracteres iguales a " , c_buscado, " son: ", c_cbus
FinAlgoritmo
