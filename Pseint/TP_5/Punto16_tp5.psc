Algoritmo sin_titulo
//Dada una secuencia de caracteres acabada en #, mostrar los números (0..9) que en ella aparecen.
	
	definir num como caracter
	definir c_uno Como Entero
	escribir "Ingrese un caracter: "
	leer num
	
	c_uno<-0
	mientras num<>"#" Hacer
		Segun num Hacer
			"0":
				Mostrar "El numero ingresado es 0"
			"1":
				Mostrar "El numero ingresado es 1"
			"2":
				Mostrar "El numero ingresado es 2"
			"3":
				Mostrar "El numero ingresado es 3"
			"4": 
				Mostrar "El numero ingresado es 4"
			"5":
				Mostrar "El numero ingresado es 5"
			"6":
				Mostrar "El numero ingresado es 6"
			"7":
				Mostrar "El numero ingresado es 7"
			"8":
				Mostrar "El numero ingresado es 8"
			"9":
				Mostrar "El numero ingresado es 9"
		Fin Segun
		
		escribir "Ingrese un caracter: "
		leer num
	FinMientras
	
	
FinAlgoritmo
