Algoritmo comportamiento_alumno
//En un colegio de 1000 alumnos se ha registrado, para cada uno de ellos hay un código
//señalando su comportamiento académico. Dicho código puede tomar valores 1, 2 o 3.
//Indicar cuántos alumnos obtuvieron cada una de las calificaciones tratando de a una calificación por vez.
	definir i, n, codi1, codi2, codi3 como enteros
	codi1<-0
	codi2<-0
	codi3<-0
	i<-0
	n<-0
	Para i<-1 Hasta 1000 Con Paso 1 Hacer
		escribir "Ingrese el codigo del alumno:"
		leer n
		Segun n Hacer
				1:
					codi1<-codi1+1
				2:
					codi2<-codi2+1
				3:
					codi3<-codi3+1
		Fin Segun
	FinPara
	
	mostrar codi1, " Alumnos obtuvieron el primer codigo"
	mostrar codi2, " Alumnos obtuvieron el segundo codigo"
	Mostrar codi3, " Alumnos obtuvieron el tercer codigo"
FinAlgoritmo
