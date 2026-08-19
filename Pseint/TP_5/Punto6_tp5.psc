Algoritmo contador_caracter
//Hacer un programa que lea 8 caracteres e indique que cantidad de "*"y que cantidad de letras "a" aparecen.
	definir i, cant_caract, cant_a Como Entero
	definir carcat Como Caracter
	cant_caract<-0
	cant_a<-0
	i<-0
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		escribir "ingrese un caracter:"
		leer caract
		Segun caract Hacer
			"*":
				cant_caract<-cant_caract+1
			"a":
				cant_a<-cant_a+1
		Fin Segun
	Fin Para
	mostrar "la cantidad de caracter a es:", cant_a
	mostrar "la cantidada de caracter * es:", cant_caract
FinAlgoritmo
