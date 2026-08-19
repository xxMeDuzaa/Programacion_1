Algoritmo encuesta_preferida
//Se efectúa una encuesta entre 1200 usuarios de sistemas operativos. Las respuestas
//están codificadas como 1, 2 ó 3 según sea el elegido. Preparar un algoritmo para
//ingresarle las 120 respuestas, y muestre por pantalla el número del sistema preferido.
	definir i, n Como Entero
	definir res1, res2, res3 Como Entero
	res1<-0
	res2<-0
	res3<-0
	i<-0
	n<-0
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		escribir "ingrese una sistema preferido:"
		leer n
		Segun n Hacer
			1:
				res1<-res1+1
			2:
				res2<-res2+1
			3:
				res3<-res3+1
		Fin Segun
	Fin Para
	Si res1>res2 y res1>res3 Entonces
		mostrar "El sistema preferido es le primero"
	SiNo
		Si res2>res3 Entonces
			mostrar "El sistema preferido es el segundo"
		SiNo
			mostrar "El sistema preferido es el tercero"
		Fin Si
	Fin Si
FinAlgoritmo
